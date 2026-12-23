// SPDX-License-Identifier: MIT

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:lore_dub/src/data/repositories/cast_repository.dart';
import 'package:lore_dub/src/data/repositories/model_repository.dart';
import 'package:lore_dub/src/data/services/character_service.dart';
import 'package:lore_dub/src/data/services/model_catalog.dart';
import 'package:lore_dub/src/data/services/model_storage_service.dart';
import 'package:lore_dub/src/data/services/voice_adapter_service.dart';
import 'package:lore_dub/src/domain/app_settings.dart';
import 'package:lore_dub/src/domain/character.dart';
import 'package:lore_dub/src/domain/failure.dart';
import 'package:lore_dub/src/domain/model_package.dart';
import 'package:lore_dub/src/domain/model_selection.dart';
import 'package:path/path.dart' as path;

import '../../../support/memory_cast.dart';
import '../../../support/temporary_directory.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory temp;
  late CastRepository cast;
  late List<String> progress;

  setUp(() async {
    temp = await Directory.systemTemp.createTemp('loredub-test');
    progress = [];
    final adapters = VoiceAdapterService(
      start: (args) {
        expect(File(args[1]).existsSync(), isTrue);
        return Process.start(Platform.isWindows ? 'python' : 'python3', [
          '-u',
          '-c',
          r'''
import pathlib,sys
mode, weights, threads, *args = sys.argv[1:]
if mode == "train":
    clip, output, steps = args
    assert pathlib.Path(clip).is_file()
    pathlib.Path(output).write_bytes(sys.stdin.buffer.read())
    print(steps)
else:
    assert pathlib.Path(args[0]).read_bytes() == b"ok"
''',
          ...args.skip(2),
        ]);
      },
    );
    cast = CastRepository(TellingEngine(), CharacterService(root: () async => temp), adapters);
    cast.seed(
      const CharacterLibrary(
        characters: [
          Character(id: 'a', name: 'Страж', vector: [1]),
          Character(id: 'b', name: 'Маг', vector: [2]),
        ],
      ),
    );
  });
  tearDown(() => deleteOnceReleased(temp));

  Future<void> choose({bool lora = true, String? text, String? source}) => cast.chooseAdapter(
    id: 'a',
    lora: lora,
    weights: 'weights',
    importFrom: source,
    transcript: text,
    threads: 2,
    progress: progress.add,
  );

  test('переключается на OpenVoice и обратно без повторного обучения', () async {
    await expectLater(choose(), throwsStateError);
    await expectLater(choose(text: 'Hello'), throwsA(isA<LoreDubFailure>()));
    final clip = File(path.join(temp.path, 'take.wav'))..writeAsStringSync('clip');
    await cast.keepClip('a', clip.path);
    await choose(text: 'Hello');
    expect(progress, ['24']);
    expect(cast.cast.first.lora, isTrue);
    expect(cast.cast.last.lora, isFalse);
    await choose(lora: false);
    expect(cast.cast.first.lora, isFalse);
    await choose();
    expect(cast.cast.first.lora, isTrue);
    expect(await File(await cast.adapterFor('a')).readAsString(), 'Hello');
    expect(await File(await cast.file()).readAsString(), contains('"lora"'));
    await cast.removeClip('a');
    await expectLater(choose(), throwsStateError);
  });

  test('неудачный импорт не заменяет проверенную LoRA', () async {
    final file = File(path.join(temp.path, 'model.safetensors'))..writeAsStringSync('ok');
    await choose(source: file.path);
    await file.writeAsString('bad');
    await expectLater(choose(source: file.path), throwsA(isA<LoreDubFailure>()));
    expect(await File(await cast.adapterFor('a')).readAsString(), 'ok');
    cast.cancelAdapter();
  });

  test('передаёт путь к скачанной OmniVoice только для русской озвучки', () async {
    final repo = ModelRepository(ModelStorageService(rootProvider: () async => temp));
    final empty = ModelSelection(models: await repo.loadStates(), settings: const AppSettings());
    expect(await repo.omniVoiceDirectory(empty), isNull);
    final model = modelCatalog.firstWhere((item) => item.id == omniVoiceModelId);
    final installed = [ModelInstallState(model: model, installed: true)];
    final ru = ModelSelection(models: installed, settings: const AppSettings());
    expect(await repo.omniVoiceDirectory(ru), path.join(await repo.rootDirectory(), model.id));
    final en = ModelSelection(
      models: installed,
      settings: const AppSettings(targetLanguage: 'en'),
    );
    expect(await repo.omniVoiceDirectory(en), isNull);
    await repo.remove(model);
  });
}
