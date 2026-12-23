// SPDX-License-Identifier: MIT

import 'dart:async';
import 'dart:math';

import 'package:dbus/dbus.dart';

/// Сочетание назначает рабочий стол. В игре восстанавливаем только то,
/// что пользователь уже разрешил в настройках.
class LinuxPauseShortcut {
  LinuxPauseShortcut(this._toggle, {DBusClient? client}) : _bus = client ?? DBusClient.session();

  static const _service = 'org.freedesktop.portal.Desktop';
  static const _interface = 'org.freedesktop.portal.GlobalShortcuts';
  static const _root = '/org/freedesktop/portal/desktop';
  static const _id = 'toggle-pause';

  final void Function() _toggle;
  final DBusClient _bus;
  late final _portal = DBusRemoteObject(_bus, name: _service, path: DBusObjectPath(_root));
  StreamSubscription<DBusSignal>? _presses;
  DBusObjectPath? _session;
  late String _owner;
  bool _bound = false;
  bool _closed = false;
  int _version = 0;
  Future<void>? _pending;
  Completer<DBusSignal?>? _response;

  Future<void> restore() => _pending ??= _connect(null).whenComplete(() => _pending = null);

  Future<void> configure(String label) async {
    await _pending;
    if (_closed) return;
    _pending = _connect(label).whenComplete(() => _pending = null);
    await _pending;
  }

  Future<void> _connect(String? label) async {
    if (_session == null) await _createSession();
    final session = _session;
    if (session == null || _closed) return;
    if (_bound) {
      if (label != null) await _configure(session);
      return;
    }
    final saved = await _request('ListShortcuts', [session]);
    final previous = _description(saved);
    if (_closed || (label == null && previous == null)) return;
    await _bind(session, label ?? previous!);
    if (_bound && label != null && previous != null) await _configure(session);
  }

  /// Портал разрешает только одну попытку привязки на сеанс, даже при отмене.
  Future<void> _bind(DBusObjectPath session, String label) async {
    _session = null;
    final result = await _request('BindShortcuts', [
      session,
      _binding(label),
      const DBusString(''),
    ]);
    if (_closed || result == null) return;
    _session = session;
    _bound = true;
  }

  Future<void> _createSession() async {
    _version = (await _portal.getProperty(_interface, 'version')).asUint32();
    _owner = await _bus.getNameOwner(_service) ?? (throw StateError(_service));
    if (_closed) return;
    final result = await _request('CreateSession', const [], sessionToken: _token());
    final handle = result?['session_handle']?.asString();
    if (handle == null || _closed) return;
    _session = DBusObjectPath(handle);
    _presses ??=
        DBusSignalStream(
          _bus,
          sender: _owner,
          path: _portal.path,
          interface: _interface,
          name: 'Activated',
          signature: DBusSignature('osta{sv}'),
        ).listen((signal) {
          final values = signal.values;
          if (!_closed && values[0] == _session && values[1].asString() == _id) _toggle();
        });
  }

  DBusArray _binding(String label) => DBusArray(DBusSignature('(sa{sv})'), [
    DBusStruct([
      const DBusString(_id),
      DBusDict.stringVariant({
        'description': DBusString(label),
        'preferred_trigger': const DBusString('CTRL+ALT+space'),
      }),
    ]),
  ]);

  String? _description(Map<String, DBusValue>? result) {
    final shortcuts = result?['shortcuts']?.asArray() ?? const <DBusValue>[];
    for (final shortcut in shortcuts) {
      final pair = shortcut.asStruct();
      if (pair.first.asString() == _id) {
        return pair.last.asStringVariantDict()['description']?.asString();
      }
    }
    return null;
  }

  Future<void> _configure(DBusObjectPath session) async {
    if (_version < 2) throw UnsupportedError('ConfigureShortcuts');
    await _portal.callMethod(_interface, 'ConfigureShortcuts', [
      session,
      const DBusString(''),
      DBusDict.stringVariant({}),
    ]);
  }

  String _token() => 'loredub_${Random.secure().nextInt(1 << 32)}';

  /// Ответ может прийти до возврата метода. Подписываемся по токену заранее.
  Future<Map<String, DBusValue>?> _request(
    String method,
    List<DBusValue> args, {
    String? sessionToken,
  }) async {
    final token = _token();
    final sender = _bus.uniqueName.substring(1).replaceAll('.', '_');
    final path = DBusObjectPath('$_root/request/$sender/$token');
    final response = _response = Completer<DBusSignal?>();
    final signals = DBusSignalStream(
      _bus,
      sender: _owner,
      path: path,
      interface: 'org.freedesktop.portal.Request',
      name: 'Response',
      signature: DBusSignature('ua{sv}'),
    );
    final subscription = signals.take(1).listen((signal) {
      if (!response.isCompleted) response.complete(signal);
    });
    try {
      final reply = await _portal.callMethod(_interface, method, [
        ...args,
        DBusDict.stringVariant({
          'handle_token': DBusString(token),
          if (sessionToken != null) 'session_handle_token': DBusString(sessionToken),
        }),
      ]);
      if (reply.returnValues.single != path) throw StateError(method);
      final signal = await response.future.timeout(const Duration(minutes: 2));
      if (signal == null) return null;
      final code = signal.values.first.asUint32();
      if (code == 1) return null;
      if (code != 0) throw StateError(method);
      return signal.values.last.asStringVariantDict();
    } finally {
      _response = null;
      await subscription.cancel();
    }
  }

  Future<void> close() async {
    if (_closed) return;
    _closed = true;
    final response = _response;
    if (response != null && !response.isCompleted) response.complete(null);
    await _pending?.catchError((Object _) {});
    await _presses?.cancel();
    await _bus.close();
  }
}
