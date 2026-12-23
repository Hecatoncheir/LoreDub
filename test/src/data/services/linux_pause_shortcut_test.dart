// SPDX-License-Identifier: MIT

// Тестовая шина D-Bus использует RawSocket.readMessage, недоступный в Windows.
@TestOn('linux')
library;

import 'dart:async';

import 'package:dbus/dbus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lore_dub/src/data/services/linux_pause_shortcut.dart';

void main() {
  group('Горячая клавиша Linux', () {
    late _Portal portal;
    late LinuxPauseShortcut shortcut;
    late Completer<void> pressed;
    late int presses;

    setUp(() async {
      final server = DBusServer();
      addTearDown(server.close);
      final address = await server.listenAddress(DBusAddress.tcp('127.0.0.1'));
      final owner = DBusClient(address);
      addTearDown(owner.close);
      portal = _Portal();
      await owner.registerObject(portal);
      await owner.requestName('org.freedesktop.portal.Desktop');
      presses = 0;
      pressed = Completer<void>();
      shortcut = LinuxPauseShortcut(() {
        presses++;
        if (!pressed.isCompleted) pressed.complete();
      }, client: DBusClient(address));
      addTearDown(shortcut.close);
    });

    test('первый запуск не запрашивает разрешение без нажатия кнопки', () async {
      await shortcut.restore();
      expect(portal.calls, ['CreateSession', 'ListShortcuts']);
      await shortcut.configure('Пауза');
      expect(portal.calls.last, 'BindShortcuts');
      await shortcut.configure('Пауза');
      expect(portal.calls.last, 'ConfigureShortcuts');
    });

    test('после отмены открывает новый сеанс для следующей попытки', () async {
      portal.cancel = true;
      await shortcut.configure('Пауза');
      portal.cancel = false;
      await shortcut.configure('Пауза');
      expect(portal.calls.where((name) => name == 'CreateSession'), hasLength(2));
      expect(portal.calls.last, 'BindShortcuts');
    });

    test('остановка закрывает незавершённый запрос без ожидания диалога', () async {
      portal.waitForUser = true;
      final request = shortcut.configure('Пауза');
      await portal.requested.future.timeout(const Duration(seconds: 3));
      await shortcut.close();
      await request;
    });

    test('восстанавливает сочетание и принимает только своё нажатие', () async {
      portal.saved = true;
      await shortcut.restore();
      expect(portal.calls.last, 'BindShortcuts');
      await portal.activate('other');
      await portal.activate('toggle-pause', session: '/other');
      await portal.activate('toggle-pause');
      await pressed.future.timeout(const Duration(seconds: 3));
      expect(presses, 1);
    });
  });
}

/// Собственная шина D-Bus. Системные сочетания пользователя не меняются.
class _Portal extends DBusObject {
  _Portal() : super(DBusObjectPath('/org/freedesktop/portal/desktop'));

  static const interface = 'org.freedesktop.portal.GlobalShortcuts';
  final calls = <String>[];
  bool saved = false;
  bool cancel = false;
  bool waitForUser = false;
  final requested = Completer<void>();

  @override
  Future<DBusMethodResponse> getProperty(String interface, String name) async =>
      DBusGetPropertyResponse(const DBusUint32(2));

  Future<void> activate(String action, {String session = '/test'}) =>
      emitSignal(interface, 'Activated', [
        DBusObjectPath(session),
        DBusString(action),
        const DBusUint64(100),
        DBusDict.stringVariant({}),
      ]);

  @override
  Future<DBusMethodResponse> handleMethodCall(DBusMethodCall call) async {
    calls.add(call.name);
    if (call.name == 'ConfigureShortcuts') return DBusMethodSuccessResponse();
    final sender = call.sender!.substring(1).replaceAll('.', '_');
    final token = call.values.last.asStringVariantDict()['handle_token']!.asString();
    final handle = DBusObjectPath('${path.value}/request/$sender/$token');
    final result = <String, DBusValue>{
      if (call.name == 'CreateSession') 'session_handle': const DBusString('/test'),
      if (saved)
        'shortcuts': DBusArray(DBusSignature('(sa{sv})'), [
          DBusStruct([
            const DBusString('toggle-pause'),
            DBusDict.stringVariant({'description': const DBusString('Пауза')}),
          ]),
        ]),
    };
    if (call.name == 'BindShortcuts' && waitForUser) {
      requested.complete();
      return DBusMethodSuccessResponse([handle]);
    }
    final code = call.name == 'BindShortcuts' && cancel ? 1 : 0;
    // Портал вправе вернуть сигнал ещё до ответа на вызов.
    await client!.emitSignal(
      path: handle,
      interface: 'org.freedesktop.portal.Request',
      name: 'Response',
      values: [DBusUint32(code), DBusDict.stringVariant(result)],
    );
    return DBusMethodSuccessResponse([handle]);
  }
}
