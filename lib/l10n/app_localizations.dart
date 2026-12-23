import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en'), Locale('ru')];

  /// No description provided for @presetTitle.
  ///
  /// In ru, this message translates to:
  /// **'Готовые наборы · Английский → Русский'**
  String get presetTitle;

  /// No description provided for @presetCpuNote.
  ///
  /// In ru, this message translates to:
  /// **'Все этапы набора работают на процессоре. Пакеты CUDA не нужны.'**
  String get presetCpuNote;

  /// No description provided for @presetNoGpu.
  ///
  /// In ru, this message translates to:
  /// **'CUDA недоступна. Этот набор будет работать на CPU.'**
  String get presetNoGpu;

  /// No description provided for @presetVulkanNote.
  ///
  /// In ru, this message translates to:
  /// **'Whisper использует Vulkan. Остальные этапы работают на CPU.'**
  String get presetVulkanNote;

  /// No description provided for @presetNote.
  ///
  /// In ru, this message translates to:
  /// **'На NVIDIA будет использоваться CUDA. Недостающие компоненты ускорения входят в размер загрузки.'**
  String get presetNote;

  /// No description provided for @presetGigaEdge.
  ///
  /// In ru, this message translates to:
  /// **'GigaEdge + WeSpeaker · Рекомендуем'**
  String get presetGigaEdge;

  /// No description provided for @presetFast.
  ///
  /// In ru, this message translates to:
  /// **'Скорость'**
  String get presetFast;

  /// No description provided for @presetAccurate.
  ///
  /// In ru, this message translates to:
  /// **'Качество распознавания'**
  String get presetAccurate;

  /// No description provided for @presetCharacters.
  ///
  /// In ru, this message translates to:
  /// **'Тембры персонажей'**
  String get presetCharacters;

  /// No description provided for @presetLora.
  ///
  /// In ru, this message translates to:
  /// **'Персонажи с LoRA'**
  String get presetLora;

  /// No description provided for @presetFastNote.
  ///
  /// In ru, this message translates to:
  /// **'Быстрые диалоги без переноса тембра. GigaAM-v4 → Marian → Vosk.'**
  String get presetFastNote;

  /// No description provided for @presetAccurateNote.
  ///
  /// In ru, this message translates to:
  /// **'Для сложной речи. Whisper Small → Marian → Vosk. Распознавание займёт больше времени.'**
  String get presetAccurateNote;

  /// No description provided for @presetCharactersNote.
  ///
  /// In ru, this message translates to:
  /// **'GigaAM-v4 → Marian → Vosk и OpenVoice. Узнаёт персонажей и переносит тембр.'**
  String get presetCharactersNote;

  /// No description provided for @presetLoraNote.
  ///
  /// In ru, this message translates to:
  /// **'GigaAM-v4 → Marian → OmniVoice с LoRA. Для остальных голосов — Vosk и OpenVoice. Обучите LoRA на карточке персонажа. На CPU озвучка может отставать.'**
  String get presetLoraNote;

  /// No description provided for @presetApply.
  ///
  /// In ru, this message translates to:
  /// **'Применить набор'**
  String get presetApply;

  /// No description provided for @presetDownload.
  ///
  /// In ru, this message translates to:
  /// **'Скачать и применить'**
  String get presetDownload;

  /// No description provided for @presetApplied.
  ///
  /// In ru, this message translates to:
  /// **'Набор применён'**
  String get presetApplied;

  /// No description provided for @presetInterrupted.
  ///
  /// In ru, this message translates to:
  /// **'Установка не завершена. Проверьте загрузки ниже и повторите попытку.'**
  String get presetInterrupted;

  /// No description provided for @presetInUse.
  ///
  /// In ru, this message translates to:
  /// **'Модели готовы. Остановите перевод и примените набор.'**
  String get presetInUse;

  /// No description provided for @presetInstalling.
  ///
  /// In ru, this message translates to:
  /// **'Устанавливаем модели…'**
  String get presetInstalling;

  /// No description provided for @characterAdapterButton.
  ///
  /// In ru, this message translates to:
  /// **'Выбрать голос или обучить LoRA'**
  String get characterAdapterButton;

  /// No description provided for @listenTrainingClip.
  ///
  /// In ru, this message translates to:
  /// **'Прослушать реплику для обучения'**
  String get listenTrainingClip;

  /// No description provided for @appTitle.
  ///
  /// In ru, this message translates to:
  /// **'LoreDub'**
  String get appTitle;

  /// No description provided for @translatorTitle.
  ///
  /// In ru, this message translates to:
  /// **'Перевод с английского на русский'**
  String get translatorTitle;

  /// No description provided for @translatorNote.
  ///
  /// In ru, this message translates to:
  /// **'Выбор переключит озвучку на русский. Marian входит в языковой пакет. GigaChat 3.1 работает через локальную Ollama и самостоятельно выбирает устройство.'**
  String get translatorNote;

  /// No description provided for @ollamaOffline.
  ///
  /// In ru, this message translates to:
  /// **'Ollama не отвечает. Запустите её или откройте страницу установки. Затем загрузите GigaChat командой ниже.'**
  String get ollamaOffline;

  /// No description provided for @ollamaMissingModel.
  ///
  /// In ru, this message translates to:
  /// **'Ollama работает. Для загрузки GigaChat 3.1 (6,47 ГБ) выполните команду в терминале.'**
  String get ollamaMissingModel;

  /// No description provided for @ollamaReady.
  ///
  /// In ru, this message translates to:
  /// **'Ollama доступна. GigaChat 3.1 Q4_K_M установлена.'**
  String get ollamaReady;

  /// No description provided for @ollamaInstall.
  ///
  /// In ru, this message translates to:
  /// **'Установить Ollama'**
  String get ollamaInstall;

  /// No description provided for @ollamaRetry.
  ///
  /// In ru, this message translates to:
  /// **'Проверить ещё раз'**
  String get ollamaRetry;

  /// No description provided for @gigaAmNote.
  ///
  /// In ru, this message translates to:
  /// **'GigaAM-v4 распознаёт английскую речь. Выбор модели задаёт перевод с английского на русский.'**
  String get gigaAmNote;

  /// No description provided for @omniVoiceNote.
  ///
  /// In ru, this message translates to:
  /// **'Русская озвучка персонажей с LoRA. Выбор и обучение в меню карточки персонажа. Веса k2-fsa/OmniVoice распространяются по CC BY-NC для некоммерческого использования.'**
  String get omniVoiceNote;

  /// No description provided for @adapterNote.
  ///
  /// In ru, this message translates to:
  /// **'Выберите способ озвучки этой карточки. Включится режим «Голос оригинала». OpenVoice распознаёт персонажа в обоих режимах. LoRA использует OmniVoice для синтеза.'**
  String get adapterNote;

  /// No description provided for @adapterNeedsModel.
  ///
  /// In ru, this message translates to:
  /// **'Скачайте OmniVoice в разделе «Модели» и выберите русский язык озвучки.'**
  String get adapterNeedsModel;

  /// No description provided for @adapterTrainingNote.
  ///
  /// In ru, this message translates to:
  /// **'Для обучения нужна чистая английская запись с карточки длительностью от 1 до 30 секунд. Введите её точный текст. После 24 шагов обучения новый адаптер заменит прежний. Используйте записи с разрешения владельца голоса.'**
  String get adapterTrainingNote;

  /// No description provided for @trainAdapter.
  ///
  /// In ru, this message translates to:
  /// **'Обучить LoRA'**
  String get trainAdapter;

  /// No description provided for @useAdapter.
  ///
  /// In ru, this message translates to:
  /// **'Своя LoRA'**
  String get useAdapter;

  /// No description provided for @importAdapter.
  ///
  /// In ru, this message translates to:
  /// **'Выбрать .safetensors'**
  String get importAdapter;

  /// No description provided for @adapterTranscript.
  ///
  /// In ru, this message translates to:
  /// **'Текст записи на английском'**
  String get adapterTranscript;

  /// No description provided for @optionalModels.
  ///
  /// In ru, this message translates to:
  /// **'ДОПОЛНИТЕЛЬНЫЕ МОДЕЛИ'**
  String get optionalModels;

  /// No description provided for @navGroupDubbing.
  ///
  /// In ru, this message translates to:
  /// **'ПЕРЕВОД'**
  String get navGroupDubbing;

  /// No description provided for @navGroupSetup.
  ///
  /// In ru, this message translates to:
  /// **'ПОДГОТОВКА'**
  String get navGroupSetup;

  /// No description provided for @liveViewDubbing.
  ///
  /// In ru, this message translates to:
  /// **'Дубляж'**
  String get liveViewDubbing;

  /// No description provided for @liveViewScheme.
  ///
  /// In ru, this message translates to:
  /// **'Схема'**
  String get liveViewScheme;

  /// No description provided for @screenViewReading.
  ///
  /// In ru, this message translates to:
  /// **'Перевод с экрана'**
  String get screenViewReading;

  /// No description provided for @screenViewScheme.
  ///
  /// In ru, this message translates to:
  /// **'Схема'**
  String get screenViewScheme;

  /// No description provided for @navLive.
  ///
  /// In ru, this message translates to:
  /// **'Эфир'**
  String get navLive;

  /// No description provided for @headerLive.
  ///
  /// In ru, this message translates to:
  /// **'ЖИВОЙ ГОЛОС'**
  String get headerLive;

  /// No description provided for @headerScreen.
  ///
  /// In ru, this message translates to:
  /// **'ТЕКСТ С ЭКРАНА'**
  String get headerScreen;

  /// No description provided for @headerCharacters.
  ///
  /// In ru, this message translates to:
  /// **'СОСТАВ ПЕРСОНАЖЕЙ'**
  String get headerCharacters;

  /// No description provided for @headerPipeline.
  ///
  /// In ru, this message translates to:
  /// **'ПУТЬ СИГНАЛА'**
  String get headerPipeline;

  /// No description provided for @headerModels.
  ///
  /// In ru, this message translates to:
  /// **'БАНК МОДЕЛЕЙ'**
  String get headerModels;

  /// No description provided for @headerSettings.
  ///
  /// In ru, this message translates to:
  /// **'НАСТРОЙКА СИГНАЛА'**
  String get headerSettings;

  /// No description provided for @areaGameInput.
  ///
  /// In ru, this message translates to:
  /// **'ИСТОЧНИК'**
  String get areaGameInput;

  /// No description provided for @areaTranscript.
  ///
  /// In ru, this message translates to:
  /// **'РАСШИФРОВКА'**
  String get areaTranscript;

  /// No description provided for @areaSceneVoices.
  ///
  /// In ru, this message translates to:
  /// **'ГОЛОСА СЦЕНЫ'**
  String get areaSceneVoices;

  /// No description provided for @areaScreenCapture.
  ///
  /// In ru, this message translates to:
  /// **'ЗАХВАТ ЭКРАНА'**
  String get areaScreenCapture;

  /// No description provided for @areaSubtitleFrame.
  ///
  /// In ru, this message translates to:
  /// **'РАМКА СУБТИТРОВ'**
  String get areaSubtitleFrame;

  /// No description provided for @areaSnippetOnly.
  ///
  /// In ru, this message translates to:
  /// **'ТОЛЬКО ВЫДЕЛЕННЫЙ ТЕКСТ'**
  String get areaSnippetOnly;

  /// No description provided for @areaSubtitles.
  ///
  /// In ru, this message translates to:
  /// **'СУБТИТРЫ'**
  String get areaSubtitles;

  /// No description provided for @areaSelectedText.
  ///
  /// In ru, this message translates to:
  /// **'ВЫДЕЛЕННЫЙ ТЕКСТ'**
  String get areaSelectedText;

  /// No description provided for @areaVoiceRecording.
  ///
  /// In ru, this message translates to:
  /// **'ЗАПИСЬ ГОЛОСА'**
  String get areaVoiceRecording;

  /// No description provided for @areaCast.
  ///
  /// In ru, this message translates to:
  /// **'СОСТАВ'**
  String get areaCast;

  /// No description provided for @areaPacks.
  ///
  /// In ru, this message translates to:
  /// **'ПАКЕТЫ'**
  String get areaPacks;

  /// No description provided for @sizeMegabytes.
  ///
  /// In ru, this message translates to:
  /// **'{value} МБ'**
  String sizeMegabytes(String value);

  /// No description provided for @sizeGigabytes.
  ///
  /// In ru, this message translates to:
  /// **'{value} ГБ'**
  String sizeGigabytes(String value);

  /// No description provided for @navSnapshot.
  ///
  /// In ru, this message translates to:
  /// **'Экран'**
  String get navSnapshot;

  /// No description provided for @headerGlossary.
  ///
  /// In ru, this message translates to:
  /// **'СЛОВАРЬ ИГРЫ'**
  String get headerGlossary;

  /// No description provided for @transcriptCorrect.
  ///
  /// In ru, this message translates to:
  /// **'Записать в словарь'**
  String get transcriptCorrect;

  /// No description provided for @transcriptCorrectTitle.
  ///
  /// In ru, this message translates to:
  /// **'Как говорить эту реплику'**
  String get transcriptCorrectTitle;

  /// No description provided for @transcriptCorrectNote.
  ///
  /// In ru, this message translates to:
  /// **'Ляжет в «Словарь» как фраза и будет звучать так всякий раз, когда игра скажет эту строку — в любой игре и с ближайшей реплики, а не со следующего запуска.'**
  String get transcriptCorrectNote;

  /// No description provided for @navGlossary.
  ///
  /// In ru, this message translates to:
  /// **'Словарь'**
  String get navGlossary;

  /// No description provided for @titleGlossary.
  ///
  /// In ru, this message translates to:
  /// **'Что дубляж знать не может'**
  String get titleGlossary;

  /// No description provided for @glossaryExport.
  ///
  /// In ru, this message translates to:
  /// **'Выгрузить'**
  String get glossaryExport;

  /// No description provided for @glossaryImport.
  ///
  /// In ru, this message translates to:
  /// **'Импорт'**
  String get glossaryImport;

  /// No description provided for @failureGlossaryExportFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось выгрузить словарь: {detail}'**
  String failureGlossaryExportFailed(String detail);

  /// No description provided for @failureGlossaryImportFailed.
  ///
  /// In ru, this message translates to:
  /// **'В файле {detail} нет словаря'**
  String failureGlossaryImportFailed(String detail);

  /// No description provided for @glossaryPhrases.
  ///
  /// In ru, this message translates to:
  /// **'ФРАЗЫ'**
  String get glossaryPhrases;

  /// No description provided for @glossaryPhrasesNote.
  ///
  /// In ru, this message translates to:
  /// **'Целая реплика с вашим переводом: ответ берётся отсюда, модель даже не спрашивают. Здесь место идиомам, в которых модель не ошибается, а просто не знает игры: «Fire in the hole!» она переводит как «Огонь в дыру!». Сравнение идёт по предложению целиком, без оглядки на регистр и пробелы.'**
  String get glossaryPhrasesNote;

  /// No description provided for @glossaryPhraseSource.
  ///
  /// In ru, this message translates to:
  /// **'Реплика по-английски'**
  String get glossaryPhraseSource;

  /// No description provided for @glossaryPhraseReading.
  ///
  /// In ru, this message translates to:
  /// **'Как её говорить'**
  String get glossaryPhraseReading;

  /// No description provided for @glossaryNames.
  ///
  /// In ru, this message translates to:
  /// **'ИМЕНА'**
  String get glossaryNames;

  /// No description provided for @glossaryNamesNote.
  ///
  /// In ru, this message translates to:
  /// **'Имя, которое переводчик оставил латиницей — и только там запись и сработает. По замерам модель сама транслитерирует и правильно склоняет имена, которые ей даются («The people of Megaton» — «Жители Мегатона»), и подмена по всей строке сломала бы падеж. Без записи оставшаяся латиница просто транслитерируется: Rapture — «Раптур».'**
  String get glossaryNamesNote;

  /// No description provided for @glossaryNameSource.
  ///
  /// In ru, this message translates to:
  /// **'Имя по-английски'**
  String get glossaryNameSource;

  /// No description provided for @glossaryNameReading.
  ///
  /// In ru, this message translates to:
  /// **'Как его говорить'**
  String get glossaryNameReading;

  /// No description provided for @glossaryWords.
  ///
  /// In ru, this message translates to:
  /// **'СЛОВА'**
  String get glossaryWords;

  /// No description provided for @glossaryWordsNote.
  ///
  /// In ru, this message translates to:
  /// **'Слово из уже переведённой реплики, заменённое на ваше — единственная запись, которая смотрит на язык озвучки, а не на английский. Модель обычно переводит имя одинаково и правильно склоняет: на восьми проверенных строках Vault семь раз стал «Убежищем», а на восьмой — «Хранилищем», и достать до этого больше нечем. Меняется слово целиком: перенос окончания на другое слово давал «Восторге» и «Восторгя», так что склонённую форму запись пропустит, зато несуществующую не придумает. Короткое обиходное слово сюда лучше не писать: оно встретится там, где вы его не ждали.'**
  String get glossaryWordsNote;

  /// No description provided for @glossaryWordSource.
  ///
  /// In ru, this message translates to:
  /// **'Как говорится сейчас'**
  String get glossaryWordSource;

  /// No description provided for @glossaryWordReading.
  ///
  /// In ru, this message translates to:
  /// **'Как говорить'**
  String get glossaryWordReading;

  /// No description provided for @glossaryEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Пока пусто.'**
  String get glossaryEmpty;

  /// No description provided for @glossaryAllHidden.
  ///
  /// In ru, this message translates to:
  /// **'Записи здесь есть, но их скрывает поиск или фильтр.'**
  String get glossaryAllHidden;

  /// No description provided for @transcriptSilenced.
  ///
  /// In ru, this message translates to:
  /// **'не озвучено по словарю'**
  String get transcriptSilenced;

  /// No description provided for @transcriptCorrectSilence.
  ///
  /// In ru, this message translates to:
  /// **'Не озвучивать'**
  String get transcriptCorrectSilence;

  /// No description provided for @glossarySilence.
  ///
  /// In ru, this message translates to:
  /// **'Не озвучивать эту реплику'**
  String get glossarySilence;

  /// No description provided for @glossarySpeakAgain.
  ///
  /// In ru, this message translates to:
  /// **'Озвучивать снова'**
  String get glossarySpeakAgain;

  /// No description provided for @glossarySilenced.
  ///
  /// In ru, this message translates to:
  /// **'не озвучивается'**
  String get glossarySilenced;

  /// No description provided for @glossarySearch.
  ///
  /// In ru, this message translates to:
  /// **'Поиск по словарю'**
  String get glossarySearch;

  /// No description provided for @glossaryOnlyLoose.
  ///
  /// In ru, this message translates to:
  /// **'Не в пакетах'**
  String get glossaryOnlyLoose;

  /// No description provided for @glossaryOnlySilent.
  ///
  /// In ru, this message translates to:
  /// **'Не озвучиваемые'**
  String get glossaryOnlySilent;

  /// No description provided for @glossarySearchClear.
  ///
  /// In ru, this message translates to:
  /// **'Очистить поиск'**
  String get glossarySearchClear;

  /// No description provided for @glossaryPacks.
  ///
  /// In ru, this message translates to:
  /// **'ПАКЕТЫ'**
  String get glossaryPacks;

  /// No description provided for @glossaryPacksNote.
  ///
  /// In ru, this message translates to:
  /// **'Пакет — это способ прочитать словарь, а не место, куда записи переносятся: запись остаётся в своём списке, даже когда пакет её называет. Пока не включён ни один пакет, озвучка сверяется со всем, что записано. Как только включён хотя бы один, она сверяется только с включёнными — так пакет одной игры не тащит за собой имена другой. Включённых может быть несколько, их записи складываются. Когда пакеты стоят на схеме «Эфира», там решает схема: пакет применяет то, что можно встретить на его месте в линии, а если выключены все, «Эфир» не сверяется со словарём вовсе.'**
  String get glossaryPacksNote;

  /// No description provided for @glossaryPacksEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Пакетов пока нет. Создайте пакет и перетащите в него записи за рукоятку слева — так набор для одной игры передаётся одним файлом.'**
  String get glossaryPacksEmpty;

  /// No description provided for @glossaryPackDropHint.
  ///
  /// In ru, this message translates to:
  /// **'Перетащите сюда записи из списков выше.'**
  String get glossaryPackDropHint;

  /// No description provided for @glossaryPackNothingFound.
  ///
  /// In ru, this message translates to:
  /// **'В этом пакете ничего не нашлось.'**
  String get glossaryPackNothingFound;

  /// No description provided for @glossaryPackDragHint.
  ///
  /// In ru, this message translates to:
  /// **'Перетащить запись в пакет или выбрать пакет щелчком'**
  String get glossaryPackDragHint;

  /// No description provided for @glossaryPackImport.
  ///
  /// In ru, this message translates to:
  /// **'Загрузить пакет'**
  String get glossaryPackImport;

  /// No description provided for @charactersCardMenu.
  ///
  /// In ru, this message translates to:
  /// **'Ещё действия с персонажем'**
  String get charactersCardMenu;

  /// No description provided for @pipelineSchemeMenu.
  ///
  /// In ru, this message translates to:
  /// **'Ещё действия со схемой'**
  String get pipelineSchemeMenu;

  /// No description provided for @packsFileInto.
  ///
  /// In ru, this message translates to:
  /// **'В пакет «{name}»'**
  String packsFileInto(String name);

  /// No description provided for @glossaryImported.
  ///
  /// In ru, this message translates to:
  /// **'{entries, plural, =0{Ни одной записи не прочитано} one{Прочитана {entries} запись} few{Прочитано {entries} записи} other{Прочитано {entries} записей}} · {packs, plural, =0{без пакетов} one{{packs} пакет} few{{packs} пакета} other{{packs} пакетов}}'**
  String glossaryImported(int entries, int packs);

  /// No description provided for @glossaryPackActive.
  ///
  /// In ru, this message translates to:
  /// **'Активен'**
  String get glossaryPackActive;

  /// No description provided for @glossaryPackActiveHint.
  ///
  /// In ru, this message translates to:
  /// **'Пока включён хотя бы один пакет, озвучка сверяется только с включёнными'**
  String get glossaryPackActiveHint;

  /// No description provided for @glossaryPackDeleteMessage.
  ///
  /// In ru, this message translates to:
  /// **'Пакет «{name}» будет удалён. Записи останутся в своих списках.'**
  String glossaryPackDeleteMessage(String name);

  /// No description provided for @glossaryPackCount.
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, =0{пусто} one{{count} запись} few{{count} записи} other{{count} записей}}'**
  String glossaryPackCount(num count);

  /// No description provided for @glossaryAdd.
  ///
  /// In ru, this message translates to:
  /// **'Добавить'**
  String get glossaryAdd;

  /// No description provided for @glossaryRemove.
  ///
  /// In ru, this message translates to:
  /// **'Убрать'**
  String get glossaryRemove;

  /// No description provided for @navCharacters.
  ///
  /// In ru, this message translates to:
  /// **'Персонажи'**
  String get navCharacters;

  /// No description provided for @titleCharacters.
  ///
  /// In ru, this message translates to:
  /// **'Голоса персонажей'**
  String get titleCharacters;

  /// No description provided for @charactersNote.
  ///
  /// In ru, this message translates to:
  /// **'Карточка запоминает голос персонажа: подойдите к нему в игре, нажмите «Записать голос» и дайте ему поговорить. Персонажи общие для всех игр, и в «Эфире» их реплики озвучиваются закреплённым за ними голосом. Голос можно собрать и из готовых записей: перетащите их на карточку.'**
  String get charactersNote;

  /// No description provided for @voicesOnTheGraph.
  ///
  /// In ru, this message translates to:
  /// **'Какой персонаж будет читать реплику за кого, можно задать на экране «Схема».'**
  String get voicesOnTheGraph;

  /// No description provided for @charactersHowTo.
  ///
  /// In ru, this message translates to:
  /// **'Запустите запись, выберите процесс игры — и записывайте голоса по очереди.'**
  String get charactersHowTo;

  /// No description provided for @charactersNeedsConverter.
  ///
  /// In ru, this message translates to:
  /// **'Нужен конвертер голоса: скачайте его в разделе «Голос оригинала» на экране «Модели».'**
  String get charactersNeedsConverter;

  /// No description provided for @charactersSessionStart.
  ///
  /// In ru, this message translates to:
  /// **'Запустить запись'**
  String get charactersSessionStart;

  /// No description provided for @charactersSessionStop.
  ///
  /// In ru, this message translates to:
  /// **'Остановить запись'**
  String get charactersSessionStop;

  /// No description provided for @charactersAdd.
  ///
  /// In ru, this message translates to:
  /// **'Добавить'**
  String get charactersAdd;

  /// No description provided for @charactersImport.
  ///
  /// In ru, this message translates to:
  /// **'Импорт'**
  String get charactersImport;

  /// No description provided for @charactersExport.
  ///
  /// In ru, this message translates to:
  /// **'Экспорт'**
  String get charactersExport;

  /// No description provided for @charactersExportHint.
  ///
  /// In ru, this message translates to:
  /// **'Сохранить карточку в файл'**
  String get charactersExportHint;

  /// No description provided for @charactersExportAll.
  ///
  /// In ru, this message translates to:
  /// **'Выгрузить всех'**
  String get charactersExportAll;

  /// No description provided for @charactersNewName.
  ///
  /// In ru, this message translates to:
  /// **'Новый персонаж'**
  String get charactersNewName;

  /// No description provided for @charactersNameLabel.
  ///
  /// In ru, this message translates to:
  /// **'Имя персонажа'**
  String get charactersNameLabel;

  /// No description provided for @charactersEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Пока ни одного персонажа. Нажмите «Добавить» и запишите голос.'**
  String get charactersEmpty;

  /// No description provided for @charactersRecord.
  ///
  /// In ru, this message translates to:
  /// **'Записать голос'**
  String get charactersRecord;

  /// No description provided for @charactersPlayClip.
  ///
  /// In ru, this message translates to:
  /// **'Прослушать запись'**
  String get charactersPlayClip;

  /// No description provided for @charactersStopSound.
  ///
  /// In ru, this message translates to:
  /// **'Остановить воспроизведение'**
  String get charactersStopSound;

  /// No description provided for @charactersPreviewVoice.
  ///
  /// In ru, this message translates to:
  /// **'Послушать голос озвучки'**
  String get charactersPreviewVoice;

  /// No description provided for @charactersPreviewPlain.
  ///
  /// In ru, this message translates to:
  /// **'Послушать голос озвучки. Тембр персонажа не переносится: включите «Голос оригинала» на экране «Модели», иначе персонажа читает обычный голос синтеза'**
  String get charactersPreviewPlain;

  /// No description provided for @charactersPreviewLoading.
  ///
  /// In ru, this message translates to:
  /// **'Готовлю голос…'**
  String get charactersPreviewLoading;

  /// No description provided for @charactersPreviewNeedsModel.
  ///
  /// In ru, this message translates to:
  /// **'Нужна модель озвучки: загрузите её на экране «Модели»'**
  String get charactersPreviewNeedsModel;

  /// No description provided for @charactersPreviewWhileDubbing.
  ///
  /// In ru, this message translates to:
  /// **'Голос нельзя послушать, пока идёт озвучка'**
  String get charactersPreviewWhileDubbing;

  /// No description provided for @charactersPlayingClip.
  ///
  /// In ru, this message translates to:
  /// **'Звучит…'**
  String get charactersPlayingClip;

  /// No description provided for @charactersNoClip.
  ///
  /// In ru, this message translates to:
  /// **'Записи нет: карточка пришла из файла, в нём только отпечаток голоса'**
  String get charactersNoClip;

  /// No description provided for @charactersRecordStop.
  ///
  /// In ru, this message translates to:
  /// **'Остановить'**
  String get charactersRecordStop;

  /// No description provided for @charactersRecording.
  ///
  /// In ru, this message translates to:
  /// **'Идёт запись — пусть персонаж говорит'**
  String get charactersRecording;

  /// No description provided for @charactersHeard.
  ///
  /// In ru, this message translates to:
  /// **'Записано {seconds} с'**
  String charactersHeard(String seconds);

  /// No description provided for @charactersNoVoice.
  ///
  /// In ru, this message translates to:
  /// **'Голос ещё не записан'**
  String get charactersNoVoice;

  /// No description provided for @charactersBuilding.
  ///
  /// In ru, this message translates to:
  /// **'Считаю голос из файлов…'**
  String get charactersBuilding;

  /// No description provided for @charactersBuiltFrom.
  ///
  /// In ru, this message translates to:
  /// **'Собран из {files} записей · сходство {agreement}'**
  String charactersBuiltFrom(int files, String agreement);

  /// No description provided for @charactersBuiltFromOne.
  ///
  /// In ru, this message translates to:
  /// **'Собран из одной записи'**
  String get charactersBuiltFromOne;

  /// No description provided for @charactersBuiltApart.
  ///
  /// In ru, this message translates to:
  /// **'Записи звучат как разные голоса'**
  String get charactersBuiltApart;

  /// No description provided for @charactersBuiltSkipped.
  ///
  /// In ru, this message translates to:
  /// **'Без голоса: {files}'**
  String charactersBuiltSkipped(int files);

  /// No description provided for @charactersVoiceKept.
  ///
  /// In ru, this message translates to:
  /// **'Голос записан · {seconds} с · {gender}'**
  String charactersVoiceKept(String seconds, String gender);

  /// No description provided for @charactersGenderUnknown.
  ///
  /// In ru, this message translates to:
  /// **'пол не определён'**
  String get charactersGenderUnknown;

  /// No description provided for @charactersDelete.
  ///
  /// In ru, this message translates to:
  /// **'Удалить персонажа'**
  String get charactersDelete;

  /// No description provided for @charactersVoicedByHint.
  ///
  /// In ru, this message translates to:
  /// **'Озвучивать голосом другого персонажа'**
  String get charactersVoicedByHint;

  /// No description provided for @charactersOwnVoice.
  ///
  /// In ru, this message translates to:
  /// **'Своим голосом'**
  String get charactersOwnVoice;

  /// No description provided for @charactersDeleteTitle.
  ///
  /// In ru, this message translates to:
  /// **'Удалить персонажа?'**
  String get charactersDeleteTitle;

  /// No description provided for @charactersDeleteMessage.
  ///
  /// In ru, this message translates to:
  /// **'Карточка «{name}» и записанный голос будут удалены.'**
  String charactersDeleteMessage(String name);

  /// No description provided for @charactersDeleteConfirm.
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get charactersDeleteConfirm;

  /// No description provided for @charactersDeleteCancel.
  ///
  /// In ru, this message translates to:
  /// **'Отмена'**
  String get charactersDeleteCancel;

  /// No description provided for @charactersImported.
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, =0{Ни одного персонажа не добавлено} one{Добавлен {count} персонаж} few{Добавлено {count} персонажа} other{Добавлено {count} персонажей}}'**
  String charactersImported(int count);

  /// No description provided for @charactersInPacks.
  ///
  /// In ru, this message translates to:
  /// **'В пакетах: {packs}'**
  String charactersInPacks(String packs);

  /// No description provided for @packsAdd.
  ///
  /// In ru, this message translates to:
  /// **'Создать пакет'**
  String get packsAdd;

  /// No description provided for @packsNewName.
  ///
  /// In ru, this message translates to:
  /// **'Новый пакет'**
  String get packsNewName;

  /// No description provided for @packsNameLabel.
  ///
  /// In ru, this message translates to:
  /// **'Название пакета'**
  String get packsNameLabel;

  /// No description provided for @packsFilter.
  ///
  /// In ru, this message translates to:
  /// **'Фильтр по названию пакета'**
  String get packsFilter;

  /// No description provided for @packsFilterClear.
  ///
  /// In ru, this message translates to:
  /// **'Очистить фильтр'**
  String get packsFilterClear;

  /// No description provided for @packsFilterNothing.
  ///
  /// In ru, this message translates to:
  /// **'Пакетов с таким названием нет.'**
  String get packsFilterNothing;

  /// No description provided for @packsEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Пакетов пока нет. Создайте пакет и перетащите в него карточки — так набор персонажей можно передать одним файлом.'**
  String get packsEmpty;

  /// No description provided for @packsDropHint.
  ///
  /// In ru, this message translates to:
  /// **'Перетащите сюда карточки персонажей.'**
  String get packsDropHint;

  /// No description provided for @packsExportHint.
  ///
  /// In ru, this message translates to:
  /// **'Сохранить пакет в файл'**
  String get packsExportHint;

  /// No description provided for @packsDelete.
  ///
  /// In ru, this message translates to:
  /// **'Удалить пакет'**
  String get packsDelete;

  /// No description provided for @packsRemoveMember.
  ///
  /// In ru, this message translates to:
  /// **'Убрать из пакета'**
  String get packsRemoveMember;

  /// No description provided for @packsCount.
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, =0{пусто} one{{count} персонаж} few{{count} персонажа} other{{count} персонажей}}'**
  String packsCount(int count);

  /// No description provided for @packsDeleteTitle.
  ///
  /// In ru, this message translates to:
  /// **'Удалить пакет?'**
  String get packsDeleteTitle;

  /// No description provided for @packsDeleteMessage.
  ///
  /// In ru, this message translates to:
  /// **'Пакет «{name}» будет удалён. Персонажи останутся в общем списке.'**
  String packsDeleteMessage(String name);

  /// No description provided for @packsImported.
  ///
  /// In ru, this message translates to:
  /// **'{packs, plural, one{Добавлен {packs} пакет} few{Добавлено {packs} пакета} other{Добавлено {packs} пакетов}} · {characters, plural, one{{characters} персонаж} few{{characters} персонажа} other{{characters} персонажей}}'**
  String packsImported(int packs, int characters);

  /// No description provided for @navModels.
  ///
  /// In ru, this message translates to:
  /// **'Модели'**
  String get navModels;

  /// No description provided for @navSettings.
  ///
  /// In ru, this message translates to:
  /// **'Настройки'**
  String get navSettings;

  /// No description provided for @titleLive.
  ///
  /// In ru, this message translates to:
  /// **'Перевод игры'**
  String get titleLive;

  /// No description provided for @titleSnapshot.
  ///
  /// In ru, this message translates to:
  /// **'Перевод с экрана'**
  String get titleSnapshot;

  /// No description provided for @titleModels.
  ///
  /// In ru, this message translates to:
  /// **'Локальные модели'**
  String get titleModels;

  /// No description provided for @titleSettings.
  ///
  /// In ru, this message translates to:
  /// **'Настройки потока'**
  String get titleSettings;

  /// No description provided for @statusIdle.
  ///
  /// In ru, this message translates to:
  /// **'Остановлено'**
  String get statusIdle;

  /// No description provided for @statusStarting.
  ///
  /// In ru, this message translates to:
  /// **'Запуск…'**
  String get statusStarting;

  /// No description provided for @statusListening.
  ///
  /// In ru, this message translates to:
  /// **'Слушаю'**
  String get statusListening;

  /// No description provided for @statusSnapshotReady.
  ///
  /// In ru, this message translates to:
  /// **'Читаю экран'**
  String get statusSnapshotReady;

  /// No description provided for @statusPaused.
  ///
  /// In ru, this message translates to:
  /// **'Пауза'**
  String get statusPaused;

  /// No description provided for @statusStopping.
  ///
  /// In ru, this message translates to:
  /// **'Остановка…'**
  String get statusStopping;

  /// No description provided for @statusError.
  ///
  /// In ru, this message translates to:
  /// **'Ошибка'**
  String get statusError;

  /// No description provided for @routeNeededTitle.
  ///
  /// In ru, this message translates to:
  /// **'Путь не собран'**
  String get routeNeededTitle;

  /// No description provided for @routeNeededAction.
  ///
  /// In ru, this message translates to:
  /// **'К схеме'**
  String get routeNeededAction;

  /// No description provided for @modelsNeededTitle.
  ///
  /// In ru, this message translates to:
  /// **'Для первого запуска нужны модели'**
  String get modelsNeededTitle;

  /// No description provided for @modelsNeededNote.
  ///
  /// In ru, this message translates to:
  /// **'Они скачиваются отдельно и не входят в setup.'**
  String get modelsNeededNote;

  /// No description provided for @modelsNeededAction.
  ///
  /// In ru, this message translates to:
  /// **'Открыть модели'**
  String get modelsNeededAction;

  /// No description provided for @startChecklistTitle.
  ///
  /// In ru, this message translates to:
  /// **'Чтобы начать'**
  String get startChecklistTitle;

  /// No description provided for @startStepGame.
  ///
  /// In ru, this message translates to:
  /// **'Выберите игру в списке процессов'**
  String get startStepGame;

  /// No description provided for @processLabel.
  ///
  /// In ru, this message translates to:
  /// **'Процесс игры'**
  String get processLabel;

  /// No description provided for @processHint.
  ///
  /// In ru, this message translates to:
  /// **'Введите название процесса'**
  String get processHint;

  /// No description provided for @processEntry.
  ///
  /// In ru, this message translates to:
  /// **'{name}  ·  PID {pid}'**
  String processEntry(String name, int pid);

  /// No description provided for @captureProcessNote.
  ///
  /// In ru, this message translates to:
  /// **'Захватывается только звук выбранного процесса'**
  String get captureProcessNote;

  /// No description provided for @captureSystemNote.
  ///
  /// In ru, this message translates to:
  /// **'Захватывается весь дефолтный поток, кроме звука LoreDub'**
  String get captureSystemNote;

  /// No description provided for @settingsAudioSource.
  ///
  /// In ru, this message translates to:
  /// **'Источник звука'**
  String get settingsAudioSource;

  /// No description provided for @sourceSystem.
  ///
  /// In ru, this message translates to:
  /// **'Звук системы'**
  String get sourceSystem;

  /// No description provided for @sourceProcess.
  ///
  /// In ru, this message translates to:
  /// **'Звук игры'**
  String get sourceProcess;

  /// No description provided for @refreshProcesses.
  ///
  /// In ru, this message translates to:
  /// **'Обновить список процессов'**
  String get refreshProcesses;

  /// No description provided for @targetLanguageLabel.
  ///
  /// In ru, this message translates to:
  /// **'Язык перевода'**
  String get targetLanguageLabel;

  /// No description provided for @translationFromLabel.
  ///
  /// In ru, this message translates to:
  /// **'С какого языка'**
  String get translationFromLabel;

  /// No description provided for @translationToLabel.
  ///
  /// In ru, this message translates to:
  /// **'На какой язык'**
  String get translationToLabel;

  /// No description provided for @translationFromWhisper.
  ///
  /// In ru, this message translates to:
  /// **'Whisper отдаёт английский текст, с какого бы языка ни говорила игра, — поэтому перевод всегда начинается с него.'**
  String get translationFromWhisper;

  /// No description provided for @translationFromScreen.
  ///
  /// In ru, this message translates to:
  /// **'С экрана в перевод идёт английский текст: Windows OCR читает его как есть, и перевод начинается с него.'**
  String get translationFromScreen;

  /// No description provided for @languageWithoutModels.
  ///
  /// In ru, this message translates to:
  /// **'{language} · нет моделей'**
  String languageWithoutModels(String language);

  /// No description provided for @sourceLanguageLabel.
  ///
  /// In ru, this message translates to:
  /// **'Язык оригинала'**
  String get sourceLanguageLabel;

  /// No description provided for @detectLanguage.
  ///
  /// In ru, this message translates to:
  /// **'Определять язык'**
  String get detectLanguage;

  /// No description provided for @detectedLanguage.
  ///
  /// In ru, this message translates to:
  /// **'Определён: {language}'**
  String detectedLanguage(String language);

  /// No description provided for @startDubbing.
  ///
  /// In ru, this message translates to:
  /// **'Начать перевод'**
  String get startDubbing;

  /// No description provided for @stopDubbing.
  ///
  /// In ru, this message translates to:
  /// **'Остановить'**
  String get stopDubbing;

  /// No description provided for @stopHint.
  ///
  /// In ru, this message translates to:
  /// **'Остановить перевод полностью'**
  String get stopHint;

  /// No description provided for @pauseDubbing.
  ///
  /// In ru, this message translates to:
  /// **'Пауза'**
  String get pauseDubbing;

  /// No description provided for @pauseHint.
  ///
  /// In ru, this message translates to:
  /// **'Пауза: модели остаются загруженными, игра звучит в полную громкость'**
  String get pauseHint;

  /// No description provided for @resumeDubbing.
  ///
  /// In ru, this message translates to:
  /// **'Продолжить'**
  String get resumeDubbing;

  /// No description provided for @snapshotHowTo.
  ///
  /// In ru, this message translates to:
  /// **'Удерживайте <kbd>{hotkey}</kbd>, обведите мышью текст поверх игры и отпустите клавишу — LoreDub прочитает его, переведёт и озвучит.'**
  String snapshotHowTo(String hotkey);

  /// No description provided for @screenVoices.
  ///
  /// In ru, this message translates to:
  /// **'Определять голоса персонажей'**
  String get screenVoices;

  /// No description provided for @screenVoicesNote.
  ///
  /// In ru, this message translates to:
  /// **'Пока субтитры читаются, LoreDub слушает игру и озвучивает реплику голосом того, кто говорил, когда она появилась. Речь при этом не распознаётся — слышно только, кто говорит.'**
  String get screenVoicesNote;

  /// No description provided for @screenHowTo.
  ///
  /// In ru, this message translates to:
  /// **'Пока сеанс идёт, субтитры в рамке читаются и озвучиваются сами — озвучивается только то, что в них прибавилось.'**
  String get screenHowTo;

  /// No description provided for @screenPickGame.
  ///
  /// In ru, this message translates to:
  /// **'Выберите игру, чтобы читать её экран'**
  String get screenPickGame;

  /// No description provided for @snapshotNoHotkey.
  ///
  /// In ru, this message translates to:
  /// **'Клавиша выделения не назначена.'**
  String get snapshotNoHotkey;

  /// No description provided for @snapshotOpenSettings.
  ///
  /// In ru, this message translates to:
  /// **'Назначить в настройках'**
  String get snapshotOpenSettings;

  /// No description provided for @snapshotNote.
  ///
  /// In ru, this message translates to:
  /// **'Загружаются только переводчик и голос ({language}), без распознавания речи. Читается окно выбранной игры, пока оно впереди — игра должна идти в оконном или полноэкранном оконном режиме.'**
  String snapshotNote(String language);

  /// No description provided for @screenSourceWindow.
  ///
  /// In ru, this message translates to:
  /// **'Окно игры'**
  String get screenSourceWindow;

  /// No description provided for @screenSourceScreen.
  ///
  /// In ru, this message translates to:
  /// **'Весь экран'**
  String get screenSourceScreen;

  /// No description provided for @screenWholeNote.
  ///
  /// In ru, this message translates to:
  /// **'Загружаются только переводчик и голос ({language}), без распознавания речи. Читается всё, что на экране, какое бы окно ни было впереди — подходит и для игры без обычного окна. Игру выбирать не нужно.'**
  String screenWholeNote(String language);

  /// No description provided for @snapshotStart.
  ///
  /// In ru, this message translates to:
  /// **'Запустить'**
  String get snapshotStart;

  /// No description provided for @snapshotStop.
  ///
  /// In ru, this message translates to:
  /// **'Остановить'**
  String get snapshotStop;

  /// No description provided for @snapshotReading.
  ///
  /// In ru, this message translates to:
  /// **'Читаю и перевожу фрагмент…'**
  String get snapshotReading;

  /// No description provided for @snapshotMissed.
  ///
  /// In ru, this message translates to:
  /// **'В выделенной области текст не найден'**
  String get snapshotMissed;

  /// No description provided for @snapshotInLive.
  ///
  /// In ru, this message translates to:
  /// **'Идёт «Эфир» — клавиша выделения работает и в нём'**
  String get snapshotInLive;

  /// No description provided for @snapshotEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Выделенные фрагменты появятся здесь'**
  String get snapshotEmpty;

  /// No description provided for @snapshotClearTooltip.
  ///
  /// In ru, this message translates to:
  /// **'Убрать фрагменты из списка'**
  String get snapshotClearTooltip;

  /// No description provided for @settingsHotkeys.
  ///
  /// In ru, this message translates to:
  /// **'Горячие клавиши'**
  String get settingsHotkeys;

  /// No description provided for @hotkeysNote.
  ///
  /// In ru, this message translates to:
  /// **'Работают, пока идёт «Эфир» или «Экран», даже когда на экране игра; назначенное сочетание тогда до игры не доходит. Клавиши выделения и рамки держат нажатыми, пока обводят область мышью.'**
  String get hotkeysNote;

  /// No description provided for @startPaused.
  ///
  /// In ru, this message translates to:
  /// **'Запускать «Эфир» на паузе'**
  String get startPaused;

  /// No description provided for @startPausedNote.
  ///
  /// In ru, this message translates to:
  /// **'Если включено, модели загрузятся заранее, а перевод начнётся по кнопке «Продолжить» или горячей клавише. На паузе речь не записывается.'**
  String get startPausedNote;

  /// No description provided for @hotkeyTogglePause.
  ///
  /// In ru, this message translates to:
  /// **'Пауза / продолжить'**
  String get hotkeyTogglePause;

  /// No description provided for @configurePauseKey.
  ///
  /// In ru, this message translates to:
  /// **'Настроить клавишу в игре'**
  String get configurePauseKey;

  /// No description provided for @linuxPauseNote.
  ///
  /// In ru, this message translates to:
  /// **'Выберите в системном окне сочетание для паузы и продолжения перевода. Оно действует в «Эфире».'**
  String get linuxPauseNote;

  /// No description provided for @pauseKeyUnavailable.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось настроить горячую клавишу в Linux. Управлять паузой можно в «Эфире», на схеме или в настройках.'**
  String get pauseKeyUnavailable;

  /// No description provided for @hotkeyPause.
  ///
  /// In ru, this message translates to:
  /// **'Пауза'**
  String get hotkeyPause;

  /// No description provided for @hotkeyResume.
  ///
  /// In ru, this message translates to:
  /// **'Продолжить'**
  String get hotkeyResume;

  /// No description provided for @hotkeySnapshot.
  ///
  /// In ru, this message translates to:
  /// **'Выделение области'**
  String get hotkeySnapshot;

  /// No description provided for @showFrameOverlay.
  ///
  /// In ru, this message translates to:
  /// **'Отображать рамку'**
  String get showFrameOverlay;

  /// No description provided for @hotkeyFrameOverlay.
  ///
  /// In ru, this message translates to:
  /// **'Показать рамку'**
  String get hotkeyFrameOverlay;

  /// No description provided for @hotkeyFrame.
  ///
  /// In ru, this message translates to:
  /// **'Рамка субтитров'**
  String get hotkeyFrame;

  /// No description provided for @frameHowTo.
  ///
  /// In ru, this message translates to:
  /// **'Во время игры рамку можно обвести заново: удерживайте <kbd>{hotkey}</kbd>, выделите место с субтитрами и отпустите — выделение исчезнет, а чтение продолжится в новой рамке.'**
  String frameHowTo(String hotkey);

  /// No description provided for @frameMissed.
  ///
  /// In ru, this message translates to:
  /// **'Выделение не попало в окно игры — рамка осталась прежней'**
  String get frameMissed;

  /// No description provided for @hotkeyUnset.
  ///
  /// In ru, this message translates to:
  /// **'Не назначено'**
  String get hotkeyUnset;

  /// No description provided for @hotkeyListening.
  ///
  /// In ru, this message translates to:
  /// **'Нажмите сочетание… (<kbd>Esc</kbd> — отмена)'**
  String get hotkeyListening;

  /// No description provided for @hotkeyClear.
  ///
  /// In ru, this message translates to:
  /// **'Убрать сочетание'**
  String get hotkeyClear;

  /// No description provided for @hotkeyNeedsModifier.
  ///
  /// In ru, this message translates to:
  /// **'Добавьте <kbd>Ctrl</kbd>, <kbd>Alt</kbd> или <kbd>Win</kbd>: одиночная клавиша перестала бы доходить до игры'**
  String get hotkeyNeedsModifier;

  /// No description provided for @hotkeyUnsupported.
  ///
  /// In ru, this message translates to:
  /// **'Эту клавишу назначить нельзя'**
  String get hotkeyUnsupported;

  /// No description provided for @hotkeyDuplicate.
  ///
  /// In ru, this message translates to:
  /// **'Это сочетание уже назначено на «{action}»'**
  String hotkeyDuplicate(String action);

  /// No description provided for @failureHotkeyTaken.
  ///
  /// In ru, this message translates to:
  /// **'Сочетание для «{action}» уже занято другой программой — назначьте другое в настройках.'**
  String failureHotkeyTaken(String action);

  /// No description provided for @failureGlossarySaveFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить словарь: {detail}'**
  String failureGlossarySaveFailed(String detail);

  /// No description provided for @failureCharactersSaveFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить персонажей: {detail}'**
  String failureCharactersSaveFailed(String detail);

  /// No description provided for @failureCharactersExportFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось выгрузить карточку: {detail}'**
  String failureCharactersExportFailed(String detail);

  /// No description provided for @failureCharactersImportFailed.
  ///
  /// In ru, this message translates to:
  /// **'В файле «{detail}» нет персонажей LoreDub.'**
  String failureCharactersImportFailed(String detail);

  /// No description provided for @sceneVoices.
  ///
  /// In ru, this message translates to:
  /// **'Голоса сцены'**
  String get sceneVoices;

  /// No description provided for @sceneVoicesNote.
  ///
  /// In ru, this message translates to:
  /// **'Кого LoreDub услышал в этом сеансе и чьим голосом он звучит.'**
  String get sceneVoicesNote;

  /// No description provided for @sceneVoicesEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Пока никто не заговорил. Нажмите «Определить голоса» — или запустите перевод, и голоса появятся сами.'**
  String get sceneVoicesEmpty;

  /// No description provided for @sceneVoicesListen.
  ///
  /// In ru, this message translates to:
  /// **'Определить голоса'**
  String get sceneVoicesListen;

  /// No description provided for @sceneVoicesListenStop.
  ///
  /// In ru, this message translates to:
  /// **'Остановить'**
  String get sceneVoicesListenStop;

  /// No description provided for @sceneVoicesListening.
  ///
  /// In ru, this message translates to:
  /// **'Слушаю игру. Голоса появляются здесь, как только персонажи заговорят, — перевод при этом не идёт.'**
  String get sceneVoicesListening;

  /// No description provided for @sceneVoiceHeardFor.
  ///
  /// In ru, this message translates to:
  /// **'Услышано {seconds} с'**
  String sceneVoiceHeardFor(String seconds);

  /// No description provided for @sceneVoicesNeedsConverter.
  ///
  /// In ru, this message translates to:
  /// **'Голоса различаются конвертером голоса: скачайте его на экране «Модели» и включите запоминание персонажей.'**
  String get sceneVoicesNeedsConverter;

  /// No description provided for @sceneVoiceUnknown.
  ///
  /// In ru, this message translates to:
  /// **'Голос {number}'**
  String sceneVoiceUnknown(int number);

  /// No description provided for @sceneVoiceAnonymous.
  ///
  /// In ru, this message translates to:
  /// **'Без опознания'**
  String get sceneVoiceAnonymous;

  /// No description provided for @sceneVoiceLines.
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{{count} реплика} few{{count} реплики} other{{count} реплик}}'**
  String sceneVoiceLines(int count);

  /// No description provided for @sceneVoiceReadAs.
  ///
  /// In ru, this message translates to:
  /// **'Озвучивать как'**
  String get sceneVoiceReadAs;

  /// No description provided for @sceneVoiceAsHeard.
  ///
  /// In ru, this message translates to:
  /// **'Как услышано'**
  String get sceneVoiceAsHeard;

  /// No description provided for @sceneVoiceNoCharacters.
  ///
  /// In ru, this message translates to:
  /// **'Запишите персонажей на экране «Персонажи», а на «Схеме» решите, кто кого озвучивает.'**
  String get sceneVoiceNoCharacters;

  /// No description provided for @sceneVoiceReplaced.
  ///
  /// In ru, this message translates to:
  /// **'Звучит как «{name}»'**
  String sceneVoiceReplaced(String name);

  /// No description provided for @failureOcrLanguageMissing.
  ///
  /// In ru, this message translates to:
  /// **'В Windows не установлено распознавание текста для языка «{language}». Добавьте язык: Параметры → Время и язык → Язык и регион → Добавить язык.'**
  String failureOcrLanguageMissing(String language);

  /// No description provided for @textLanguageLabel.
  ///
  /// In ru, this message translates to:
  /// **'Язык текста и озвучки'**
  String get textLanguageLabel;

  /// No description provided for @textLanguageNote.
  ///
  /// In ru, this message translates to:
  /// **'Язык озвучки меняется вместе с ним и в «Моделях»'**
  String get textLanguageNote;

  /// No description provided for @startingProgress.
  ///
  /// In ru, this message translates to:
  /// **'Запуск {percent}%'**
  String startingProgress(int percent);

  /// No description provided for @startingPlain.
  ///
  /// In ru, this message translates to:
  /// **'Запуск'**
  String get startingPlain;

  /// No description provided for @latencyMs.
  ///
  /// In ru, this message translates to:
  /// **'{value} мс'**
  String latencyMs(int value);

  /// No description provided for @emptyTranscript.
  ///
  /// In ru, this message translates to:
  /// **'Здесь появятся распознанные и переведённые реплики'**
  String get emptyTranscript;

  /// No description provided for @transcriptSpeakAgain.
  ///
  /// In ru, this message translates to:
  /// **'Прочитать ещё раз'**
  String get transcriptSpeakAgain;

  /// No description provided for @transcriptClear.
  ///
  /// In ru, this message translates to:
  /// **'Очистить'**
  String get transcriptClear;

  /// No description provided for @transcriptClearTooltip.
  ///
  /// In ru, this message translates to:
  /// **'Убрать все реплики из списка'**
  String get transcriptClearTooltip;

  /// No description provided for @pipelineSummaryDirect.
  ///
  /// In ru, this message translates to:
  /// **'Whisper → English → Vosk'**
  String get pipelineSummaryDirect;

  /// No description provided for @pipelineSummaryOcrDirect.
  ///
  /// In ru, this message translates to:
  /// **'Windows OCR → English → Vosk'**
  String get pipelineSummaryOcrDirect;

  /// No description provided for @pipelineSummaryOcrAsIs.
  ///
  /// In ru, this message translates to:
  /// **'Windows OCR → {language} → Vosk'**
  String pipelineSummaryOcrAsIs(String language);

  /// No description provided for @pipelineSummary.
  ///
  /// In ru, this message translates to:
  /// **'Whisper → English → Marian → {language} → Vosk'**
  String pipelineSummary(String language);

  /// No description provided for @pipelineSummaryOcr.
  ///
  /// In ru, this message translates to:
  /// **'Windows OCR → English → Marian → {language} → Vosk'**
  String pipelineSummaryOcr(String language);

  /// No description provided for @sectionRecognition.
  ///
  /// In ru, this message translates to:
  /// **'РАСПОЗНАВАНИЕ РЕЧИ'**
  String get sectionRecognition;

  /// No description provided for @sectionRecognitionNote.
  ///
  /// In ru, this message translates to:
  /// **'Выберите одну модель. GigaAM-v4 распознаёт английскую речь. Для перевода текста на русский выберите Marian или GigaChat.'**
  String get sectionRecognitionNote;

  /// No description provided for @sectionLanguages.
  ///
  /// In ru, this message translates to:
  /// **'ЯЗЫКИ ОЗВУЧКИ'**
  String get sectionLanguages;

  /// No description provided for @sectionLanguagesNote.
  ///
  /// In ru, this message translates to:
  /// **'Выберите синтезатор русской речи. Для переноса тембра в GigaEdge нужны OpenVoice и запись на карточке персонажа.'**
  String get sectionLanguagesNote;

  /// No description provided for @presetGigaEdgeNote.
  ///
  /// In ru, this message translates to:
  /// **'GigaAM-v4 → Marian → GigaEdge TTS. WeSpeaker узнаёт персонажа по записи на карточке. OpenVoice переносит его тембр. При сомнении звучит обычный голос GigaEdge.'**
  String get presetGigaEdgeNote;

  /// No description provided for @modelPartTranslation.
  ///
  /// In ru, this message translates to:
  /// **'перевод'**
  String get modelPartTranslation;

  /// No description provided for @modelPartVoice.
  ///
  /// In ru, this message translates to:
  /// **'голос'**
  String get modelPartVoice;

  /// No description provided for @modelPartConverter.
  ///
  /// In ru, this message translates to:
  /// **'конвертер голоса'**
  String get modelPartConverter;

  /// No description provided for @languageHintSelect.
  ///
  /// In ru, this message translates to:
  /// **'Нажмите, чтобы озвучивать на этом языке'**
  String get languageHintSelect;

  /// No description provided for @languageHintSelected.
  ///
  /// In ru, this message translates to:
  /// **'Озвучка идёт на этом языке'**
  String get languageHintSelected;

  /// No description provided for @languageHintLocked.
  ///
  /// In ru, this message translates to:
  /// **'Язык можно сменить, когда озвучка остановлена'**
  String get languageHintLocked;

  /// No description provided for @languageRemoveTitle.
  ///
  /// In ru, this message translates to:
  /// **'Удалить язык?'**
  String get languageRemoveTitle;

  /// No description provided for @languageRemoveMessage.
  ///
  /// In ru, this message translates to:
  /// **'Переводчик и голос языка «{language}» ({size}) будут удалены с диска. Скачать их заново можно в любой момент.'**
  String languageRemoveMessage(String language, String size);

  /// No description provided for @converterHintInUse.
  ///
  /// In ru, this message translates to:
  /// **'Работает в режиме «Голос оригинала»'**
  String get converterHintInUse;

  /// No description provided for @converterHintIdle.
  ///
  /// In ru, this message translates to:
  /// **'Нужен только для режима «Голос оригинала»'**
  String get converterHintIdle;

  /// No description provided for @modelInstalled.
  ///
  /// In ru, this message translates to:
  /// **'Установлена'**
  String get modelInstalled;

  /// No description provided for @downloadPause.
  ///
  /// In ru, this message translates to:
  /// **'Приостановить'**
  String get downloadPause;

  /// No description provided for @downloadResume.
  ///
  /// In ru, this message translates to:
  /// **'Продолжить'**
  String get downloadResume;

  /// No description provided for @downloadCancel.
  ///
  /// In ru, this message translates to:
  /// **'Отменить'**
  String get downloadCancel;

  /// No description provided for @downloadPaused.
  ///
  /// In ru, this message translates to:
  /// **'Приостановлено'**
  String get downloadPaused;

  /// No description provided for @downloadStopping.
  ///
  /// In ru, this message translates to:
  /// **'Останавливаю…'**
  String get downloadStopping;

  /// No description provided for @downloadCancelNotResumable.
  ///
  /// In ru, this message translates to:
  /// **'Отменить (продолжить будет нельзя)'**
  String get downloadCancelNotResumable;

  /// No description provided for @modelDownload.
  ///
  /// In ru, this message translates to:
  /// **'Скачать'**
  String get modelDownload;

  /// No description provided for @ocrRegionNote.
  ///
  /// In ru, this message translates to:
  /// **'Обведите мышью место, где игра пишет субтитры. Экран ниже — это окно игры в уменьшенном виде; рамка хранится в долях окна, поэтому подходит к любому разрешению.'**
  String get ocrRegionNote;

  /// No description provided for @ocrRegionValue.
  ///
  /// In ru, this message translates to:
  /// **'Рамка {width} × {height}% окна, отступ {left}% слева и {top}% сверху'**
  String ocrRegionValue(int width, int height, int left, int top);

  /// No description provided for @ocrRegionOfScreen.
  ///
  /// In ru, this message translates to:
  /// **'Рамка {width} × {height}% экрана, отступ {left}% слева и {top}% сверху'**
  String ocrRegionOfScreen(int width, int height, int left, int top);

  /// No description provided for @ocrRegionHelp.
  ///
  /// In ru, this message translates to:
  /// **'Тяните рамку, чтобы сдвинуть её, а углы и стороны — чтобы изменить размер. С клавиатуры стрелки двигают рамку, Shift со стрелками меняет размер.'**
  String get ocrRegionHelp;

  /// No description provided for @ocrRegionReset.
  ///
  /// In ru, this message translates to:
  /// **'Сбросить'**
  String get ocrRegionReset;

  /// No description provided for @settingsOriginalVolume.
  ///
  /// In ru, this message translates to:
  /// **'Оригинальный звук'**
  String get settingsOriginalVolume;

  /// No description provided for @duckWhileSpeaking.
  ///
  /// In ru, this message translates to:
  /// **'Приглушать только под перевод'**
  String get duckWhileSpeaking;

  /// No description provided for @duckWhileSpeakingNote.
  ///
  /// In ru, this message translates to:
  /// **'Игра играет в полную громкость, пока LoreDub молчит, и приглушается на время каждой озвученной реплики. Выключено — игра приглушена весь сеанс. Реплику, которую игра начнёт посреди озвучки, распознавание услышит такой же тихой, как при постоянном приглушении.'**
  String get duckWhileSpeakingNote;

  /// No description provided for @originalVolumeValue.
  ///
  /// In ru, this message translates to:
  /// **'Громкость процесса игры во время перевода: {percent}%'**
  String originalVolumeValue(int percent);

  /// No description provided for @settingsTtsSpeed.
  ///
  /// In ru, this message translates to:
  /// **'Скорость озвучки'**
  String get settingsTtsSpeed;

  /// No description provided for @hurryWhenQueued.
  ///
  /// In ru, this message translates to:
  /// **'Ускорять озвучку, когда реплики ждут очереди'**
  String get hurryWhenQueued;

  /// No description provided for @hurryWhenQueuedNote.
  ///
  /// In ru, this message translates to:
  /// **'Пока голос свободен, реплика читается с выбранной скоростью. Начиная с третьей ожидающей каждая добавляет десятую долю, но не быстрее чем в полтора раза от выбранной. Если отстаёт распознавание, а не голос, скорость не меняется: там очередь держит не озвучка.'**
  String get hurryWhenQueuedNote;

  /// No description provided for @speedValue.
  ///
  /// In ru, this message translates to:
  /// **'{value}×'**
  String speedValue(String value);

  /// No description provided for @settingsVoice.
  ///
  /// In ru, this message translates to:
  /// **'Голос озвучки'**
  String get settingsVoice;

  /// No description provided for @voiceNote.
  ///
  /// In ru, this message translates to:
  /// **'«Автоматически» подбирает мужской или женский голос под оригинал, а с запоминанием персонажей закрепляет за каждым свой голос. «Голос оригинала» вдобавок переносит на озвучку тембр самого говорящего.'**
  String get voiceNote;

  /// No description provided for @voiceAutomatic.
  ///
  /// In ru, this message translates to:
  /// **'Автоматически'**
  String get voiceAutomatic;

  /// No description provided for @voiceFixed.
  ///
  /// In ru, this message translates to:
  /// **'Выбрать'**
  String get voiceFixed;

  /// No description provided for @voiceFieldLabel.
  ///
  /// In ru, this message translates to:
  /// **'Голос'**
  String get voiceFieldLabel;

  /// No description provided for @voiceUnavailable.
  ///
  /// In ru, this message translates to:
  /// **'В пакете этого языка голоса только одного пола — выбрать можно, но подстраиваться не под что.'**
  String get voiceUnavailable;

  /// No description provided for @voiceOriginal.
  ///
  /// In ru, this message translates to:
  /// **'Голос оригинала'**
  String get voiceOriginal;

  /// No description provided for @voiceOriginalNote.
  ///
  /// In ru, this message translates to:
  /// **'Тембр оригинала накладывается на голос Vosk. На процессоре реплика звучит примерно на секунду позже, на видеокарте — без заметной задержки: устройство выбирается в строке OpenVoice раздела «Устройство».'**
  String get voiceOriginalNote;

  /// No description provided for @voiceOriginalMissing.
  ///
  /// In ru, this message translates to:
  /// **'Нужен конвертер голоса: скачайте его в разделе «Голос оригинала» на экране «Модели».'**
  String get voiceOriginalMissing;

  /// No description provided for @voiceOriginalSpeaking.
  ///
  /// In ru, this message translates to:
  /// **'Тембр оригинала поверх голоса {name}'**
  String voiceOriginalSpeaking(String name);

  /// No description provided for @voiceOverlap.
  ///
  /// In ru, this message translates to:
  /// **'Накладывать реплики разных персонажей'**
  String get voiceOverlap;

  /// No description provided for @voiceOverlapNote.
  ///
  /// In ru, this message translates to:
  /// **'Реплика другого персонажа начинается сразу, не дожидаясь конца текущей; одновременно звучат не больше двух голосов. Без запоминания персонажей они различаются только по полу голоса.'**
  String get voiceOverlapNote;

  /// No description provided for @voiceBank.
  ///
  /// In ru, this message translates to:
  /// **'Запоминать голоса персонажей'**
  String get voiceBank;

  /// No description provided for @voiceBankOnNote.
  ///
  /// In ru, this message translates to:
  /// **'Каждый новый персонаж запоминается по голосу и получает свой голос Vosk, а в режиме «Голос оригинала» — ещё и свой тембр. Следующие его реплики звучат так же, в том числе после перезапуска. У каждой игры свой банк голосов.'**
  String get voiceBankOnNote;

  /// No description provided for @voiceBankOffNote.
  ///
  /// In ru, this message translates to:
  /// **'Персонажи не запоминаются: голос подбирается по полу каждой реплики заново, а тембр берётся из неё же и нигде не сохраняется.'**
  String get voiceBankOffNote;

  /// No description provided for @voiceBankCount.
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, =0{Сохранённых голосов нет} one{Сохранён {count} голос} few{Сохранено {count} голоса} other{Сохранено {count} голосов}}'**
  String voiceBankCount(int count);

  /// No description provided for @voiceBankClear.
  ///
  /// In ru, this message translates to:
  /// **'Очистить'**
  String get voiceBankClear;

  /// No description provided for @voiceBankClearTitle.
  ///
  /// In ru, this message translates to:
  /// **'Очистить банк голосов?'**
  String get voiceBankClearTitle;

  /// No description provided for @voiceBankClearMessage.
  ///
  /// In ru, this message translates to:
  /// **'Сохранённые голоса всех игр будут удалены. Персонажи получат тембр заново по своим следующим репликам.'**
  String get voiceBankClearMessage;

  /// No description provided for @voiceBankClearCancel.
  ///
  /// In ru, this message translates to:
  /// **'Отмена'**
  String get voiceBankClearCancel;

  /// No description provided for @voiceBankClearConfirm.
  ///
  /// In ru, this message translates to:
  /// **'Очистить'**
  String get voiceBankClearConfirm;

  /// No description provided for @sectionVoiceConversion.
  ///
  /// In ru, this message translates to:
  /// **'ГОЛОС ОРИГИНАЛА'**
  String get sectionVoiceConversion;

  /// No description provided for @sectionVoiceConversionNote.
  ///
  /// In ru, this message translates to:
  /// **'Нужен только для режима «Голос оригинала»: переносит на озвучку тембр говорящего. Один конвертер на все языки.'**
  String get sectionVoiceConversionNote;

  /// No description provided for @modelConverterTitle.
  ///
  /// In ru, this message translates to:
  /// **'OpenVoice {version} — конвертер голоса'**
  String modelConverterTitle(String version);

  /// No description provided for @modelConverterNote.
  ///
  /// In ru, this message translates to:
  /// **'Переносит тембр оригинальной реплики на голос Vosk, {size}.'**
  String modelConverterNote(String size);

  /// No description provided for @stageConverter.
  ///
  /// In ru, this message translates to:
  /// **'Загрузка конвертера голоса'**
  String get stageConverter;

  /// No description provided for @voiceSpeaking.
  ///
  /// In ru, this message translates to:
  /// **'Сейчас говорит: {name}'**
  String voiceSpeaking(String name);

  /// No description provided for @voiceGenderMale.
  ///
  /// In ru, this message translates to:
  /// **'мужской'**
  String get voiceGenderMale;

  /// No description provided for @voiceGenderFemale.
  ///
  /// In ru, this message translates to:
  /// **'женский'**
  String get voiceGenderFemale;

  /// No description provided for @performanceNote.
  ///
  /// In ru, this message translates to:
  /// **'Распознавание занимает большую часть задержки и хорошо ускоряется потоками. Доступно ядер: {cores}, рекомендуется {recommended}.'**
  String performanceNote(int cores, int recommended);

  /// No description provided for @cpuThreads.
  ///
  /// In ru, this message translates to:
  /// **'Потоки CPU'**
  String get cpuThreads;

  /// No description provided for @roughRecognition.
  ///
  /// In ru, this message translates to:
  /// **'Распознавать быстрее, но грубее'**
  String get roughRecognition;

  /// No description provided for @roughRecognitionNote.
  ///
  /// In ru, this message translates to:
  /// **'Whisper слушает укороченный отрезок звука. На девяти замеренных клипах распознавание заняло 897 мс вместо 1329, а слова вернулись те же на всех девяти, на двух разошлась только запятая. На быстрой или неразборчивой речи ошибок будет больше. На перевод и озвучку не влияет.'**
  String get roughRecognitionNote;

  /// No description provided for @settingsPython.
  ///
  /// In ru, this message translates to:
  /// **'Python runtime'**
  String get settingsPython;

  /// No description provided for @pythonNote.
  ///
  /// In ru, this message translates to:
  /// **'Для обработки реплик используется выбранный Python. В установщик входит готовая среда.'**
  String get pythonNote;

  /// No description provided for @pythonFieldLabel.
  ///
  /// In ru, this message translates to:
  /// **'Путь или команда Python'**
  String get pythonFieldLabel;

  /// No description provided for @pythonFieldHelper.
  ///
  /// In ru, this message translates to:
  /// **'Укажите путь к интерпретатору или его имя из PATH.'**
  String get pythonFieldHelper;

  /// No description provided for @pythonFieldRequired.
  ///
  /// In ru, this message translates to:
  /// **'Укажите интерпретатор Python'**
  String get pythonFieldRequired;

  /// No description provided for @pythonSearching.
  ///
  /// In ru, this message translates to:
  /// **'Идёт поиск…'**
  String get pythonSearching;

  /// No description provided for @pythonFindAutomatically.
  ///
  /// In ru, this message translates to:
  /// **'Найти автоматически'**
  String get pythonFindAutomatically;

  /// No description provided for @pythonBundled.
  ///
  /// In ru, this message translates to:
  /// **'Встроенный'**
  String get pythonBundled;

  /// No description provided for @save.
  ///
  /// In ru, this message translates to:
  /// **'Сохранить'**
  String get save;

  /// No description provided for @settingsModelDownloads.
  ///
  /// In ru, this message translates to:
  /// **'Загрузка моделей'**
  String get settingsModelDownloads;

  /// No description provided for @proxyNote.
  ///
  /// In ru, this message translates to:
  /// **'Необязательный HTTP или SOCKS5 proxy применяется только при скачивании моделей.'**
  String get proxyNote;

  /// No description provided for @proxyLabel.
  ///
  /// In ru, this message translates to:
  /// **'HTTP / SOCKS5 proxy'**
  String get proxyLabel;

  /// No description provided for @proxyHelper.
  ///
  /// In ru, this message translates to:
  /// **'Формат: http://… или socks5://user:password@host:port. Значение хранится локально.'**
  String get proxyHelper;

  /// No description provided for @settingsModelDirectory.
  ///
  /// In ru, this message translates to:
  /// **'Каталог моделей'**
  String get settingsModelDirectory;

  /// No description provided for @modelDirectoryNote.
  ///
  /// In ru, this message translates to:
  /// **'Загруженные модели хранятся на компьютере. Моделями Ollama управляет сама Ollama.'**
  String get modelDirectoryNote;

  /// No description provided for @openInExplorer.
  ///
  /// In ru, this message translates to:
  /// **'Открыть в Explorer'**
  String get openInExplorer;

  /// No description provided for @settingsInterfaceLanguage.
  ///
  /// In ru, this message translates to:
  /// **'Язык интерфейса'**
  String get settingsInterfaceLanguage;

  /// No description provided for @interfaceLanguageNote.
  ///
  /// In ru, this message translates to:
  /// **'Меняется сразу, без перезапуска.'**
  String get interfaceLanguageNote;

  /// No description provided for @settingsGroupInterface.
  ///
  /// In ru, this message translates to:
  /// **'ИНТЕРФЕЙС'**
  String get settingsGroupInterface;

  /// No description provided for @settingsGroupDubbing.
  ///
  /// In ru, this message translates to:
  /// **'ОЗВУЧКА'**
  String get settingsGroupDubbing;

  /// No description provided for @settingsGroupCompute.
  ///
  /// In ru, this message translates to:
  /// **'ВЫЧИСЛЕНИЯ'**
  String get settingsGroupCompute;

  /// No description provided for @settingsScale.
  ///
  /// In ru, this message translates to:
  /// **'Масштаб'**
  String get settingsScale;

  /// No description provided for @scaleValue.
  ///
  /// In ru, this message translates to:
  /// **'{percent}%'**
  String scaleValue(int percent);

  /// No description provided for @scaleNote.
  ///
  /// In ru, this message translates to:
  /// **'Увеличивает или уменьшает весь интерфейс сразу, не трогая масштаб самой Windows: окно часто стоит рядом с игрой, которая заняла экран.'**
  String get scaleNote;

  /// No description provided for @settingsTheme.
  ///
  /// In ru, this message translates to:
  /// **'Тема'**
  String get settingsTheme;

  /// No description provided for @themeSystem.
  ///
  /// In ru, this message translates to:
  /// **'Системная'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In ru, this message translates to:
  /// **'Светлая'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In ru, this message translates to:
  /// **'Тёмная'**
  String get themeDark;

  /// No description provided for @themeNote.
  ///
  /// In ru, this message translates to:
  /// **'«Системная» следует за настройкой Windows. Тёмная — та же схема наизнанку: чернила становятся фоном, а кремовый, которым написаны тёмные ноды, — текстом.'**
  String get themeNote;

  /// No description provided for @settingsGroupDownloads.
  ///
  /// In ru, this message translates to:
  /// **'ЗАГРУЗКА'**
  String get settingsGroupDownloads;

  /// No description provided for @settingsGroupPaths.
  ///
  /// In ru, this message translates to:
  /// **'ПУТИ'**
  String get settingsGroupPaths;

  /// No description provided for @modelWhisperTitle.
  ///
  /// In ru, this message translates to:
  /// **'Whisper {version}'**
  String modelWhisperTitle(String version);

  /// No description provided for @modelWhisperNote.
  ///
  /// In ru, this message translates to:
  /// **'Распознавание речи и перевод любого языка на английский. Одна модель на все языки озвучки.'**
  String get modelWhisperNote;

  /// No description provided for @whisperAxisSize.
  ///
  /// In ru, this message translates to:
  /// **'Размер'**
  String get whisperAxisSize;

  /// No description provided for @whisperAxisQuality.
  ///
  /// In ru, this message translates to:
  /// **'Качество'**
  String get whisperAxisQuality;

  /// No description provided for @whisperQualityFair.
  ///
  /// In ru, this message translates to:
  /// **'нормально'**
  String get whisperQualityFair;

  /// No description provided for @whisperQualityGood.
  ///
  /// In ru, this message translates to:
  /// **'хорошо'**
  String get whisperQualityGood;

  /// No description provided for @whisperQualityExcellent.
  ///
  /// In ru, this message translates to:
  /// **'отлично'**
  String get whisperQualityExcellent;

  /// No description provided for @whisperLegendMissing.
  ///
  /// In ru, this message translates to:
  /// **'не скачана'**
  String get whisperLegendMissing;

  /// No description provided for @whisperLegendInstalled.
  ///
  /// In ru, this message translates to:
  /// **'скачана'**
  String get whisperLegendInstalled;

  /// No description provided for @whisperLegendSelected.
  ///
  /// In ru, this message translates to:
  /// **'выбрана'**
  String get whisperLegendSelected;

  /// No description provided for @whisperLegendDownloading.
  ///
  /// In ru, this message translates to:
  /// **'скачивается'**
  String get whisperLegendDownloading;

  /// No description provided for @whisperNoTranslation.
  ///
  /// In ru, this message translates to:
  /// **'без перевода'**
  String get whisperNoTranslation;

  /// No description provided for @whisperHintDownload.
  ///
  /// In ru, this message translates to:
  /// **'Нажмите, чтобы скачать ({size})'**
  String whisperHintDownload(String size);

  /// No description provided for @whisperHintSelect.
  ///
  /// In ru, this message translates to:
  /// **'Нажмите, чтобы выбрать'**
  String get whisperHintSelect;

  /// No description provided for @whisperHintSelected.
  ///
  /// In ru, this message translates to:
  /// **'Выбрана для распознавания'**
  String get whisperHintSelected;

  /// No description provided for @whisperHintLocked.
  ///
  /// In ru, this message translates to:
  /// **'Модель можно сменить, когда озвучка остановлена'**
  String get whisperHintLocked;

  /// No description provided for @whisperDownloadProgress.
  ///
  /// In ru, this message translates to:
  /// **'{percent}% · {done} из {total}'**
  String whisperDownloadProgress(int percent, String done, String total);

  /// No description provided for @modelWhisperTranscribeOnly.
  ///
  /// In ru, this message translates to:
  /// **'Не переводит речь: подойдёт, только если оригинал уже на английском.'**
  String get modelWhisperTranscribeOnly;

  /// No description provided for @recognitionNeedsEnglish.
  ///
  /// In ru, this message translates to:
  /// **'Выбранная модель не переводит речь, а язык оригинала указан не английский.'**
  String get recognitionNeedsEnglish;

  /// No description provided for @modelTranslationNote.
  ///
  /// In ru, this message translates to:
  /// **'Локальный переводчик Helsinki-NLP/Marian, {size}.'**
  String modelTranslationNote(String size);

  /// No description provided for @modelTranslationTitle.
  ///
  /// In ru, this message translates to:
  /// **'Английский → {language}'**
  String modelTranslationTitle(String language);

  /// No description provided for @modelVoiceTitle.
  ///
  /// In ru, this message translates to:
  /// **'{language} — {engine} {version}'**
  String modelVoiceTitle(String language, String engine, String version);

  /// No description provided for @modelVoiceNote.
  ///
  /// In ru, this message translates to:
  /// **'{language} речь, 24 kHz.'**
  String modelVoiceNote(String language);

  /// No description provided for @modelVoiceNoteRu.
  ///
  /// In ru, this message translates to:
  /// **'Русская речь под Apache 2.0; голоса female_1, male_0 и male_1.'**
  String get modelVoiceNoteRu;

  /// No description provided for @language_ar.
  ///
  /// In ru, this message translates to:
  /// **'Арабский'**
  String get language_ar;

  /// No description provided for @language_cs.
  ///
  /// In ru, this message translates to:
  /// **'Чешский'**
  String get language_cs;

  /// No description provided for @language_de.
  ///
  /// In ru, this message translates to:
  /// **'Немецкий'**
  String get language_de;

  /// No description provided for @language_en.
  ///
  /// In ru, this message translates to:
  /// **'Английский'**
  String get language_en;

  /// No description provided for @language_es.
  ///
  /// In ru, this message translates to:
  /// **'Испанский'**
  String get language_es;

  /// No description provided for @language_fr.
  ///
  /// In ru, this message translates to:
  /// **'Французский'**
  String get language_fr;

  /// No description provided for @language_it.
  ///
  /// In ru, this message translates to:
  /// **'Итальянский'**
  String get language_it;

  /// No description provided for @language_ja.
  ///
  /// In ru, this message translates to:
  /// **'Японский'**
  String get language_ja;

  /// No description provided for @language_ko.
  ///
  /// In ru, this message translates to:
  /// **'Корейский'**
  String get language_ko;

  /// No description provided for @language_nl.
  ///
  /// In ru, this message translates to:
  /// **'Нидерландский'**
  String get language_nl;

  /// No description provided for @language_pl.
  ///
  /// In ru, this message translates to:
  /// **'Польский'**
  String get language_pl;

  /// No description provided for @language_pt.
  ///
  /// In ru, this message translates to:
  /// **'Португальский'**
  String get language_pt;

  /// No description provided for @language_ru.
  ///
  /// In ru, this message translates to:
  /// **'Русский'**
  String get language_ru;

  /// No description provided for @language_sv.
  ///
  /// In ru, this message translates to:
  /// **'Шведский'**
  String get language_sv;

  /// No description provided for @language_tr.
  ///
  /// In ru, this message translates to:
  /// **'Турецкий'**
  String get language_tr;

  /// No description provided for @language_uk.
  ///
  /// In ru, this message translates to:
  /// **'Украинский'**
  String get language_uk;

  /// No description provided for @language_zh.
  ///
  /// In ru, this message translates to:
  /// **'Китайский'**
  String get language_zh;

  /// No description provided for @voiceName_en.
  ///
  /// In ru, this message translates to:
  /// **'Английский голос'**
  String get voiceName_en;

  /// No description provided for @voiceName_ru.
  ///
  /// In ru, this message translates to:
  /// **'Русский голос'**
  String get voiceName_ru;

  /// No description provided for @voiceName_de.
  ///
  /// In ru, this message translates to:
  /// **'Немецкий голос'**
  String get voiceName_de;

  /// No description provided for @voiceName_es.
  ///
  /// In ru, this message translates to:
  /// **'Испанский голос'**
  String get voiceName_es;

  /// No description provided for @voiceName_fr.
  ///
  /// In ru, this message translates to:
  /// **'Французский голос'**
  String get voiceName_fr;

  /// No description provided for @voiceName_uk.
  ///
  /// In ru, this message translates to:
  /// **'Украинский голос'**
  String get voiceName_uk;

  /// No description provided for @voiceSpeech_en.
  ///
  /// In ru, this message translates to:
  /// **'Английская'**
  String get voiceSpeech_en;

  /// No description provided for @voiceSpeech_de.
  ///
  /// In ru, this message translates to:
  /// **'Немецкая'**
  String get voiceSpeech_de;

  /// No description provided for @voiceSpeech_es.
  ///
  /// In ru, this message translates to:
  /// **'Испанская'**
  String get voiceSpeech_es;

  /// No description provided for @voiceSpeech_fr.
  ///
  /// In ru, this message translates to:
  /// **'Французская'**
  String get voiceSpeech_fr;

  /// No description provided for @voiceSpeech_uk.
  ///
  /// In ru, this message translates to:
  /// **'Украинская'**
  String get voiceSpeech_uk;

  /// No description provided for @failureWhisperMissing.
  ///
  /// In ru, this message translates to:
  /// **'Не найден whisper-cli.exe: {detail}. Установите LoreDub через setup или подготовьте runtime командой scripts/prepare_windows_runtime.ps1.'**
  String failureWhisperMissing(String detail);

  /// No description provided for @failureWhisperModelMissing.
  ///
  /// In ru, this message translates to:
  /// **'Не найдена модель Whisper: {detail}. Установите её на вкладке «Модели».'**
  String failureWhisperModelMissing(String detail);

  /// No description provided for @failureWhisperFailed.
  ///
  /// In ru, this message translates to:
  /// **'whisper.cpp: {detail}'**
  String failureWhisperFailed(String detail);

  /// No description provided for @failurePythonMissing.
  ///
  /// In ru, this message translates to:
  /// **'Не найден Python: {detail}. Установите LoreDub через setup или подготовьте runtime командой scripts/prepare_windows_runtime.ps1.'**
  String failurePythonMissing(String detail);

  /// No description provided for @failurePythonStoreAlias.
  ///
  /// In ru, this message translates to:
  /// **'В PATH найден только ярлык Microsoft Store вместо Python. Он не запускает интерпретатор. Выберите встроенный runtime или укажите полный путь к python.exe с установленными torch, transformers и ctranslate2.'**
  String get failurePythonStoreAlias;

  /// No description provided for @failurePythonSearchEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Python не найден в PATH и в стандартных каталогах установки. Укажите путь к python.exe вручную или используйте встроенный runtime.'**
  String get failurePythonSearchEmpty;

  /// No description provided for @failurePythonSearchNoDependencies.
  ///
  /// In ru, this message translates to:
  /// **'Не найден Python с torch, transformers и ctranslate2. Проверено: {detail}.'**
  String failurePythonSearchNoDependencies(String detail);

  /// No description provided for @failurePythonSearchFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось найти Python: {detail}'**
  String failurePythonSearchFailed(String detail);

  /// No description provided for @pythonCandidateWithoutDependencies.
  ///
  /// In ru, this message translates to:
  /// **'{path} (Python {version}, нет torch/transformers/ctranslate2)'**
  String pythonCandidateWithoutDependencies(String path, String version);

  /// No description provided for @pythonCandidateUnusable.
  ///
  /// In ru, this message translates to:
  /// **'{path} (не запускается)'**
  String pythonCandidateUnusable(String path);

  /// No description provided for @failureWorkerExited.
  ///
  /// In ru, this message translates to:
  /// **'Обработчик реплик завершился с кодом {code}: {detail}'**
  String failureWorkerExited(int code, String detail);

  /// No description provided for @failureWorkerExitedSilently.
  ///
  /// In ru, this message translates to:
  /// **'Обработчик реплик завершился с кодом {code} без вывода. Проверьте установку torch, transformers и ctranslate2 в выбранном Python.'**
  String failureWorkerExitedSilently(int code);

  /// No description provided for @failureWorkerTimeout.
  ///
  /// In ru, this message translates to:
  /// **'Обработчик реплик не ответил за 2 минуты. Последний вывод: {detail}'**
  String failureWorkerTimeout(String detail);

  /// No description provided for @failureWorkerTimeoutSilent.
  ///
  /// In ru, this message translates to:
  /// **'Обработчик реплик не ответил за 2 минуты. Вывода процесса нет.'**
  String get failureWorkerTimeoutSilent;

  /// No description provided for @failureWorkerStartTimeout.
  ///
  /// In ru, this message translates to:
  /// **'Обработчик реплик не запустился за 5 минут. Последний вывод: {detail}'**
  String failureWorkerStartTimeout(String detail);

  /// No description provided for @failureWorkerStartTimeoutSilent.
  ///
  /// In ru, this message translates to:
  /// **'Обработчик реплик не запустился за 5 минут. Вывода процесса нет.'**
  String get failureWorkerStartTimeoutSilent;

  /// No description provided for @failureWorkerNotRunning.
  ///
  /// In ru, this message translates to:
  /// **'Обработчик реплик не запущен'**
  String get failureWorkerNotRunning;

  /// No description provided for @failureAudioNotDecoded.
  ///
  /// In ru, this message translates to:
  /// **'Windows не смог прочитать ни один из этих файлов как звук'**
  String get failureAudioNotDecoded;

  /// No description provided for @failureWorkerFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось обработать реплику. {detail}'**
  String failureWorkerFailed(String detail);

  /// No description provided for @failurePipelineStopped.
  ///
  /// In ru, this message translates to:
  /// **'Перевод остановлен'**
  String get failurePipelineStopped;

  /// No description provided for @failureWindowsOnly.
  ///
  /// In ru, this message translates to:
  /// **'Локальный pipeline доступен только в Windows'**
  String get failureWindowsOnly;

  /// No description provided for @failureExplorerUnsupported.
  ///
  /// In ru, this message translates to:
  /// **'Открытие каталога поддерживается только в Windows'**
  String get failureExplorerUnsupported;

  /// No description provided for @failureDownloadRejected.
  ///
  /// In ru, this message translates to:
  /// **'Сервер вернул {detail}'**
  String failureDownloadRejected(String detail);

  /// No description provided for @failureDownloadStalled.
  ///
  /// In ru, this message translates to:
  /// **'Загрузка {detail} встала: данные перестали приходить и после нескольких переподключений. Нажмите «Скачать» ещё раз — уже скачанное сохранится.'**
  String failureDownloadStalled(String detail);

  /// No description provided for @failureVerificationFailed.
  ///
  /// In ru, this message translates to:
  /// **'Проверка {detail} не пройдена'**
  String failureVerificationFailed(String detail);

  /// No description provided for @failureSocksLookupFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось определить адрес SOCKS5 proxy'**
  String get failureSocksLookupFailed;

  /// No description provided for @failureProxyFormat.
  ///
  /// In ru, this message translates to:
  /// **'Укажите proxy в формате http://host:port или socks5://host:port'**
  String get failureProxyFormat;

  /// No description provided for @failureProxyPort.
  ///
  /// In ru, this message translates to:
  /// **'Порт proxy должен быть от 1 до 65535'**
  String get failureProxyPort;

  /// No description provided for @failureModelRemoveFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось удалить модель: {detail}'**
  String failureModelRemoveFailed(String detail);

  /// No description provided for @modelRemove.
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get modelRemove;

  /// No description provided for @modelRemoveInUse.
  ///
  /// In ru, this message translates to:
  /// **'Выбранную модель нельзя удалить, пока идёт озвучка'**
  String get modelRemoveInUse;

  /// No description provided for @modelRemoveTitle.
  ///
  /// In ru, this message translates to:
  /// **'Удалить модель?'**
  String get modelRemoveTitle;

  /// No description provided for @modelRemoveMessage.
  ///
  /// In ru, this message translates to:
  /// **'{name} ({size}) будет удалена с диска. Скачать её заново можно в любой момент.'**
  String modelRemoveMessage(String name, String size);

  /// No description provided for @modelRemoveConfirm.
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get modelRemoveConfirm;

  /// No description provided for @modelRemoveCancel.
  ///
  /// In ru, this message translates to:
  /// **'Оставить'**
  String get modelRemoveCancel;

  /// No description provided for @failureVoiceBankClearFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось очистить банк голосов: {detail}'**
  String failureVoiceBankClearFailed(String detail);

  /// No description provided for @failureInitializationFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось инициализировать приложение: {detail}'**
  String failureInitializationFailed(String detail);

  /// No description provided for @failureNativeCallFailed.
  ///
  /// In ru, this message translates to:
  /// **'Библиотека LoreDub ответила ошибкой: {detail}'**
  String failureNativeCallFailed(String detail);

  /// No description provided for @failureCaptureFailed.
  ///
  /// In ru, this message translates to:
  /// **'Захват прервался: {detail}'**
  String failureCaptureFailed(String detail);

  /// No description provided for @settingsComputeDevice.
  ///
  /// In ru, this message translates to:
  /// **'Вычислительное устройство'**
  String get settingsComputeDevice;

  /// No description provided for @computeDeviceNote.
  ///
  /// In ru, this message translates to:
  /// **'«Автоматически» само определяет видеокарту. Каждую модель можно перевести на другое устройство отдельно.'**
  String get computeDeviceNote;

  /// No description provided for @computeDeviceAuto.
  ///
  /// In ru, this message translates to:
  /// **'Автоматически'**
  String get computeDeviceAuto;

  /// No description provided for @computeDeviceGpu.
  ///
  /// In ru, this message translates to:
  /// **'GPU'**
  String get computeDeviceGpu;

  /// No description provided for @computeDeviceCpu.
  ///
  /// In ru, this message translates to:
  /// **'CPU'**
  String get computeDeviceCpu;

  /// No description provided for @computeStageRecognition.
  ///
  /// In ru, this message translates to:
  /// **'Whisper'**
  String get computeStageRecognition;

  /// No description provided for @computeStageTranslation.
  ///
  /// In ru, this message translates to:
  /// **'Перевод'**
  String get computeStageTranslation;

  /// No description provided for @computeStageSpeech.
  ///
  /// In ru, this message translates to:
  /// **'Озвучка'**
  String get computeStageSpeech;

  /// No description provided for @computeStageVoiceConversion.
  ///
  /// In ru, this message translates to:
  /// **'OpenVoice'**
  String get computeStageVoiceConversion;

  /// No description provided for @computeBackendCuda.
  ///
  /// In ru, this message translates to:
  /// **'CUDA'**
  String get computeBackendCuda;

  /// No description provided for @computeBackendVulkan.
  ///
  /// In ru, this message translates to:
  /// **'Vulkan'**
  String get computeBackendVulkan;

  /// No description provided for @computeBackendCpu.
  ///
  /// In ru, this message translates to:
  /// **'CPU'**
  String get computeBackendCpu;

  /// No description provided for @computeAdapterDetected.
  ///
  /// In ru, this message translates to:
  /// **'Видеокарта: {name}'**
  String computeAdapterDetected(String name);

  /// No description provided for @computeNoAdapter.
  ///
  /// In ru, this message translates to:
  /// **'Подходящая видеокарта не найдена — всё считается на процессоре'**
  String get computeNoAdapter;

  /// No description provided for @computeBackendUnsupported.
  ///
  /// In ru, this message translates to:
  /// **'Не поддерживается этой моделью'**
  String get computeBackendUnsupported;

  /// No description provided for @computeBackendNoHardware.
  ///
  /// In ru, this message translates to:
  /// **'Нет подходящей видеокарты или драйвера'**
  String get computeBackendNoHardware;

  /// No description provided for @computeBackendNotShipped.
  ///
  /// In ru, this message translates to:
  /// **'Этой сборки нет в вашей копии: сборка Whisper с Vulkan входит в установщик, только если её удалось собрать'**
  String get computeBackendNotShipped;

  /// No description provided for @computeRuntimeMissing.
  ///
  /// In ru, this message translates to:
  /// **'Нужен пакет {size}'**
  String computeRuntimeMissing(String size);

  /// No description provided for @computeRuntimeDownload.
  ///
  /// In ru, this message translates to:
  /// **'Скачать'**
  String get computeRuntimeDownload;

  /// No description provided for @computeRuntimeRemove.
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get computeRuntimeRemove;

  /// No description provided for @computeRuntimeRemoveTitle.
  ///
  /// In ru, this message translates to:
  /// **'Точно удалить?'**
  String get computeRuntimeRemoveTitle;

  /// No description provided for @computeRuntimeRemoveMessage.
  ///
  /// In ru, this message translates to:
  /// **'Пакет {size} будет удалён с диска, и стадия вернётся на процессор. Скачать его заново можно в любой момент.'**
  String computeRuntimeRemoveMessage(String size);

  /// No description provided for @computeRuntimeRemoveConfirm.
  ///
  /// In ru, this message translates to:
  /// **'Удалить полностью'**
  String get computeRuntimeRemoveConfirm;

  /// No description provided for @computeRuntimeRemoveCancel.
  ///
  /// In ru, this message translates to:
  /// **'Оставить'**
  String get computeRuntimeRemoveCancel;

  /// No description provided for @computeRuntimeInstalling.
  ///
  /// In ru, this message translates to:
  /// **'Установка…'**
  String get computeRuntimeInstalling;

  /// No description provided for @computeRuntimesTitle.
  ///
  /// In ru, this message translates to:
  /// **'ПАКЕТЫ ДЛЯ ВИДЕОКАРТЫ'**
  String get computeRuntimesTitle;

  /// No description provided for @runtimeWhisperCuda.
  ///
  /// In ru, this message translates to:
  /// **'CUDA · Whisper'**
  String get runtimeWhisperCuda;

  /// No description provided for @runtimeTorchCuda.
  ///
  /// In ru, this message translates to:
  /// **'CUDA · перевод'**
  String get runtimeTorchCuda;

  /// No description provided for @runtimeServesWhisper.
  ///
  /// In ru, this message translates to:
  /// **'распознавание'**
  String get runtimeServesWhisper;

  /// No description provided for @runtimeServesTorch.
  ///
  /// In ru, this message translates to:
  /// **'GigaAM, перевод, озвучка, WeSpeaker и OpenVoice'**
  String get runtimeServesTorch;

  /// No description provided for @runtimeHintInUse.
  ///
  /// In ru, this message translates to:
  /// **'Сейчас используется'**
  String get runtimeHintInUse;

  /// No description provided for @runtimeHintIdle.
  ///
  /// In ru, this message translates to:
  /// **'Скачан, но сейчас ни одна стадия его не использует'**
  String get runtimeHintIdle;

  /// No description provided for @runtimeRemoveLocked.
  ///
  /// In ru, this message translates to:
  /// **'Пакет можно удалить, когда озвучка остановлена'**
  String get runtimeRemoveLocked;

  /// No description provided for @computeRuntimeDownloading.
  ///
  /// In ru, this message translates to:
  /// **'Пакет {size} скачивается — пауза и отмена на его плитке ниже'**
  String computeRuntimeDownloading(String size);

  /// No description provided for @computeCellHintDownload.
  ///
  /// In ru, this message translates to:
  /// **'Нажмите, чтобы скачать'**
  String get computeCellHintDownload;

  /// No description provided for @computeCellSelect.
  ///
  /// In ru, this message translates to:
  /// **'Нажмите, чтобы считать эту стадию здесь'**
  String get computeCellSelect;

  /// No description provided for @computeCellSelected.
  ///
  /// In ru, this message translates to:
  /// **'Стадия считается здесь'**
  String get computeCellSelected;

  /// No description provided for @computeCellLocked.
  ///
  /// In ru, this message translates to:
  /// **'Устройство можно сменить, когда озвучка остановлена'**
  String get computeCellLocked;

  /// No description provided for @computeSpeechNote.
  ///
  /// In ru, this message translates to:
  /// **'Готовность CUDA зависит от драйвера и пакетов ускорения. На схеме во время работы показано устройство каждого этапа. Vulkan поддерживается только в Whisper.'**
  String get computeSpeechNote;

  /// No description provided for @failureRuntimeIncomplete.
  ///
  /// In ru, this message translates to:
  /// **'В скачанном пакете нет {detail}'**
  String failureRuntimeIncomplete(String detail);

  /// No description provided for @failureRuntimeInstallFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось установить GPU-рантайм: {detail}'**
  String failureRuntimeInstallFailed(String detail);

  /// No description provided for @updateCurrent.
  ///
  /// In ru, this message translates to:
  /// **'Версия {version}'**
  String updateCurrent(String version);

  /// No description provided for @updateChecking.
  ///
  /// In ru, this message translates to:
  /// **'Проверяю обновления…'**
  String get updateChecking;

  /// No description provided for @updateUpToDate.
  ///
  /// In ru, this message translates to:
  /// **'Установлена последняя версия'**
  String get updateUpToDate;

  /// No description provided for @updateCheckAgain.
  ///
  /// In ru, this message translates to:
  /// **'Проверить обновления'**
  String get updateCheckAgain;

  /// No description provided for @updateOpenRelease.
  ///
  /// In ru, this message translates to:
  /// **'Открыть страницу версии {version}'**
  String updateOpenRelease(String version);

  /// No description provided for @updateFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось проверить обновления'**
  String get updateFailed;

  /// No description provided for @updateAvailableTitle.
  ///
  /// In ru, this message translates to:
  /// **'Вышла новая версия LoreDub'**
  String get updateAvailableTitle;

  /// No description provided for @updateFromTo.
  ///
  /// In ru, this message translates to:
  /// **'Текущая версия v{current} → v{latest}'**
  String updateFromTo(String current, String latest);

  /// No description provided for @updateInstallHint.
  ///
  /// In ru, this message translates to:
  /// **'Нажмите, чтобы скачать и установить обновление'**
  String get updateInstallHint;

  /// No description provided for @updateDownloading.
  ///
  /// In ru, this message translates to:
  /// **'Скачиваю обновление…'**
  String get updateDownloading;

  /// No description provided for @updateInstalled.
  ///
  /// In ru, this message translates to:
  /// **'Обновлено'**
  String get updateInstalled;

  /// No description provided for @updateRestart.
  ///
  /// In ru, this message translates to:
  /// **'Перезапустить'**
  String get updateRestart;

  /// No description provided for @updateRestartHint.
  ///
  /// In ru, this message translates to:
  /// **'LoreDub закроется, за несколько секунд установит новую версию и откроется снова'**
  String get updateRestartHint;

  /// No description provided for @failureUpdateInstallFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось установить обновление: {detail}'**
  String failureUpdateInstallFailed(String detail);

  /// No description provided for @updateAvailableBody.
  ///
  /// In ru, this message translates to:
  /// **'Доступна версия {version}. Нажмите на строку с версиями внизу слева, чтобы обновиться.'**
  String updateAvailableBody(String version);

  /// No description provided for @failureUpdateCheckFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось проверить обновления: {detail}'**
  String failureUpdateCheckFailed(String detail);

  /// No description provided for @failureUnknown.
  ///
  /// In ru, this message translates to:
  /// **'Неизвестная ошибка'**
  String get failureUnknown;

  /// No description provided for @stagePython.
  ///
  /// In ru, this message translates to:
  /// **'Запуск Python'**
  String get stagePython;

  /// No description provided for @stageTorch.
  ///
  /// In ru, this message translates to:
  /// **'Загрузка PyTorch'**
  String get stageTorch;

  /// No description provided for @stageTransformers.
  ///
  /// In ru, this message translates to:
  /// **'Загрузка Transformers'**
  String get stageTransformers;

  /// No description provided for @stageTranslator.
  ///
  /// In ru, this message translates to:
  /// **'Загрузка переводчика'**
  String get stageTranslator;

  /// No description provided for @stageSpeech.
  ///
  /// In ru, this message translates to:
  /// **'Загрузка синтеза речи'**
  String get stageSpeech;

  /// No description provided for @stageCapture.
  ///
  /// In ru, this message translates to:
  /// **'Запуск захвата'**
  String get stageCapture;

  /// No description provided for @titlePipeline.
  ///
  /// In ru, this message translates to:
  /// **'Схема конвейера'**
  String get titlePipeline;

  /// No description provided for @pipelineGraphHint.
  ///
  /// In ru, this message translates to:
  /// **'Тяните от кружка к кружку, чтобы проложить путь. Колесо мыши — масштаб, пустое место — перетащить холст. <kbd>Shift</kbd> с нажатием выбирает несколько нод, <kbd>Ctrl</kbd> с протяжкой — область; выбранные ноды двигаются вместе.'**
  String get pipelineGraphHint;

  /// No description provided for @failurePipelinesSaveFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить схемы: {detail}'**
  String failurePipelinesSaveFailed(String detail);

  /// No description provided for @failurePipelinesExportFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось выгрузить схему: {detail}'**
  String failurePipelinesExportFailed(String detail);

  /// No description provided for @failurePipelinesImportFailed.
  ///
  /// In ru, this message translates to:
  /// **'В файле «{detail}» нет схемы LoreDub.'**
  String failurePipelinesImportFailed(String detail);

  /// No description provided for @pipelineSchemes.
  ///
  /// In ru, this message translates to:
  /// **'Сохранённые схемы'**
  String get pipelineSchemes;

  /// No description provided for @pipelineSaveScheme.
  ///
  /// In ru, this message translates to:
  /// **'Сохранить схему'**
  String get pipelineSaveScheme;

  /// No description provided for @pipelineSchemeName.
  ///
  /// In ru, this message translates to:
  /// **'Название схемы'**
  String get pipelineSchemeName;

  /// No description provided for @pipelineSchemeNew.
  ///
  /// In ru, this message translates to:
  /// **'Новая схема'**
  String get pipelineSchemeNew;

  /// No description provided for @pipelineSchemesEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Сохранённых схем пока нет. «Сохранить схему» запомнит нынешнюю — маршрут, расположение нод и расстановку персонажей, — чтобы к ней можно было вернуться.'**
  String get pipelineSchemesEmpty;

  /// No description provided for @pipelineSchemeApply.
  ///
  /// In ru, this message translates to:
  /// **'Загрузить схему'**
  String get pipelineSchemeApply;

  /// No description provided for @pipelineSchemeExport.
  ///
  /// In ru, this message translates to:
  /// **'Выгрузить схему в файл'**
  String get pipelineSchemeExport;

  /// No description provided for @pipelineSchemeImport.
  ///
  /// In ru, this message translates to:
  /// **'Загрузить схему из файла'**
  String get pipelineSchemeImport;

  /// No description provided for @pipelineSchemeDelete.
  ///
  /// In ru, this message translates to:
  /// **'Удалить схему'**
  String get pipelineSchemeDelete;

  /// No description provided for @pipelineSchemeReplace.
  ///
  /// In ru, this message translates to:
  /// **'Перезаписать'**
  String get pipelineSchemeReplace;

  /// No description provided for @pipelineSchemeRename.
  ///
  /// In ru, this message translates to:
  /// **'Переименовать'**
  String get pipelineSchemeRename;

  /// No description provided for @pipelineSchemeCancel.
  ///
  /// In ru, this message translates to:
  /// **'Отмена'**
  String get pipelineSchemeCancel;

  /// No description provided for @pipelineSchemeAudio.
  ///
  /// In ru, this message translates to:
  /// **'Маршрут собран'**
  String get pipelineSchemeAudio;

  /// No description provided for @pipelineSchemeUnrouted.
  ///
  /// In ru, this message translates to:
  /// **'Без входа'**
  String get pipelineSchemeUnrouted;

  /// No description provided for @pipelineSchemeCast.
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{{count} персонаж} few{{count} персонажа} other{{count} персонажей}}'**
  String pipelineSchemeCast(int count);

  /// No description provided for @pipelineResetLayout.
  ///
  /// In ru, this message translates to:
  /// **'Разложить заново'**
  String get pipelineResetLayout;

  /// No description provided for @pipelineUndo.
  ///
  /// In ru, this message translates to:
  /// **'Отменить'**
  String get pipelineUndo;

  /// No description provided for @pipelineRedo.
  ///
  /// In ru, this message translates to:
  /// **'Вернуть'**
  String get pipelineRedo;

  /// No description provided for @pipelineAddCharacter.
  ///
  /// In ru, this message translates to:
  /// **'Добавить персонажа на схему'**
  String get pipelineAddCharacter;

  /// No description provided for @pipelineNoCharacters.
  ///
  /// In ru, this message translates to:
  /// **'Персонажей пока нет — запишите их на экране «Персонажи»'**
  String get pipelineNoCharacters;

  /// No description provided for @pipelineSelected.
  ///
  /// In ru, this message translates to:
  /// **'Выбрано'**
  String get pipelineSelected;

  /// No description provided for @pipelineCloseInspector.
  ///
  /// In ru, this message translates to:
  /// **'Закрыть панель'**
  String get pipelineCloseInspector;

  /// No description provided for @pipelineRemoveNode.
  ///
  /// In ru, this message translates to:
  /// **'Убрать со схемы'**
  String get pipelineRemoveNode;

  /// No description provided for @pipelineCutLink.
  ///
  /// In ru, this message translates to:
  /// **'Вернуть свой голос'**
  String get pipelineCutLink;

  /// No description provided for @pipelineCutRoute.
  ///
  /// In ru, this message translates to:
  /// **'Отсоединить оригинальный поток'**
  String get pipelineCutRoute;

  /// No description provided for @pipelineCutCast.
  ///
  /// In ru, this message translates to:
  /// **'Убрать персонажей из сведения'**
  String get pipelineCutCast;

  /// No description provided for @pipelineCutHeard.
  ///
  /// In ru, this message translates to:
  /// **'Не слышать этого персонажа в игре'**
  String get pipelineCutHeard;

  /// No description provided for @pipelineCutTranslation.
  ///
  /// In ru, this message translates to:
  /// **'Убрать перевод из линии: озвучка пойдёт на английском'**
  String get pipelineCutTranslation;

  /// No description provided for @pipelineCutTranslationBack.
  ///
  /// In ru, this message translates to:
  /// **'Вернуть перевод в линию'**
  String get pipelineCutTranslationBack;

  /// No description provided for @pipelineNodeSource.
  ///
  /// In ru, this message translates to:
  /// **'Оригинальный поток'**
  String get pipelineNodeSource;

  /// No description provided for @pipelineNodeRecognition.
  ///
  /// In ru, this message translates to:
  /// **'Whisper'**
  String get pipelineNodeRecognition;

  /// No description provided for @pipelineNodeTranslation.
  ///
  /// In ru, this message translates to:
  /// **'Перевод'**
  String get pipelineNodeTranslation;

  /// No description provided for @pipelineNoTranslation.
  ///
  /// In ru, this message translates to:
  /// **'Переводить нечего'**
  String get pipelineNoTranslation;

  /// No description provided for @pipelineNodeVoice.
  ///
  /// In ru, this message translates to:
  /// **'Реплики'**
  String get pipelineNodeVoice;

  /// No description provided for @pipelineNodeOutput.
  ///
  /// In ru, this message translates to:
  /// **'Поток'**
  String get pipelineNodeOutput;

  /// No description provided for @pipelineNodeOpen.
  ///
  /// In ru, this message translates to:
  /// **'Открыть настройки узла'**
  String get pipelineNodeOpen;

  /// No description provided for @pipelineSocketLinked.
  ///
  /// In ru, this message translates to:
  /// **'подключено'**
  String get pipelineSocketLinked;

  /// No description provided for @pipelineSocketFree.
  ///
  /// In ru, this message translates to:
  /// **'свободно'**
  String get pipelineSocketFree;

  /// No description provided for @pipelineLinkFrom.
  ///
  /// In ru, this message translates to:
  /// **'Потянуть связь отсюда'**
  String get pipelineLinkFrom;

  /// No description provided for @pipelineLinkTo.
  ///
  /// In ru, this message translates to:
  /// **'Присоединить связь сюда'**
  String get pipelineLinkTo;

  /// No description provided for @pipelineLinkDrop.
  ///
  /// In ru, this message translates to:
  /// **'Отпустить связь'**
  String get pipelineLinkDrop;

  /// No description provided for @pipelineSocketLabel.
  ///
  /// In ru, this message translates to:
  /// **'{node}: {socket}'**
  String pipelineSocketLabel(String node, String socket);

  /// No description provided for @pipelineSocketGameAudio.
  ///
  /// In ru, this message translates to:
  /// **'Звук'**
  String get pipelineSocketGameAudio;

  /// No description provided for @pipelineSocketSpeech.
  ///
  /// In ru, this message translates to:
  /// **'Речь'**
  String get pipelineSocketSpeech;

  /// No description provided for @pipelineSocketText.
  ///
  /// In ru, this message translates to:
  /// **'Текст'**
  String get pipelineSocketText;

  /// No description provided for @pipelineSocketAudio.
  ///
  /// In ru, this message translates to:
  /// **'Аудио'**
  String get pipelineSocketAudio;

  /// No description provided for @pipelineSocketCast.
  ///
  /// In ru, this message translates to:
  /// **'Персонажи'**
  String get pipelineSocketCast;

  /// No description provided for @pipelineSocketCharacter.
  ///
  /// In ru, this message translates to:
  /// **'Персонаж'**
  String get pipelineSocketCharacter;

  /// No description provided for @pipelineSocketVoice.
  ///
  /// In ru, this message translates to:
  /// **'Голос'**
  String get pipelineSocketVoice;

  /// No description provided for @pipelineUnrouted.
  ///
  /// In ru, this message translates to:
  /// **'не подключено'**
  String get pipelineUnrouted;

  /// No description provided for @pipelineNoProcess.
  ///
  /// In ru, this message translates to:
  /// **'Игра не выбрана'**
  String get pipelineNoProcess;

  /// No description provided for @pipelineNoModel.
  ///
  /// In ru, this message translates to:
  /// **'Модель не выбрана'**
  String get pipelineNoModel;

  /// No description provided for @pipelineOutputDefault.
  ///
  /// In ru, this message translates to:
  /// **'Устройство по умолчанию'**
  String get pipelineOutputDefault;

  /// No description provided for @pipelineMixOverlapping.
  ///
  /// In ru, this message translates to:
  /// **'внахлёст'**
  String get pipelineMixOverlapping;

  /// No description provided for @pipelineMixInTurn.
  ///
  /// In ru, this message translates to:
  /// **'по очереди'**
  String get pipelineMixInTurn;

  /// No description provided for @pipelineReadBy.
  ///
  /// In ru, this message translates to:
  /// **'Голосом «{name}»'**
  String pipelineReadBy(String name);

  /// No description provided for @pipelineChained.
  ///
  /// In ru, this message translates to:
  /// **'Этот голос сам отдан другому: замена идёт на один шаг и дальше не передаётся.'**
  String get pipelineChained;

  /// No description provided for @pipelineCharacterNeedsOriginal.
  ///
  /// In ru, this message translates to:
  /// **'нужен голос оригинала'**
  String get pipelineCharacterNeedsOriginal;

  /// No description provided for @pipelineLockedNote.
  ///
  /// In ru, this message translates to:
  /// **'Сессия запущена: маршрут и модели закреплены до остановки.'**
  String get pipelineLockedNote;

  /// No description provided for @pipelineModelLabel.
  ///
  /// In ru, this message translates to:
  /// **'Модель распознавания'**
  String get pipelineModelLabel;

  /// No description provided for @pipelineRefusalSignal.
  ///
  /// In ru, this message translates to:
  /// **'Сюда идёт другой сигнал.'**
  String get pipelineRefusalSignal;

  /// No description provided for @pipelineRefusalDirection.
  ///
  /// In ru, this message translates to:
  /// **'Связь идёт от выхода ко входу.'**
  String get pipelineRefusalDirection;

  /// No description provided for @pipelineRefusalSameNode.
  ///
  /// In ru, this message translates to:
  /// **'Нода не соединяется сама с собой.'**
  String get pipelineRefusalSameNode;

  /// No description provided for @pipelineRefusalUnsupported.
  ///
  /// In ru, this message translates to:
  /// **'Такого маршрута у движка нет.'**
  String get pipelineRefusalUnsupported;

  /// No description provided for @pipelineRefusalLoop.
  ///
  /// In ru, this message translates to:
  /// **'Тогда персонажи озвучивали бы друг друга.'**
  String get pipelineRefusalLoop;

  /// No description provided for @pipelineRefusalLocked.
  ///
  /// In ru, this message translates to:
  /// **'Пока идёт сессия, маршрут менять нельзя.'**
  String get pipelineRefusalLocked;

  /// No description provided for @pipelineRefusalTranslatorMissing.
  ///
  /// In ru, this message translates to:
  /// **'Сначала скачайте язык с переводчиком.'**
  String get pipelineRefusalTranslatorMissing;

  /// No description provided for @failurePipelineLayoutSaveFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить схему: {detail}'**
  String failurePipelineLayoutSaveFailed(String detail);

  /// No description provided for @pipelineNodeMix.
  ///
  /// In ru, this message translates to:
  /// **'Сведение'**
  String get pipelineNodeMix;

  /// No description provided for @pipelineMixVoices.
  ///
  /// In ru, this message translates to:
  /// **'До {count} голосов сразу'**
  String pipelineMixVoices(int count);

  /// No description provided for @pipelineMixOneVoice.
  ///
  /// In ru, this message translates to:
  /// **'Один голос за раз'**
  String get pipelineMixOneVoice;

  /// No description provided for @pipelineMixNote.
  ///
  /// In ru, this message translates to:
  /// **'Через сведение проходит всё, что озвучено, — и общий голос, и реплики персонажей. Одновременно звучит не больше {count} голосов, а один персонаж никогда не перебивает сам себя.'**
  String pipelineMixNote(int count);

  /// No description provided for @pipelineOutputOriginal.
  ///
  /// In ru, this message translates to:
  /// **'оригинал {percent}%'**
  String pipelineOutputOriginal(int percent);

  /// No description provided for @pipelineOutputNote.
  ///
  /// In ru, this message translates to:
  /// **'Озвучка уходит на устройство вывода Windows по умолчанию.'**
  String get pipelineOutputNote;

  /// No description provided for @pipelineNodeGlossary.
  ///
  /// In ru, this message translates to:
  /// **'Словарь'**
  String get pipelineNodeGlossary;

  /// No description provided for @pipelineGlossaryNamed.
  ///
  /// In ru, this message translates to:
  /// **'Словарь «{name}»'**
  String pipelineGlossaryNamed(String name);

  /// No description provided for @pipelineAddGlossary.
  ///
  /// In ru, this message translates to:
  /// **'Добавить словарь на схему'**
  String get pipelineAddGlossary;

  /// No description provided for @pipelineNoGlossaryPacks.
  ///
  /// In ru, this message translates to:
  /// **'Пакетов словаря пока нет — соберите их на экране «Словарь»'**
  String get pipelineNoGlossaryPacks;

  /// No description provided for @pipelineGlossaryNoPack.
  ///
  /// In ru, this message translates to:
  /// **'Пакет не выбран'**
  String get pipelineGlossaryNoPack;

  /// No description provided for @pipelineGlossaryNotePhrases.
  ///
  /// In ru, this message translates to:
  /// **'фразы · {count}'**
  String pipelineGlossaryNotePhrases(int count);

  /// No description provided for @pipelineGlossaryNoteWords.
  ///
  /// In ru, this message translates to:
  /// **'слова · {count}'**
  String pipelineGlossaryNoteWords(int count);

  /// No description provided for @pipelineGlossaryNoteNamesWords.
  ///
  /// In ru, this message translates to:
  /// **'имена и слова · {count}'**
  String pipelineGlossaryNoteNamesWords(int count);

  /// No description provided for @pipelineGlossaryNoteNothing.
  ///
  /// In ru, this message translates to:
  /// **'ничего не сверяет'**
  String get pipelineGlossaryNoteNothing;

  /// No description provided for @pipelineGlossaryPackLabel.
  ///
  /// In ru, this message translates to:
  /// **'Пакет'**
  String get pipelineGlossaryPackLabel;

  /// No description provided for @pipelineGlossaryPhrasesNote.
  ///
  /// In ru, this message translates to:
  /// **'Стоит до «Перевода»: реплика целиком сверяется с распознанным английским, и фразы пакета звучат вашим переводом вместо ответа модели. Имена и слова пакета сверяются с готовым переводом — для них поставьте ноду этого пакета после «Перевода».'**
  String get pipelineGlossaryPhrasesNote;

  /// No description provided for @pipelineGlossaryNamesWordsNote.
  ///
  /// In ru, this message translates to:
  /// **'Стоит после «Перевода»: поправляет в готовом переводе имена, которые переводчик оставил латиницей, и слова целиком. Фразы пакета сверяются с английским до перевода — для них поставьте ноду этого пакета перед «Переводом».'**
  String get pipelineGlossaryNamesWordsNote;

  /// No description provided for @pipelineGlossaryWordsNote.
  ///
  /// In ru, this message translates to:
  /// **'Переводить нечего: Whisper отдаёт английский, и озвучка читает его как есть. Нода поправляет в нём слова пакета; фразы и имена работают только при переводе.'**
  String get pipelineGlossaryWordsNote;

  /// No description provided for @pipelineGlossaryAsideNote.
  ///
  /// In ru, this message translates to:
  /// **'Стоит после «Перевода», а перевод сейчас в стороне — озвучка идёт на английском. Пока он не вернётся в линию, нода ничего не сверяет.'**
  String get pipelineGlossaryAsideNote;

  /// No description provided for @pipelineGlossaryOutNote.
  ///
  /// In ru, this message translates to:
  /// **'Нода не стоит в линии текста и ничего не сверяет. Протяните в её «Текст» линию от Whisper, «Перевода» или другого словаря — или из её «Текста» в «Перевод», «Реплики» или другой словарь. Поставленный в линию, словарь включается.'**
  String get pipelineGlossaryOutNote;

  /// No description provided for @pipelineGlossaryActive.
  ///
  /// In ru, this message translates to:
  /// **'Активен'**
  String get pipelineGlossaryActive;

  /// No description provided for @pipelineGlossaryInactive.
  ///
  /// In ru, this message translates to:
  /// **'не активен'**
  String get pipelineGlossaryInactive;

  /// No description provided for @pipelineGlossaryNotePassing.
  ///
  /// In ru, this message translates to:
  /// **'текст идёт мимо'**
  String get pipelineGlossaryNotePassing;

  /// No description provided for @pipelineGlossaryInactiveNote.
  ///
  /// In ru, this message translates to:
  /// **'Словарь не активен: текст проходит через него как пришёл, а нода остаётся на своём месте в линии. Это тот же переключатель «Активен», что у пакета на экране «Словарь».'**
  String get pipelineGlossaryInactiveNote;

  /// No description provided for @pipelineVoiceNoGlossary.
  ///
  /// In ru, this message translates to:
  /// **'Ни один словарь на схеме не активен, поэтому реплики не сверяются со словарём.'**
  String get pipelineVoiceNoGlossary;

  /// No description provided for @pipelineCutGlossary.
  ///
  /// In ru, this message translates to:
  /// **'Убрать словарь из линии'**
  String get pipelineCutGlossary;

  /// No description provided for @pipelineRefusalOutOfLine.
  ///
  /// In ru, this message translates to:
  /// **'Сначала поставьте в линию текста один из двух словарей.'**
  String get pipelineRefusalOutOfLine;

  /// No description provided for @pipelineVoiceWholeGlossary.
  ///
  /// In ru, this message translates to:
  /// **'Ни один пакет словаря не включён, поэтому реплики сверяются со всем, что записано на экране «Словарь».'**
  String get pipelineVoiceWholeGlossary;

  /// No description provided for @pipelineNodeScreen.
  ///
  /// In ru, this message translates to:
  /// **'Экран'**
  String get pipelineNodeScreen;

  /// No description provided for @pipelineNodeDetection.
  ///
  /// In ru, this message translates to:
  /// **'Определение персонажа'**
  String get pipelineNodeDetection;

  /// No description provided for @pipelineScreenOcr.
  ///
  /// In ru, this message translates to:
  /// **'Windows OCR · {language}'**
  String pipelineScreenOcr(String language);

  /// No description provided for @pipelineNoConverter.
  ///
  /// In ru, this message translates to:
  /// **'Нужен конвертер голоса'**
  String get pipelineNoConverter;

  /// No description provided for @pipelineCharacterNeedsDetection.
  ///
  /// In ru, this message translates to:
  /// **'нужно определение персонажа'**
  String get pipelineCharacterNeedsDetection;

  /// No description provided for @pipelineScreenNodeNote.
  ///
  /// In ru, this message translates to:
  /// **'Текст берётся с экрана: из рамки субтитров, пока она читается, и из области, выделенной клавишей. На каком он языке, говорит линия из «Текста»: через «Перевод» идёт английский, а мимо него — текст на языке озвучки, который читается как есть.'**
  String get pipelineScreenNodeNote;

  /// No description provided for @pipelineScreenSourceNote.
  ///
  /// In ru, this message translates to:
  /// **'Звук этой игры слушает «Определение персонажа» — только чтобы узнать, кто говорит: речь при этом не распознаётся.'**
  String get pipelineScreenSourceNote;

  /// No description provided for @pipelineScreenVoiceNote.
  ///
  /// In ru, this message translates to:
  /// **'Реплики с экрана читаются этим голосом. С «Определением персонажа» поверх него ложится тембр того, кто говорил, когда реплика появилась.'**
  String get pipelineScreenVoiceNote;

  /// No description provided for @pipelineScreenMixNote.
  ///
  /// In ru, this message translates to:
  /// **'Текст с экрана читается по одной реплике, поэтому голоса здесь не накладываются друг на друга.'**
  String get pipelineScreenMixNote;

  /// No description provided for @pipelineScreenGlossaryPhrasesNote.
  ///
  /// In ru, this message translates to:
  /// **'Стоит до «Перевода»: реплика целиком сверяется с английским текстом с экрана, и фразы пакета звучат вашим переводом вместо ответа модели. Имена и слова пакета сверяются с готовым переводом — для них поставьте ноду этого пакета после «Перевода».'**
  String get pipelineScreenGlossaryPhrasesNote;

  /// No description provided for @pipelineScreenGlossaryWordsNote.
  ///
  /// In ru, this message translates to:
  /// **'Переводить нечего: текст с экрана уже на языке озвучки и читается как есть. Нода поправляет в нём слова пакета; фразы и имена работают только при переводе.'**
  String get pipelineScreenGlossaryWordsNote;

  /// No description provided for @pipelineScreenGlossaryAsideNote.
  ///
  /// In ru, this message translates to:
  /// **'Стоит после «Перевода», а перевод сейчас в стороне — текст с экрана читается как есть. Пока перевод не вернётся в линию, нода ничего не сверяет.'**
  String get pipelineScreenGlossaryAsideNote;

  /// No description provided for @pipelineScreenGlossaryOutNote.
  ///
  /// In ru, this message translates to:
  /// **'Нода не стоит в линии текста и ничего не сверяет. Протяните в её «Текст» линию от «Экрана», «Перевода» или другого словаря — или из её «Текста» в «Перевод», «Реплики» или другой словарь. Поставленный в линию, словарь включается.'**
  String get pipelineScreenGlossaryOutNote;

  /// No description provided for @pipelineRefusalConverterMissing.
  ///
  /// In ru, this message translates to:
  /// **'Сначала скачайте конвертер голоса на экране «Модели».'**
  String get pipelineRefusalConverterMissing;

  /// No description provided for @pipelineCutVoices.
  ///
  /// In ru, this message translates to:
  /// **'Не определять голоса персонажей'**
  String get pipelineCutVoices;

  /// No description provided for @pipelineCutScreenTranslation.
  ///
  /// In ru, this message translates to:
  /// **'Читать текст с экрана без перевода'**
  String get pipelineCutScreenTranslation;

  /// No description provided for @pipelineSchemeVoices.
  ///
  /// In ru, this message translates to:
  /// **'С голосами персонажей'**
  String get pipelineSchemeVoices;

  /// No description provided for @pipelineSchemeNoVoices.
  ///
  /// In ru, this message translates to:
  /// **'Без голосов персонажей'**
  String get pipelineSchemeNoVoices;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
