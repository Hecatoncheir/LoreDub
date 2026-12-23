// SPDX-License-Identifier: MIT

import 'package:flutter_test/flutter_test.dart';
import 'package:lore_dub/src/data/services/model_catalog.dart';
import 'package:lore_dub/src/domain/app_settings.dart';
import 'package:lore_dub/src/domain/app_settings_json.dart';
import 'package:lore_dub/src/domain/model_package.dart';
import 'package:lore_dub/src/domain/model_selection.dart';
import 'package:lore_dub/src/domain/saved_pipeline.dart';

void main() {
  test('GigaAM выбирает английский и русский, при смене языка возвращается Whisper', () {
    const initial = AppSettings(targetLanguage: 'de', sourceLanguage: 'de');
    final settings = initial.withRecognitionModel(gigaAmModelId);
    expect(settings.targetLanguage, 'ru');
    expect(settings.sourceLanguage, 'en');
    expect(settings.detectSourceLanguage, isFalse);
    expect(settings.withTargetLanguage('de').usesGigaAm, isFalse);
  });

  test('GigaChat сохраняется в настройках и схемах, старые настройки используют Marian', () {
    AppSettings read(Map<String, Object?> data) => appSettingsFromJson(
      data,
      dubbingLanguages: ['ru'],
      bundledPython: '',
      defaultThreads: 2,
    );
    expect(read({}).translator, Translator.marian);
    const settings = AppSettings(translator: Translator.gigaChat);
    expect(read(settings.toJson()).usesGigaChat, isTrue);
    const saved = SavedPipeline(id: '1', name: 'Моя схема', translator: Translator.gigaChat);
    expect(SavedPipeline.fromJson(saved.toJson())!.translator, Translator.gigaChat);
    expect(SavedPipeline.fromJson({'id': 'old'})!.translator, isNull);
    expect(settings.withTargetLanguage('de').usesGigaChat, isFalse);
  });

  test('для GigaChat не нужно устанавливать Marian, голос по-прежнему нужен', () {
    ModelSelection select(Translator translator) => ModelSelection(
      models: [
        for (final model in modelCatalog)
          ModelInstallState(model: model, installed: model.kind != ModelKind.translation),
      ],
      settings: AppSettings(translator: translator),
    );
    final giga = select(Translator.gigaChat);
    expect(giga.requiredModelsInstalled, isTrue);
    expect(giga.isLanguageReady('ru'), isTrue);
    expect(giga.languagePairs.firstWhere((p) => p.language == 'ru').translation, isNull);
    expect(select(Translator.marian).requiredModelsInstalled, isFalse);
  });
}
