// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get presetTitle => 'Готовые наборы · Английский → Русский';

  @override
  String get presetCpuNote => 'Все этапы набора работают на процессоре. Пакеты CUDA не нужны.';

  @override
  String get presetNoGpu => 'CUDA недоступна. Этот набор будет работать на CPU.';

  @override
  String get presetVulkanNote => 'Whisper использует Vulkan. Остальные этапы работают на CPU.';

  @override
  String get presetNote =>
      'На NVIDIA будет использоваться CUDA. Недостающие компоненты ускорения входят в размер загрузки.';

  @override
  String get presetGigaEdge => 'GigaEdge + WeSpeaker · Рекомендуем';

  @override
  String get presetFast => 'Скорость';

  @override
  String get presetAccurate => 'Качество распознавания';

  @override
  String get presetCharacters => 'Тембры персонажей';

  @override
  String get presetLora => 'Персонажи с LoRA';

  @override
  String get presetFastNote => 'Быстрые диалоги без переноса тембра. GigaAM-v4 → Marian → Vosk.';

  @override
  String get presetAccurateNote =>
      'Для сложной речи. Whisper Small → Marian → Vosk. Распознавание займёт больше времени.';

  @override
  String get presetCharactersNote =>
      'GigaAM-v4 → Marian → Vosk и OpenVoice. Узнаёт персонажей и переносит тембр.';

  @override
  String get presetLoraNote =>
      'GigaAM-v4 → Marian → OmniVoice с LoRA. Для остальных голосов — Vosk и OpenVoice. Обучите LoRA на карточке персонажа. На CPU озвучка может отставать.';

  @override
  String get presetApply => 'Применить набор';

  @override
  String get presetDownload => 'Скачать и применить';

  @override
  String get presetApplied => 'Набор применён';

  @override
  String get presetInterrupted =>
      'Установка не завершена. Проверьте загрузки ниже и повторите попытку.';

  @override
  String get presetInUse => 'Модели готовы. Остановите перевод и примените набор.';

  @override
  String get presetInstalling => 'Устанавливаем модели…';

  @override
  String get characterAdapterButton => 'Выбрать голос или обучить LoRA';

  @override
  String get listenTrainingClip => 'Прослушать реплику для обучения';

  @override
  String get appTitle => 'LoreDub';

  @override
  String get translatorTitle => 'Перевод с английского на русский';

  @override
  String get translatorNote =>
      'Выбор переключит озвучку на русский. Marian входит в языковой пакет. GigaChat 3.1 работает через локальную Ollama и самостоятельно выбирает устройство.';

  @override
  String get ollamaOffline =>
      'Ollama не отвечает. Запустите её или откройте страницу установки. Затем загрузите GigaChat командой ниже.';

  @override
  String get ollamaMissingModel =>
      'Ollama работает. Для загрузки GigaChat 3.1 (6,47 ГБ) выполните команду в терминале.';

  @override
  String get ollamaReady => 'Ollama доступна. GigaChat 3.1 Q4_K_M установлена.';

  @override
  String get ollamaInstall => 'Установить Ollama';

  @override
  String get ollamaRetry => 'Проверить ещё раз';

  @override
  String get gigaAmNote =>
      'GigaAM-v4 распознаёт английскую речь. Выбор модели задаёт перевод с английского на русский.';

  @override
  String get omniVoiceNote =>
      'Русская озвучка персонажей с LoRA. Выбор и обучение в меню карточки персонажа. Веса k2-fsa/OmniVoice распространяются по CC BY-NC для некоммерческого использования.';

  @override
  String get adapterNote =>
      'Выберите способ озвучки этой карточки. Включится режим «Голос оригинала». OpenVoice распознаёт персонажа в обоих режимах. LoRA использует OmniVoice для синтеза.';

  @override
  String get adapterNeedsModel =>
      'Скачайте OmniVoice в разделе «Модели» и выберите русский язык озвучки.';

  @override
  String get adapterTrainingNote =>
      'Для обучения нужна чистая английская запись с карточки длительностью от 1 до 30 секунд. Введите её точный текст. После 24 шагов обучения новый адаптер заменит прежний. Используйте записи с разрешения владельца голоса.';

  @override
  String get trainAdapter => 'Обучить LoRA';

  @override
  String get useAdapter => 'Своя LoRA';

  @override
  String get importAdapter => 'Выбрать .safetensors';

  @override
  String get adapterTranscript => 'Текст записи на английском';

  @override
  String get optionalModels => 'ДОПОЛНИТЕЛЬНЫЕ МОДЕЛИ';

  @override
  String get navGroupDubbing => 'ПЕРЕВОД';

  @override
  String get navGroupSetup => 'ПОДГОТОВКА';

  @override
  String get liveViewDubbing => 'Дубляж';

  @override
  String get liveViewScheme => 'Схема';

  @override
  String get screenViewReading => 'Перевод с экрана';

  @override
  String get screenViewScheme => 'Схема';

  @override
  String get navLive => 'Эфир';

  @override
  String get headerLive => 'ЖИВОЙ ГОЛОС';

  @override
  String get headerScreen => 'ТЕКСТ С ЭКРАНА';

  @override
  String get headerCharacters => 'СОСТАВ ПЕРСОНАЖЕЙ';

  @override
  String get headerPipeline => 'ПУТЬ СИГНАЛА';

  @override
  String get headerModels => 'БАНК МОДЕЛЕЙ';

  @override
  String get headerSettings => 'НАСТРОЙКА СИГНАЛА';

  @override
  String get areaGameInput => 'ИСТОЧНИК';

  @override
  String get areaTranscript => 'РАСШИФРОВКА';

  @override
  String get areaSceneVoices => 'ГОЛОСА СЦЕНЫ';

  @override
  String get areaScreenCapture => 'ЗАХВАТ ЭКРАНА';

  @override
  String get areaSubtitleFrame => 'РАМКА СУБТИТРОВ';

  @override
  String get areaSnippetOnly => 'ТОЛЬКО ВЫДЕЛЕННЫЙ ТЕКСТ';

  @override
  String get areaSubtitles => 'СУБТИТРЫ';

  @override
  String get areaSelectedText => 'ВЫДЕЛЕННЫЙ ТЕКСТ';

  @override
  String get areaVoiceRecording => 'ЗАПИСЬ ГОЛОСА';

  @override
  String get areaCast => 'СОСТАВ';

  @override
  String get areaPacks => 'ПАКЕТЫ';

  @override
  String sizeMegabytes(String value) {
    return '$value МБ';
  }

  @override
  String sizeGigabytes(String value) {
    return '$value ГБ';
  }

  @override
  String get navSnapshot => 'Экран';

  @override
  String get headerGlossary => 'СЛОВАРЬ ИГРЫ';

  @override
  String get transcriptCorrect => 'Записать в словарь';

  @override
  String get transcriptCorrectTitle => 'Как говорить эту реплику';

  @override
  String get transcriptCorrectNote =>
      'Ляжет в «Словарь» как фраза и будет звучать так всякий раз, когда игра скажет эту строку — в любой игре и с ближайшей реплики, а не со следующего запуска.';

  @override
  String get navGlossary => 'Словарь';

  @override
  String get titleGlossary => 'Что дубляж знать не может';

  @override
  String get glossaryExport => 'Выгрузить';

  @override
  String get glossaryImport => 'Импорт';

  @override
  String failureGlossaryExportFailed(String detail) {
    return 'Не удалось выгрузить словарь: $detail';
  }

  @override
  String failureGlossaryImportFailed(String detail) {
    return 'В файле $detail нет словаря';
  }

  @override
  String get glossaryPhrases => 'ФРАЗЫ';

  @override
  String get glossaryPhrasesNote =>
      'Целая реплика с вашим переводом: ответ берётся отсюда, модель даже не спрашивают. Здесь место идиомам, в которых модель не ошибается, а просто не знает игры: «Fire in the hole!» она переводит как «Огонь в дыру!». Сравнение идёт по предложению целиком, без оглядки на регистр и пробелы.';

  @override
  String get glossaryPhraseSource => 'Реплика по-английски';

  @override
  String get glossaryPhraseReading => 'Как её говорить';

  @override
  String get glossaryNames => 'ИМЕНА';

  @override
  String get glossaryNamesNote =>
      'Имя, которое переводчик оставил латиницей — и только там запись и сработает. По замерам модель сама транслитерирует и правильно склоняет имена, которые ей даются («The people of Megaton» — «Жители Мегатона»), и подмена по всей строке сломала бы падеж. Без записи оставшаяся латиница просто транслитерируется: Rapture — «Раптур».';

  @override
  String get glossaryNameSource => 'Имя по-английски';

  @override
  String get glossaryNameReading => 'Как его говорить';

  @override
  String get glossaryWords => 'СЛОВА';

  @override
  String get glossaryWordsNote =>
      'Слово из уже переведённой реплики, заменённое на ваше — единственная запись, которая смотрит на язык озвучки, а не на английский. Модель обычно переводит имя одинаково и правильно склоняет: на восьми проверенных строках Vault семь раз стал «Убежищем», а на восьмой — «Хранилищем», и достать до этого больше нечем. Меняется слово целиком: перенос окончания на другое слово давал «Восторге» и «Восторгя», так что склонённую форму запись пропустит, зато несуществующую не придумает. Короткое обиходное слово сюда лучше не писать: оно встретится там, где вы его не ждали.';

  @override
  String get glossaryWordSource => 'Как говорится сейчас';

  @override
  String get glossaryWordReading => 'Как говорить';

  @override
  String get glossaryEmpty => 'Пока пусто.';

  @override
  String get glossaryAllHidden => 'Записи здесь есть, но их скрывает поиск или фильтр.';

  @override
  String get transcriptSilenced => 'не озвучено по словарю';

  @override
  String get transcriptCorrectSilence => 'Не озвучивать';

  @override
  String get glossarySilence => 'Не озвучивать эту реплику';

  @override
  String get glossarySpeakAgain => 'Озвучивать снова';

  @override
  String get glossarySilenced => 'не озвучивается';

  @override
  String get glossarySearch => 'Поиск по словарю';

  @override
  String get glossaryOnlyLoose => 'Не в пакетах';

  @override
  String get glossaryOnlySilent => 'Не озвучиваемые';

  @override
  String get glossarySearchClear => 'Очистить поиск';

  @override
  String get glossaryPacks => 'ПАКЕТЫ';

  @override
  String get glossaryPacksNote =>
      'Пакет — это способ прочитать словарь, а не место, куда записи переносятся: запись остаётся в своём списке, даже когда пакет её называет. Пока не включён ни один пакет, озвучка сверяется со всем, что записано. Как только включён хотя бы один, она сверяется только с включёнными — так пакет одной игры не тащит за собой имена другой. Включённых может быть несколько, их записи складываются. Когда пакеты стоят на схеме «Эфира», там решает схема: пакет применяет то, что можно встретить на его месте в линии, а если выключены все, «Эфир» не сверяется со словарём вовсе.';

  @override
  String get glossaryPacksEmpty =>
      'Пакетов пока нет. Создайте пакет и перетащите в него записи за рукоятку слева — так набор для одной игры передаётся одним файлом.';

  @override
  String get glossaryPackDropHint => 'Перетащите сюда записи из списков выше.';

  @override
  String get glossaryPackNothingFound => 'В этом пакете ничего не нашлось.';

  @override
  String get glossaryPackDragHint => 'Перетащить запись в пакет или выбрать пакет щелчком';

  @override
  String get glossaryPackImport => 'Загрузить пакет';

  @override
  String get charactersCardMenu => 'Ещё действия с персонажем';

  @override
  String get pipelineSchemeMenu => 'Ещё действия со схемой';

  @override
  String packsFileInto(String name) {
    return 'В пакет «$name»';
  }

  @override
  String glossaryImported(int entries, int packs) {
    String _temp0 = intl.Intl.pluralLogic(
      entries,
      locale: localeName,
      other: 'Прочитано $entries записей',
      few: 'Прочитано $entries записи',
      one: 'Прочитана $entries запись',
      zero: 'Ни одной записи не прочитано',
    );
    String _temp1 = intl.Intl.pluralLogic(
      packs,
      locale: localeName,
      other: '$packs пакетов',
      few: '$packs пакета',
      one: '$packs пакет',
      zero: 'без пакетов',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get glossaryPackActive => 'Активен';

  @override
  String get glossaryPackActiveHint =>
      'Пока включён хотя бы один пакет, озвучка сверяется только с включёнными';

  @override
  String glossaryPackDeleteMessage(String name) {
    return 'Пакет «$name» будет удалён. Записи останутся в своих списках.';
  }

  @override
  String glossaryPackCount(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString записей',
      few: '$countString записи',
      one: '$countString запись',
      zero: 'пусто',
    );
    return '$_temp0';
  }

  @override
  String get glossaryAdd => 'Добавить';

  @override
  String get glossaryRemove => 'Убрать';

  @override
  String get navCharacters => 'Персонажи';

  @override
  String get titleCharacters => 'Голоса персонажей';

  @override
  String get charactersNote =>
      'Карточка запоминает голос персонажа: подойдите к нему в игре, нажмите «Записать голос» и дайте ему поговорить. Персонажи общие для всех игр, и в «Эфире» их реплики озвучиваются закреплённым за ними голосом. Голос можно собрать и из готовых записей: перетащите их на карточку.';

  @override
  String get voicesOnTheGraph =>
      'Какой персонаж будет читать реплику за кого, можно задать на экране «Схема».';

  @override
  String get charactersHowTo =>
      'Запустите запись, выберите процесс игры — и записывайте голоса по очереди.';

  @override
  String get charactersNeedsConverter =>
      'Нужен конвертер голоса: скачайте его в разделе «Голос оригинала» на экране «Модели».';

  @override
  String get charactersSessionStart => 'Запустить запись';

  @override
  String get charactersSessionStop => 'Остановить запись';

  @override
  String get charactersAdd => 'Добавить';

  @override
  String get charactersImport => 'Импорт';

  @override
  String get charactersExport => 'Экспорт';

  @override
  String get charactersExportHint => 'Сохранить карточку в файл';

  @override
  String get charactersExportAll => 'Выгрузить всех';

  @override
  String get charactersNewName => 'Новый персонаж';

  @override
  String get charactersNameLabel => 'Имя персонажа';

  @override
  String get charactersEmpty => 'Пока ни одного персонажа. Нажмите «Добавить» и запишите голос.';

  @override
  String get charactersRecord => 'Записать голос';

  @override
  String get charactersPlayClip => 'Прослушать запись';

  @override
  String get charactersStopSound => 'Остановить воспроизведение';

  @override
  String get charactersPreviewVoice => 'Послушать голос озвучки';

  @override
  String get charactersPreviewPlain =>
      'Послушать голос озвучки. Тембр персонажа не переносится: включите «Голос оригинала» на экране «Модели», иначе персонажа читает обычный голос синтеза';

  @override
  String get charactersPreviewLoading => 'Готовлю голос…';

  @override
  String get charactersPreviewNeedsModel => 'Нужна модель озвучки: загрузите её на экране «Модели»';

  @override
  String get charactersPreviewWhileDubbing => 'Голос нельзя послушать, пока идёт озвучка';

  @override
  String get charactersPlayingClip => 'Звучит…';

  @override
  String get charactersNoClip =>
      'Записи нет: карточка пришла из файла, в нём только отпечаток голоса';

  @override
  String get charactersRecordStop => 'Остановить';

  @override
  String get charactersRecording => 'Идёт запись — пусть персонаж говорит';

  @override
  String charactersHeard(String seconds) {
    return 'Записано $seconds с';
  }

  @override
  String get charactersNoVoice => 'Голос ещё не записан';

  @override
  String get charactersBuilding => 'Считаю голос из файлов…';

  @override
  String charactersBuiltFrom(int files, String agreement) {
    return 'Собран из $files записей · сходство $agreement';
  }

  @override
  String get charactersBuiltFromOne => 'Собран из одной записи';

  @override
  String get charactersBuiltApart => 'Записи звучат как разные голоса';

  @override
  String charactersBuiltSkipped(int files) {
    return 'Без голоса: $files';
  }

  @override
  String charactersVoiceKept(String seconds, String gender) {
    return 'Голос записан · $seconds с · $gender';
  }

  @override
  String get charactersGenderUnknown => 'пол не определён';

  @override
  String get charactersDelete => 'Удалить персонажа';

  @override
  String get charactersVoicedByHint => 'Озвучивать голосом другого персонажа';

  @override
  String get charactersOwnVoice => 'Своим голосом';

  @override
  String get charactersDeleteTitle => 'Удалить персонажа?';

  @override
  String charactersDeleteMessage(String name) {
    return 'Карточка «$name» и записанный голос будут удалены.';
  }

  @override
  String get charactersDeleteConfirm => 'Удалить';

  @override
  String get charactersDeleteCancel => 'Отмена';

  @override
  String charactersImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Добавлено $count персонажей',
      few: 'Добавлено $count персонажа',
      one: 'Добавлен $count персонаж',
      zero: 'Ни одного персонажа не добавлено',
    );
    return '$_temp0';
  }

  @override
  String charactersInPacks(String packs) {
    return 'В пакетах: $packs';
  }

  @override
  String get packsAdd => 'Создать пакет';

  @override
  String get packsNewName => 'Новый пакет';

  @override
  String get packsNameLabel => 'Название пакета';

  @override
  String get packsFilter => 'Фильтр по названию пакета';

  @override
  String get packsFilterClear => 'Очистить фильтр';

  @override
  String get packsFilterNothing => 'Пакетов с таким названием нет.';

  @override
  String get packsEmpty =>
      'Пакетов пока нет. Создайте пакет и перетащите в него карточки — так набор персонажей можно передать одним файлом.';

  @override
  String get packsDropHint => 'Перетащите сюда карточки персонажей.';

  @override
  String get packsExportHint => 'Сохранить пакет в файл';

  @override
  String get packsDelete => 'Удалить пакет';

  @override
  String get packsRemoveMember => 'Убрать из пакета';

  @override
  String packsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count персонажей',
      few: '$count персонажа',
      one: '$count персонаж',
      zero: 'пусто',
    );
    return '$_temp0';
  }

  @override
  String get packsDeleteTitle => 'Удалить пакет?';

  @override
  String packsDeleteMessage(String name) {
    return 'Пакет «$name» будет удалён. Персонажи останутся в общем списке.';
  }

  @override
  String packsImported(int packs, int characters) {
    String _temp0 = intl.Intl.pluralLogic(
      packs,
      locale: localeName,
      other: 'Добавлено $packs пакетов',
      few: 'Добавлено $packs пакета',
      one: 'Добавлен $packs пакет',
    );
    String _temp1 = intl.Intl.pluralLogic(
      characters,
      locale: localeName,
      other: '$characters персонажей',
      few: '$characters персонажа',
      one: '$characters персонаж',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get navModels => 'Модели';

  @override
  String get navSettings => 'Настройки';

  @override
  String get titleLive => 'Перевод игры';

  @override
  String get titleSnapshot => 'Перевод с экрана';

  @override
  String get titleModels => 'Локальные модели';

  @override
  String get titleSettings => 'Настройки потока';

  @override
  String get statusIdle => 'Остановлено';

  @override
  String get statusStarting => 'Запуск…';

  @override
  String get statusListening => 'Слушаю';

  @override
  String get statusSnapshotReady => 'Читаю экран';

  @override
  String get statusPaused => 'Пауза';

  @override
  String get statusStopping => 'Остановка…';

  @override
  String get statusError => 'Ошибка';

  @override
  String get routeNeededTitle => 'Путь не собран';

  @override
  String get routeNeededAction => 'К схеме';

  @override
  String get modelsNeededTitle => 'Для первого запуска нужны модели';

  @override
  String get modelsNeededNote => 'Они скачиваются отдельно и не входят в setup.';

  @override
  String get modelsNeededAction => 'Открыть модели';

  @override
  String get startChecklistTitle => 'Чтобы начать';

  @override
  String get startStepGame => 'Выберите игру в списке процессов';

  @override
  String get processLabel => 'Процесс игры';

  @override
  String get processHint => 'Введите название процесса';

  @override
  String processEntry(String name, int pid) {
    return '$name  ·  PID $pid';
  }

  @override
  String get captureProcessNote => 'Захватывается только звук выбранного процесса';

  @override
  String get captureSystemNote => 'Захватывается весь дефолтный поток, кроме звука LoreDub';

  @override
  String get settingsAudioSource => 'Источник звука';

  @override
  String get sourceSystem => 'Звук системы';

  @override
  String get sourceProcess => 'Звук игры';

  @override
  String get refreshProcesses => 'Обновить список процессов';

  @override
  String get targetLanguageLabel => 'Язык перевода';

  @override
  String get translationFromLabel => 'С какого языка';

  @override
  String get translationToLabel => 'На какой язык';

  @override
  String get translationFromWhisper =>
      'Whisper отдаёт английский текст, с какого бы языка ни говорила игра, — поэтому перевод всегда начинается с него.';

  @override
  String get translationFromScreen =>
      'С экрана в перевод идёт английский текст: Windows OCR читает его как есть, и перевод начинается с него.';

  @override
  String languageWithoutModels(String language) {
    return '$language · нет моделей';
  }

  @override
  String get sourceLanguageLabel => 'Язык оригинала';

  @override
  String get detectLanguage => 'Определять язык';

  @override
  String detectedLanguage(String language) {
    return 'Определён: $language';
  }

  @override
  String get startDubbing => 'Начать перевод';

  @override
  String get stopDubbing => 'Остановить';

  @override
  String get stopHint => 'Остановить перевод полностью';

  @override
  String get pauseDubbing => 'Пауза';

  @override
  String get pauseHint => 'Пауза: модели остаются загруженными, игра звучит в полную громкость';

  @override
  String get resumeDubbing => 'Продолжить';

  @override
  String snapshotHowTo(String hotkey) {
    return 'Удерживайте <kbd>$hotkey</kbd>, обведите мышью текст поверх игры и отпустите клавишу — LoreDub прочитает его, переведёт и озвучит.';
  }

  @override
  String get screenVoices => 'Определять голоса персонажей';

  @override
  String get screenVoicesNote =>
      'Пока субтитры читаются, LoreDub слушает игру и озвучивает реплику голосом того, кто говорил, когда она появилась. Речь при этом не распознаётся — слышно только, кто говорит.';

  @override
  String get screenHowTo =>
      'Пока сеанс идёт, субтитры в рамке читаются и озвучиваются сами — озвучивается только то, что в них прибавилось.';

  @override
  String get screenPickGame => 'Выберите игру, чтобы читать её экран';

  @override
  String get snapshotNoHotkey => 'Клавиша выделения не назначена.';

  @override
  String get snapshotOpenSettings => 'Назначить в настройках';

  @override
  String snapshotNote(String language) {
    return 'Загружаются только переводчик и голос ($language), без распознавания речи. Читается окно выбранной игры, пока оно впереди — игра должна идти в оконном или полноэкранном оконном режиме.';
  }

  @override
  String get screenSourceWindow => 'Окно игры';

  @override
  String get screenSourceScreen => 'Весь экран';

  @override
  String screenWholeNote(String language) {
    return 'Загружаются только переводчик и голос ($language), без распознавания речи. Читается всё, что на экране, какое бы окно ни было впереди — подходит и для игры без обычного окна. Игру выбирать не нужно.';
  }

  @override
  String get snapshotStart => 'Запустить';

  @override
  String get snapshotStop => 'Остановить';

  @override
  String get snapshotReading => 'Читаю и перевожу фрагмент…';

  @override
  String get snapshotMissed => 'В выделенной области текст не найден';

  @override
  String get snapshotInLive => 'Идёт «Эфир» — клавиша выделения работает и в нём';

  @override
  String get snapshotEmpty => 'Выделенные фрагменты появятся здесь';

  @override
  String get snapshotClearTooltip => 'Убрать фрагменты из списка';

  @override
  String get settingsHotkeys => 'Горячие клавиши';

  @override
  String get hotkeysNote =>
      'Работают, пока идёт «Эфир» или «Экран», даже когда на экране игра; назначенное сочетание тогда до игры не доходит. Клавиши выделения и рамки держат нажатыми, пока обводят область мышью.';

  @override
  String get startPaused => 'Запускать «Эфир» на паузе';

  @override
  String get startPausedNote =>
      'Если включено, модели загрузятся заранее, а перевод начнётся по кнопке «Продолжить» или горячей клавише. На паузе речь не записывается.';

  @override
  String get hotkeyTogglePause => 'Пауза / продолжить';

  @override
  String get configurePauseKey => 'Настроить клавишу в игре';

  @override
  String get linuxPauseNote =>
      'Выберите в системном окне сочетание для паузы и продолжения перевода. Оно действует в «Эфире».';

  @override
  String get pauseKeyUnavailable =>
      'Не удалось настроить горячую клавишу в Linux. Управлять паузой можно в «Эфире», на схеме или в настройках.';

  @override
  String get hotkeyPause => 'Пауза';

  @override
  String get hotkeyResume => 'Продолжить';

  @override
  String get hotkeySnapshot => 'Выделение области';

  @override
  String get showFrameOverlay => 'Отображать рамку';

  @override
  String get hotkeyFrameOverlay => 'Показать рамку';

  @override
  String get hotkeyFrame => 'Рамка субтитров';

  @override
  String frameHowTo(String hotkey) {
    return 'Во время игры рамку можно обвести заново: удерживайте <kbd>$hotkey</kbd>, выделите место с субтитрами и отпустите — выделение исчезнет, а чтение продолжится в новой рамке.';
  }

  @override
  String get frameMissed => 'Выделение не попало в окно игры — рамка осталась прежней';

  @override
  String get hotkeyUnset => 'Не назначено';

  @override
  String get hotkeyListening => 'Нажмите сочетание… (<kbd>Esc</kbd> — отмена)';

  @override
  String get hotkeyClear => 'Убрать сочетание';

  @override
  String get hotkeyNeedsModifier =>
      'Добавьте <kbd>Ctrl</kbd>, <kbd>Alt</kbd> или <kbd>Win</kbd>: одиночная клавиша перестала бы доходить до игры';

  @override
  String get hotkeyUnsupported => 'Эту клавишу назначить нельзя';

  @override
  String hotkeyDuplicate(String action) {
    return 'Это сочетание уже назначено на «$action»';
  }

  @override
  String failureHotkeyTaken(String action) {
    return 'Сочетание для «$action» уже занято другой программой — назначьте другое в настройках.';
  }

  @override
  String failureGlossarySaveFailed(String detail) {
    return 'Не удалось сохранить словарь: $detail';
  }

  @override
  String failureCharactersSaveFailed(String detail) {
    return 'Не удалось сохранить персонажей: $detail';
  }

  @override
  String failureCharactersExportFailed(String detail) {
    return 'Не удалось выгрузить карточку: $detail';
  }

  @override
  String failureCharactersImportFailed(String detail) {
    return 'В файле «$detail» нет персонажей LoreDub.';
  }

  @override
  String get sceneVoices => 'Голоса сцены';

  @override
  String get sceneVoicesNote => 'Кого LoreDub услышал в этом сеансе и чьим голосом он звучит.';

  @override
  String get sceneVoicesEmpty =>
      'Пока никто не заговорил. Нажмите «Определить голоса» — или запустите перевод, и голоса появятся сами.';

  @override
  String get sceneVoicesListen => 'Определить голоса';

  @override
  String get sceneVoicesListenStop => 'Остановить';

  @override
  String get sceneVoicesListening =>
      'Слушаю игру. Голоса появляются здесь, как только персонажи заговорят, — перевод при этом не идёт.';

  @override
  String sceneVoiceHeardFor(String seconds) {
    return 'Услышано $seconds с';
  }

  @override
  String get sceneVoicesNeedsConverter =>
      'Голоса различаются конвертером голоса: скачайте его на экране «Модели» и включите запоминание персонажей.';

  @override
  String sceneVoiceUnknown(int number) {
    return 'Голос $number';
  }

  @override
  String get sceneVoiceAnonymous => 'Без опознания';

  @override
  String sceneVoiceLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count реплик',
      few: '$count реплики',
      one: '$count реплика',
    );
    return '$_temp0';
  }

  @override
  String get sceneVoiceReadAs => 'Озвучивать как';

  @override
  String get sceneVoiceAsHeard => 'Как услышано';

  @override
  String get sceneVoiceNoCharacters =>
      'Запишите персонажей на экране «Персонажи», а на «Схеме» решите, кто кого озвучивает.';

  @override
  String sceneVoiceReplaced(String name) {
    return 'Звучит как «$name»';
  }

  @override
  String failureOcrLanguageMissing(String language) {
    return 'В Windows не установлено распознавание текста для языка «$language». Добавьте язык: Параметры → Время и язык → Язык и регион → Добавить язык.';
  }

  @override
  String get textLanguageLabel => 'Язык текста и озвучки';

  @override
  String get textLanguageNote => 'Язык озвучки меняется вместе с ним и в «Моделях»';

  @override
  String startingProgress(int percent) {
    return 'Запуск $percent%';
  }

  @override
  String get startingPlain => 'Запуск';

  @override
  String latencyMs(int value) {
    return '$value мс';
  }

  @override
  String get emptyTranscript => 'Здесь появятся распознанные и переведённые реплики';

  @override
  String get transcriptSpeakAgain => 'Прочитать ещё раз';

  @override
  String get transcriptClear => 'Очистить';

  @override
  String get transcriptClearTooltip => 'Убрать все реплики из списка';

  @override
  String get pipelineSummaryDirect => 'Whisper → English → Vosk';

  @override
  String get pipelineSummaryOcrDirect => 'Windows OCR → English → Vosk';

  @override
  String pipelineSummaryOcrAsIs(String language) {
    return 'Windows OCR → $language → Vosk';
  }

  @override
  String pipelineSummary(String language) {
    return 'Whisper → English → Marian → $language → Vosk';
  }

  @override
  String pipelineSummaryOcr(String language) {
    return 'Windows OCR → English → Marian → $language → Vosk';
  }

  @override
  String get sectionRecognition => 'РАСПОЗНАВАНИЕ РЕЧИ';

  @override
  String get sectionRecognitionNote =>
      'Выберите одну модель. GigaAM-v4 распознаёт английскую речь. Для перевода текста на русский выберите Marian или GigaChat.';

  @override
  String get sectionLanguages => 'ЯЗЫКИ ОЗВУЧКИ';

  @override
  String get sectionLanguagesNote =>
      'Выберите синтезатор русской речи. Для переноса тембра в GigaEdge нужны OpenVoice и запись на карточке персонажа.';

  @override
  String get presetGigaEdgeNote =>
      'GigaAM-v4 → Marian → GigaEdge TTS. WeSpeaker узнаёт персонажа по записи на карточке. OpenVoice переносит его тембр. При сомнении звучит обычный голос GigaEdge.';

  @override
  String get modelPartTranslation => 'перевод';

  @override
  String get modelPartVoice => 'голос';

  @override
  String get modelPartConverter => 'конвертер голоса';

  @override
  String get languageHintSelect => 'Нажмите, чтобы озвучивать на этом языке';

  @override
  String get languageHintSelected => 'Озвучка идёт на этом языке';

  @override
  String get languageHintLocked => 'Язык можно сменить, когда озвучка остановлена';

  @override
  String get languageRemoveTitle => 'Удалить язык?';

  @override
  String languageRemoveMessage(String language, String size) {
    return 'Переводчик и голос языка «$language» ($size) будут удалены с диска. Скачать их заново можно в любой момент.';
  }

  @override
  String get converterHintInUse => 'Работает в режиме «Голос оригинала»';

  @override
  String get converterHintIdle => 'Нужен только для режима «Голос оригинала»';

  @override
  String get modelInstalled => 'Установлена';

  @override
  String get downloadPause => 'Приостановить';

  @override
  String get downloadResume => 'Продолжить';

  @override
  String get downloadCancel => 'Отменить';

  @override
  String get downloadPaused => 'Приостановлено';

  @override
  String get downloadStopping => 'Останавливаю…';

  @override
  String get downloadCancelNotResumable => 'Отменить (продолжить будет нельзя)';

  @override
  String get modelDownload => 'Скачать';

  @override
  String get ocrRegionNote =>
      'Обведите мышью место, где игра пишет субтитры. Экран ниже — это окно игры в уменьшенном виде; рамка хранится в долях окна, поэтому подходит к любому разрешению.';

  @override
  String ocrRegionValue(int width, int height, int left, int top) {
    return 'Рамка $width × $height% окна, отступ $left% слева и $top% сверху';
  }

  @override
  String ocrRegionOfScreen(int width, int height, int left, int top) {
    return 'Рамка $width × $height% экрана, отступ $left% слева и $top% сверху';
  }

  @override
  String get ocrRegionHelp =>
      'Тяните рамку, чтобы сдвинуть её, а углы и стороны — чтобы изменить размер. С клавиатуры стрелки двигают рамку, Shift со стрелками меняет размер.';

  @override
  String get ocrRegionReset => 'Сбросить';

  @override
  String get settingsOriginalVolume => 'Оригинальный звук';

  @override
  String get duckWhileSpeaking => 'Приглушать только под перевод';

  @override
  String get duckWhileSpeakingNote =>
      'Игра играет в полную громкость, пока LoreDub молчит, и приглушается на время каждой озвученной реплики. Выключено — игра приглушена весь сеанс. Реплику, которую игра начнёт посреди озвучки, распознавание услышит такой же тихой, как при постоянном приглушении.';

  @override
  String originalVolumeValue(int percent) {
    return 'Громкость процесса игры во время перевода: $percent%';
  }

  @override
  String get settingsTtsSpeed => 'Скорость озвучки';

  @override
  String get hurryWhenQueued => 'Ускорять озвучку, когда реплики ждут очереди';

  @override
  String get hurryWhenQueuedNote =>
      'Пока голос свободен, реплика читается с выбранной скоростью. Начиная с третьей ожидающей каждая добавляет десятую долю, но не быстрее чем в полтора раза от выбранной. Если отстаёт распознавание, а не голос, скорость не меняется: там очередь держит не озвучка.';

  @override
  String speedValue(String value) {
    return '$value×';
  }

  @override
  String get settingsVoice => 'Голос озвучки';

  @override
  String get voiceNote =>
      '«Автоматически» подбирает мужской или женский голос под оригинал, а с запоминанием персонажей закрепляет за каждым свой голос. «Голос оригинала» вдобавок переносит на озвучку тембр самого говорящего.';

  @override
  String get voiceAutomatic => 'Автоматически';

  @override
  String get voiceFixed => 'Выбрать';

  @override
  String get voiceFieldLabel => 'Голос';

  @override
  String get voiceUnavailable =>
      'В пакете этого языка голоса только одного пола — выбрать можно, но подстраиваться не под что.';

  @override
  String get voiceOriginal => 'Голос оригинала';

  @override
  String get voiceOriginalNote =>
      'Тембр оригинала накладывается на голос Vosk. На процессоре реплика звучит примерно на секунду позже, на видеокарте — без заметной задержки: устройство выбирается в строке OpenVoice раздела «Устройство».';

  @override
  String get voiceOriginalMissing =>
      'Нужен конвертер голоса: скачайте его в разделе «Голос оригинала» на экране «Модели».';

  @override
  String voiceOriginalSpeaking(String name) {
    return 'Тембр оригинала поверх голоса $name';
  }

  @override
  String get voiceOverlap => 'Накладывать реплики разных персонажей';

  @override
  String get voiceOverlapNote =>
      'Реплика другого персонажа начинается сразу, не дожидаясь конца текущей; одновременно звучат не больше двух голосов. Без запоминания персонажей они различаются только по полу голоса.';

  @override
  String get voiceBank => 'Запоминать голоса персонажей';

  @override
  String get voiceBankOnNote =>
      'Каждый новый персонаж запоминается по голосу и получает свой голос Vosk, а в режиме «Голос оригинала» — ещё и свой тембр. Следующие его реплики звучат так же, в том числе после перезапуска. У каждой игры свой банк голосов.';

  @override
  String get voiceBankOffNote =>
      'Персонажи не запоминаются: голос подбирается по полу каждой реплики заново, а тембр берётся из неё же и нигде не сохраняется.';

  @override
  String voiceBankCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сохранено $count голосов',
      few: 'Сохранено $count голоса',
      one: 'Сохранён $count голос',
      zero: 'Сохранённых голосов нет',
    );
    return '$_temp0';
  }

  @override
  String get voiceBankClear => 'Очистить';

  @override
  String get voiceBankClearTitle => 'Очистить банк голосов?';

  @override
  String get voiceBankClearMessage =>
      'Сохранённые голоса всех игр будут удалены. Персонажи получат тембр заново по своим следующим репликам.';

  @override
  String get voiceBankClearCancel => 'Отмена';

  @override
  String get voiceBankClearConfirm => 'Очистить';

  @override
  String get sectionVoiceConversion => 'ГОЛОС ОРИГИНАЛА';

  @override
  String get sectionVoiceConversionNote =>
      'Нужен только для режима «Голос оригинала»: переносит на озвучку тембр говорящего. Один конвертер на все языки.';

  @override
  String modelConverterTitle(String version) {
    return 'OpenVoice $version — конвертер голоса';
  }

  @override
  String modelConverterNote(String size) {
    return 'Переносит тембр оригинальной реплики на голос Vosk, $size.';
  }

  @override
  String get stageConverter => 'Загрузка конвертера голоса';

  @override
  String voiceSpeaking(String name) {
    return 'Сейчас говорит: $name';
  }

  @override
  String get voiceGenderMale => 'мужской';

  @override
  String get voiceGenderFemale => 'женский';

  @override
  String performanceNote(int cores, int recommended) {
    return 'Распознавание занимает большую часть задержки и хорошо ускоряется потоками. Доступно ядер: $cores, рекомендуется $recommended.';
  }

  @override
  String get cpuThreads => 'Потоки CPU';

  @override
  String get roughRecognition => 'Распознавать быстрее, но грубее';

  @override
  String get roughRecognitionNote =>
      'Whisper слушает укороченный отрезок звука. На девяти замеренных клипах распознавание заняло 897 мс вместо 1329, а слова вернулись те же на всех девяти, на двух разошлась только запятая. На быстрой или неразборчивой речи ошибок будет больше. На перевод и озвучку не влияет.';

  @override
  String get settingsPython => 'Python runtime';

  @override
  String get pythonNote =>
      'Для обработки реплик используется выбранный Python. В установщик входит готовая среда.';

  @override
  String get pythonFieldLabel => 'Путь или команда Python';

  @override
  String get pythonFieldHelper => 'Укажите путь к интерпретатору или его имя из PATH.';

  @override
  String get pythonFieldRequired => 'Укажите интерпретатор Python';

  @override
  String get pythonSearching => 'Идёт поиск…';

  @override
  String get pythonFindAutomatically => 'Найти автоматически';

  @override
  String get pythonBundled => 'Встроенный';

  @override
  String get save => 'Сохранить';

  @override
  String get settingsModelDownloads => 'Загрузка моделей';

  @override
  String get proxyNote =>
      'Необязательный HTTP или SOCKS5 proxy применяется только при скачивании моделей.';

  @override
  String get proxyLabel => 'HTTP / SOCKS5 proxy';

  @override
  String get proxyHelper =>
      'Формат: http://… или socks5://user:password@host:port. Значение хранится локально.';

  @override
  String get settingsModelDirectory => 'Каталог моделей';

  @override
  String get modelDirectoryNote =>
      'Загруженные модели хранятся на компьютере. Моделями Ollama управляет сама Ollama.';

  @override
  String get openInExplorer => 'Открыть в Explorer';

  @override
  String get settingsInterfaceLanguage => 'Язык интерфейса';

  @override
  String get interfaceLanguageNote => 'Меняется сразу, без перезапуска.';

  @override
  String get settingsGroupInterface => 'ИНТЕРФЕЙС';

  @override
  String get settingsGroupDubbing => 'ОЗВУЧКА';

  @override
  String get settingsGroupCompute => 'ВЫЧИСЛЕНИЯ';

  @override
  String get settingsScale => 'Масштаб';

  @override
  String scaleValue(int percent) {
    return '$percent%';
  }

  @override
  String get scaleNote =>
      'Увеличивает или уменьшает весь интерфейс сразу, не трогая масштаб самой Windows: окно часто стоит рядом с игрой, которая заняла экран.';

  @override
  String get settingsTheme => 'Тема';

  @override
  String get themeSystem => 'Системная';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get themeNote =>
      '«Системная» следует за настройкой Windows. Тёмная — та же схема наизнанку: чернила становятся фоном, а кремовый, которым написаны тёмные ноды, — текстом.';

  @override
  String get settingsGroupDownloads => 'ЗАГРУЗКА';

  @override
  String get settingsGroupPaths => 'ПУТИ';

  @override
  String modelWhisperTitle(String version) {
    return 'Whisper $version';
  }

  @override
  String get modelWhisperNote =>
      'Распознавание речи и перевод любого языка на английский. Одна модель на все языки озвучки.';

  @override
  String get whisperAxisSize => 'Размер';

  @override
  String get whisperAxisQuality => 'Качество';

  @override
  String get whisperQualityFair => 'нормально';

  @override
  String get whisperQualityGood => 'хорошо';

  @override
  String get whisperQualityExcellent => 'отлично';

  @override
  String get whisperLegendMissing => 'не скачана';

  @override
  String get whisperLegendInstalled => 'скачана';

  @override
  String get whisperLegendSelected => 'выбрана';

  @override
  String get whisperLegendDownloading => 'скачивается';

  @override
  String get whisperNoTranslation => 'без перевода';

  @override
  String whisperHintDownload(String size) {
    return 'Нажмите, чтобы скачать ($size)';
  }

  @override
  String get whisperHintSelect => 'Нажмите, чтобы выбрать';

  @override
  String get whisperHintSelected => 'Выбрана для распознавания';

  @override
  String get whisperHintLocked => 'Модель можно сменить, когда озвучка остановлена';

  @override
  String whisperDownloadProgress(int percent, String done, String total) {
    return '$percent% · $done из $total';
  }

  @override
  String get modelWhisperTranscribeOnly =>
      'Не переводит речь: подойдёт, только если оригинал уже на английском.';

  @override
  String get recognitionNeedsEnglish =>
      'Выбранная модель не переводит речь, а язык оригинала указан не английский.';

  @override
  String modelTranslationNote(String size) {
    return 'Локальный переводчик Helsinki-NLP/Marian, $size.';
  }

  @override
  String modelTranslationTitle(String language) {
    return 'Английский → $language';
  }

  @override
  String modelVoiceTitle(String language, String engine, String version) {
    return '$language — $engine $version';
  }

  @override
  String modelVoiceNote(String language) {
    return '$language речь, 24 kHz.';
  }

  @override
  String get modelVoiceNoteRu => 'Русская речь под Apache 2.0; голоса female_1, male_0 и male_1.';

  @override
  String get language_ar => 'Арабский';

  @override
  String get language_cs => 'Чешский';

  @override
  String get language_de => 'Немецкий';

  @override
  String get language_en => 'Английский';

  @override
  String get language_es => 'Испанский';

  @override
  String get language_fr => 'Французский';

  @override
  String get language_it => 'Итальянский';

  @override
  String get language_ja => 'Японский';

  @override
  String get language_ko => 'Корейский';

  @override
  String get language_nl => 'Нидерландский';

  @override
  String get language_pl => 'Польский';

  @override
  String get language_pt => 'Португальский';

  @override
  String get language_ru => 'Русский';

  @override
  String get language_sv => 'Шведский';

  @override
  String get language_tr => 'Турецкий';

  @override
  String get language_uk => 'Украинский';

  @override
  String get language_zh => 'Китайский';

  @override
  String get voiceName_en => 'Английский голос';

  @override
  String get voiceName_ru => 'Русский голос';

  @override
  String get voiceName_de => 'Немецкий голос';

  @override
  String get voiceName_es => 'Испанский голос';

  @override
  String get voiceName_fr => 'Французский голос';

  @override
  String get voiceName_uk => 'Украинский голос';

  @override
  String get voiceSpeech_en => 'Английская';

  @override
  String get voiceSpeech_de => 'Немецкая';

  @override
  String get voiceSpeech_es => 'Испанская';

  @override
  String get voiceSpeech_fr => 'Французская';

  @override
  String get voiceSpeech_uk => 'Украинская';

  @override
  String failureWhisperMissing(String detail) {
    return 'Не найден whisper-cli.exe: $detail. Установите LoreDub через setup или подготовьте runtime командой scripts/prepare_windows_runtime.ps1.';
  }

  @override
  String failureWhisperModelMissing(String detail) {
    return 'Не найдена модель Whisper: $detail. Установите её на вкладке «Модели».';
  }

  @override
  String failureWhisperFailed(String detail) {
    return 'whisper.cpp: $detail';
  }

  @override
  String failurePythonMissing(String detail) {
    return 'Не найден Python: $detail. Установите LoreDub через setup или подготовьте runtime командой scripts/prepare_windows_runtime.ps1.';
  }

  @override
  String get failurePythonStoreAlias =>
      'В PATH найден только ярлык Microsoft Store вместо Python. Он не запускает интерпретатор. Выберите встроенный runtime или укажите полный путь к python.exe с установленными torch, transformers и ctranslate2.';

  @override
  String get failurePythonSearchEmpty =>
      'Python не найден в PATH и в стандартных каталогах установки. Укажите путь к python.exe вручную или используйте встроенный runtime.';

  @override
  String failurePythonSearchNoDependencies(String detail) {
    return 'Не найден Python с torch, transformers и ctranslate2. Проверено: $detail.';
  }

  @override
  String failurePythonSearchFailed(String detail) {
    return 'Не удалось найти Python: $detail';
  }

  @override
  String pythonCandidateWithoutDependencies(String path, String version) {
    return '$path (Python $version, нет torch/transformers/ctranslate2)';
  }

  @override
  String pythonCandidateUnusable(String path) {
    return '$path (не запускается)';
  }

  @override
  String failureWorkerExited(int code, String detail) {
    return 'Обработчик реплик завершился с кодом $code: $detail';
  }

  @override
  String failureWorkerExitedSilently(int code) {
    return 'Обработчик реплик завершился с кодом $code без вывода. Проверьте установку torch, transformers и ctranslate2 в выбранном Python.';
  }

  @override
  String failureWorkerTimeout(String detail) {
    return 'Обработчик реплик не ответил за 2 минуты. Последний вывод: $detail';
  }

  @override
  String get failureWorkerTimeoutSilent =>
      'Обработчик реплик не ответил за 2 минуты. Вывода процесса нет.';

  @override
  String failureWorkerStartTimeout(String detail) {
    return 'Обработчик реплик не запустился за 5 минут. Последний вывод: $detail';
  }

  @override
  String get failureWorkerStartTimeoutSilent =>
      'Обработчик реплик не запустился за 5 минут. Вывода процесса нет.';

  @override
  String get failureWorkerNotRunning => 'Обработчик реплик не запущен';

  @override
  String get failureAudioNotDecoded => 'Windows не смог прочитать ни один из этих файлов как звук';

  @override
  String failureWorkerFailed(String detail) {
    return 'Не удалось обработать реплику. $detail';
  }

  @override
  String get failurePipelineStopped => 'Перевод остановлен';

  @override
  String get failureWindowsOnly => 'Локальный pipeline доступен только в Windows';

  @override
  String get failureExplorerUnsupported => 'Открытие каталога поддерживается только в Windows';

  @override
  String failureDownloadRejected(String detail) {
    return 'Сервер вернул $detail';
  }

  @override
  String failureDownloadStalled(String detail) {
    return 'Загрузка $detail встала: данные перестали приходить и после нескольких переподключений. Нажмите «Скачать» ещё раз — уже скачанное сохранится.';
  }

  @override
  String failureVerificationFailed(String detail) {
    return 'Проверка $detail не пройдена';
  }

  @override
  String get failureSocksLookupFailed => 'Не удалось определить адрес SOCKS5 proxy';

  @override
  String get failureProxyFormat =>
      'Укажите proxy в формате http://host:port или socks5://host:port';

  @override
  String get failureProxyPort => 'Порт proxy должен быть от 1 до 65535';

  @override
  String failureModelRemoveFailed(String detail) {
    return 'Не удалось удалить модель: $detail';
  }

  @override
  String get modelRemove => 'Удалить';

  @override
  String get modelRemoveInUse => 'Выбранную модель нельзя удалить, пока идёт озвучка';

  @override
  String get modelRemoveTitle => 'Удалить модель?';

  @override
  String modelRemoveMessage(String name, String size) {
    return '$name ($size) будет удалена с диска. Скачать её заново можно в любой момент.';
  }

  @override
  String get modelRemoveConfirm => 'Удалить';

  @override
  String get modelRemoveCancel => 'Оставить';

  @override
  String failureVoiceBankClearFailed(String detail) {
    return 'Не удалось очистить банк голосов: $detail';
  }

  @override
  String failureInitializationFailed(String detail) {
    return 'Не удалось инициализировать приложение: $detail';
  }

  @override
  String failureNativeCallFailed(String detail) {
    return 'Библиотека LoreDub ответила ошибкой: $detail';
  }

  @override
  String failureCaptureFailed(String detail) {
    return 'Захват прервался: $detail';
  }

  @override
  String get settingsComputeDevice => 'Вычислительное устройство';

  @override
  String get computeDeviceNote =>
      '«Автоматически» само определяет видеокарту. Каждую модель можно перевести на другое устройство отдельно.';

  @override
  String get computeDeviceAuto => 'Автоматически';

  @override
  String get computeDeviceGpu => 'GPU';

  @override
  String get computeDeviceCpu => 'CPU';

  @override
  String get computeStageRecognition => 'Whisper';

  @override
  String get computeStageTranslation => 'Перевод';

  @override
  String get computeStageSpeech => 'Озвучка';

  @override
  String get computeStageVoiceConversion => 'OpenVoice';

  @override
  String get computeBackendCuda => 'CUDA';

  @override
  String get computeBackendVulkan => 'Vulkan';

  @override
  String get computeBackendCpu => 'CPU';

  @override
  String computeAdapterDetected(String name) {
    return 'Видеокарта: $name';
  }

  @override
  String get computeNoAdapter => 'Подходящая видеокарта не найдена — всё считается на процессоре';

  @override
  String get computeBackendUnsupported => 'Не поддерживается этой моделью';

  @override
  String get computeBackendNoHardware => 'Нет подходящей видеокарты или драйвера';

  @override
  String get computeBackendNotShipped =>
      'Этой сборки нет в вашей копии: сборка Whisper с Vulkan входит в установщик, только если её удалось собрать';

  @override
  String computeRuntimeMissing(String size) {
    return 'Нужен пакет $size';
  }

  @override
  String get computeRuntimeDownload => 'Скачать';

  @override
  String get computeRuntimeRemove => 'Удалить';

  @override
  String get computeRuntimeRemoveTitle => 'Точно удалить?';

  @override
  String computeRuntimeRemoveMessage(String size) {
    return 'Пакет $size будет удалён с диска, и стадия вернётся на процессор. Скачать его заново можно в любой момент.';
  }

  @override
  String get computeRuntimeRemoveConfirm => 'Удалить полностью';

  @override
  String get computeRuntimeRemoveCancel => 'Оставить';

  @override
  String get computeRuntimeInstalling => 'Установка…';

  @override
  String get computeRuntimesTitle => 'ПАКЕТЫ ДЛЯ ВИДЕОКАРТЫ';

  @override
  String get runtimeWhisperCuda => 'CUDA · Whisper';

  @override
  String get runtimeTorchCuda => 'CUDA · перевод';

  @override
  String get runtimeServesWhisper => 'распознавание';

  @override
  String get runtimeServesTorch => 'GigaAM, перевод, озвучка, WeSpeaker и OpenVoice';

  @override
  String get runtimeHintInUse => 'Сейчас используется';

  @override
  String get runtimeHintIdle => 'Скачан, но сейчас ни одна стадия его не использует';

  @override
  String get runtimeRemoveLocked => 'Пакет можно удалить, когда озвучка остановлена';

  @override
  String computeRuntimeDownloading(String size) {
    return 'Пакет $size скачивается — пауза и отмена на его плитке ниже';
  }

  @override
  String get computeCellHintDownload => 'Нажмите, чтобы скачать';

  @override
  String get computeCellSelect => 'Нажмите, чтобы считать эту стадию здесь';

  @override
  String get computeCellSelected => 'Стадия считается здесь';

  @override
  String get computeCellLocked => 'Устройство можно сменить, когда озвучка остановлена';

  @override
  String get computeSpeechNote =>
      'Готовность CUDA зависит от драйвера и пакетов ускорения. На схеме во время работы показано устройство каждого этапа. Vulkan поддерживается только в Whisper.';

  @override
  String failureRuntimeIncomplete(String detail) {
    return 'В скачанном пакете нет $detail';
  }

  @override
  String failureRuntimeInstallFailed(String detail) {
    return 'Не удалось установить GPU-рантайм: $detail';
  }

  @override
  String updateCurrent(String version) {
    return 'Версия $version';
  }

  @override
  String get updateChecking => 'Проверяю обновления…';

  @override
  String get updateUpToDate => 'Установлена последняя версия';

  @override
  String get updateCheckAgain => 'Проверить обновления';

  @override
  String updateOpenRelease(String version) {
    return 'Открыть страницу версии $version';
  }

  @override
  String get updateFailed => 'Не удалось проверить обновления';

  @override
  String get updateAvailableTitle => 'Вышла новая версия LoreDub';

  @override
  String updateFromTo(String current, String latest) {
    return 'Текущая версия v$current → v$latest';
  }

  @override
  String get updateInstallHint => 'Нажмите, чтобы скачать и установить обновление';

  @override
  String get updateDownloading => 'Скачиваю обновление…';

  @override
  String get updateInstalled => 'Обновлено';

  @override
  String get updateRestart => 'Перезапустить';

  @override
  String get updateRestartHint =>
      'LoreDub закроется, за несколько секунд установит новую версию и откроется снова';

  @override
  String failureUpdateInstallFailed(String detail) {
    return 'Не удалось установить обновление: $detail';
  }

  @override
  String updateAvailableBody(String version) {
    return 'Доступна версия $version. Нажмите на строку с версиями внизу слева, чтобы обновиться.';
  }

  @override
  String failureUpdateCheckFailed(String detail) {
    return 'Не удалось проверить обновления: $detail';
  }

  @override
  String get failureUnknown => 'Неизвестная ошибка';

  @override
  String get stagePython => 'Запуск Python';

  @override
  String get stageTorch => 'Загрузка PyTorch';

  @override
  String get stageTransformers => 'Загрузка Transformers';

  @override
  String get stageTranslator => 'Загрузка переводчика';

  @override
  String get stageSpeech => 'Загрузка синтеза речи';

  @override
  String get stageCapture => 'Запуск захвата';

  @override
  String get titlePipeline => 'Схема конвейера';

  @override
  String get pipelineGraphHint =>
      'Тяните от кружка к кружку, чтобы проложить путь. Колесо мыши — масштаб, пустое место — перетащить холст. <kbd>Shift</kbd> с нажатием выбирает несколько нод, <kbd>Ctrl</kbd> с протяжкой — область; выбранные ноды двигаются вместе.';

  @override
  String failurePipelinesSaveFailed(String detail) {
    return 'Не удалось сохранить схемы: $detail';
  }

  @override
  String failurePipelinesExportFailed(String detail) {
    return 'Не удалось выгрузить схему: $detail';
  }

  @override
  String failurePipelinesImportFailed(String detail) {
    return 'В файле «$detail» нет схемы LoreDub.';
  }

  @override
  String get pipelineSchemes => 'Сохранённые схемы';

  @override
  String get pipelineSaveScheme => 'Сохранить схему';

  @override
  String get pipelineSchemeName => 'Название схемы';

  @override
  String get pipelineSchemeNew => 'Новая схема';

  @override
  String get pipelineSchemesEmpty =>
      'Сохранённых схем пока нет. «Сохранить схему» запомнит нынешнюю — маршрут, расположение нод и расстановку персонажей, — чтобы к ней можно было вернуться.';

  @override
  String get pipelineSchemeApply => 'Загрузить схему';

  @override
  String get pipelineSchemeExport => 'Выгрузить схему в файл';

  @override
  String get pipelineSchemeImport => 'Загрузить схему из файла';

  @override
  String get pipelineSchemeDelete => 'Удалить схему';

  @override
  String get pipelineSchemeReplace => 'Перезаписать';

  @override
  String get pipelineSchemeRename => 'Переименовать';

  @override
  String get pipelineSchemeCancel => 'Отмена';

  @override
  String get pipelineSchemeAudio => 'Маршрут собран';

  @override
  String get pipelineSchemeUnrouted => 'Без входа';

  @override
  String pipelineSchemeCast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count персонажей',
      few: '$count персонажа',
      one: '$count персонаж',
    );
    return '$_temp0';
  }

  @override
  String get pipelineResetLayout => 'Разложить заново';

  @override
  String get pipelineUndo => 'Отменить';

  @override
  String get pipelineRedo => 'Вернуть';

  @override
  String get pipelineAddCharacter => 'Добавить персонажа на схему';

  @override
  String get pipelineNoCharacters => 'Персонажей пока нет — запишите их на экране «Персонажи»';

  @override
  String get pipelineSelected => 'Выбрано';

  @override
  String get pipelineCloseInspector => 'Закрыть панель';

  @override
  String get pipelineRemoveNode => 'Убрать со схемы';

  @override
  String get pipelineCutLink => 'Вернуть свой голос';

  @override
  String get pipelineCutRoute => 'Отсоединить оригинальный поток';

  @override
  String get pipelineCutCast => 'Убрать персонажей из сведения';

  @override
  String get pipelineCutHeard => 'Не слышать этого персонажа в игре';

  @override
  String get pipelineCutTranslation => 'Убрать перевод из линии: озвучка пойдёт на английском';

  @override
  String get pipelineCutTranslationBack => 'Вернуть перевод в линию';

  @override
  String get pipelineNodeSource => 'Оригинальный поток';

  @override
  String get pipelineNodeRecognition => 'Whisper';

  @override
  String get pipelineNodeTranslation => 'Перевод';

  @override
  String get pipelineNoTranslation => 'Переводить нечего';

  @override
  String get pipelineNodeVoice => 'Реплики';

  @override
  String get pipelineNodeOutput => 'Поток';

  @override
  String get pipelineNodeOpen => 'Открыть настройки узла';

  @override
  String get pipelineSocketLinked => 'подключено';

  @override
  String get pipelineSocketFree => 'свободно';

  @override
  String get pipelineLinkFrom => 'Потянуть связь отсюда';

  @override
  String get pipelineLinkTo => 'Присоединить связь сюда';

  @override
  String get pipelineLinkDrop => 'Отпустить связь';

  @override
  String pipelineSocketLabel(String node, String socket) {
    return '$node: $socket';
  }

  @override
  String get pipelineSocketGameAudio => 'Звук';

  @override
  String get pipelineSocketSpeech => 'Речь';

  @override
  String get pipelineSocketText => 'Текст';

  @override
  String get pipelineSocketAudio => 'Аудио';

  @override
  String get pipelineSocketCast => 'Персонажи';

  @override
  String get pipelineSocketCharacter => 'Персонаж';

  @override
  String get pipelineSocketVoice => 'Голос';

  @override
  String get pipelineUnrouted => 'не подключено';

  @override
  String get pipelineNoProcess => 'Игра не выбрана';

  @override
  String get pipelineNoModel => 'Модель не выбрана';

  @override
  String get pipelineOutputDefault => 'Устройство по умолчанию';

  @override
  String get pipelineMixOverlapping => 'внахлёст';

  @override
  String get pipelineMixInTurn => 'по очереди';

  @override
  String pipelineReadBy(String name) {
    return 'Голосом «$name»';
  }

  @override
  String get pipelineChained =>
      'Этот голос сам отдан другому: замена идёт на один шаг и дальше не передаётся.';

  @override
  String get pipelineCharacterNeedsOriginal => 'нужен голос оригинала';

  @override
  String get pipelineLockedNote => 'Сессия запущена: маршрут и модели закреплены до остановки.';

  @override
  String get pipelineModelLabel => 'Модель распознавания';

  @override
  String get pipelineRefusalSignal => 'Сюда идёт другой сигнал.';

  @override
  String get pipelineRefusalDirection => 'Связь идёт от выхода ко входу.';

  @override
  String get pipelineRefusalSameNode => 'Нода не соединяется сама с собой.';

  @override
  String get pipelineRefusalUnsupported => 'Такого маршрута у движка нет.';

  @override
  String get pipelineRefusalLoop => 'Тогда персонажи озвучивали бы друг друга.';

  @override
  String get pipelineRefusalLocked => 'Пока идёт сессия, маршрут менять нельзя.';

  @override
  String get pipelineRefusalTranslatorMissing => 'Сначала скачайте язык с переводчиком.';

  @override
  String failurePipelineLayoutSaveFailed(String detail) {
    return 'Не удалось сохранить схему: $detail';
  }

  @override
  String get pipelineNodeMix => 'Сведение';

  @override
  String pipelineMixVoices(int count) {
    return 'До $count голосов сразу';
  }

  @override
  String get pipelineMixOneVoice => 'Один голос за раз';

  @override
  String pipelineMixNote(int count) {
    return 'Через сведение проходит всё, что озвучено, — и общий голос, и реплики персонажей. Одновременно звучит не больше $count голосов, а один персонаж никогда не перебивает сам себя.';
  }

  @override
  String pipelineOutputOriginal(int percent) {
    return 'оригинал $percent%';
  }

  @override
  String get pipelineOutputNote => 'Озвучка уходит на устройство вывода Windows по умолчанию.';

  @override
  String get pipelineNodeGlossary => 'Словарь';

  @override
  String pipelineGlossaryNamed(String name) {
    return 'Словарь «$name»';
  }

  @override
  String get pipelineAddGlossary => 'Добавить словарь на схему';

  @override
  String get pipelineNoGlossaryPacks =>
      'Пакетов словаря пока нет — соберите их на экране «Словарь»';

  @override
  String get pipelineGlossaryNoPack => 'Пакет не выбран';

  @override
  String pipelineGlossaryNotePhrases(int count) {
    return 'фразы · $count';
  }

  @override
  String pipelineGlossaryNoteWords(int count) {
    return 'слова · $count';
  }

  @override
  String pipelineGlossaryNoteNamesWords(int count) {
    return 'имена и слова · $count';
  }

  @override
  String get pipelineGlossaryNoteNothing => 'ничего не сверяет';

  @override
  String get pipelineGlossaryPackLabel => 'Пакет';

  @override
  String get pipelineGlossaryPhrasesNote =>
      'Стоит до «Перевода»: реплика целиком сверяется с распознанным английским, и фразы пакета звучат вашим переводом вместо ответа модели. Имена и слова пакета сверяются с готовым переводом — для них поставьте ноду этого пакета после «Перевода».';

  @override
  String get pipelineGlossaryNamesWordsNote =>
      'Стоит после «Перевода»: поправляет в готовом переводе имена, которые переводчик оставил латиницей, и слова целиком. Фразы пакета сверяются с английским до перевода — для них поставьте ноду этого пакета перед «Переводом».';

  @override
  String get pipelineGlossaryWordsNote =>
      'Переводить нечего: Whisper отдаёт английский, и озвучка читает его как есть. Нода поправляет в нём слова пакета; фразы и имена работают только при переводе.';

  @override
  String get pipelineGlossaryAsideNote =>
      'Стоит после «Перевода», а перевод сейчас в стороне — озвучка идёт на английском. Пока он не вернётся в линию, нода ничего не сверяет.';

  @override
  String get pipelineGlossaryOutNote =>
      'Нода не стоит в линии текста и ничего не сверяет. Протяните в её «Текст» линию от Whisper, «Перевода» или другого словаря — или из её «Текста» в «Перевод», «Реплики» или другой словарь. Поставленный в линию, словарь включается.';

  @override
  String get pipelineGlossaryActive => 'Активен';

  @override
  String get pipelineGlossaryInactive => 'не активен';

  @override
  String get pipelineGlossaryNotePassing => 'текст идёт мимо';

  @override
  String get pipelineGlossaryInactiveNote =>
      'Словарь не активен: текст проходит через него как пришёл, а нода остаётся на своём месте в линии. Это тот же переключатель «Активен», что у пакета на экране «Словарь».';

  @override
  String get pipelineVoiceNoGlossary =>
      'Ни один словарь на схеме не активен, поэтому реплики не сверяются со словарём.';

  @override
  String get pipelineCutGlossary => 'Убрать словарь из линии';

  @override
  String get pipelineRefusalOutOfLine => 'Сначала поставьте в линию текста один из двух словарей.';

  @override
  String get pipelineVoiceWholeGlossary =>
      'Ни один пакет словаря не включён, поэтому реплики сверяются со всем, что записано на экране «Словарь».';

  @override
  String get pipelineNodeScreen => 'Экран';

  @override
  String get pipelineNodeDetection => 'Определение персонажа';

  @override
  String pipelineScreenOcr(String language) {
    return 'Windows OCR · $language';
  }

  @override
  String get pipelineNoConverter => 'Нужен конвертер голоса';

  @override
  String get pipelineCharacterNeedsDetection => 'нужно определение персонажа';

  @override
  String get pipelineScreenNodeNote =>
      'Текст берётся с экрана: из рамки субтитров, пока она читается, и из области, выделенной клавишей. На каком он языке, говорит линия из «Текста»: через «Перевод» идёт английский, а мимо него — текст на языке озвучки, который читается как есть.';

  @override
  String get pipelineScreenSourceNote =>
      'Звук этой игры слушает «Определение персонажа» — только чтобы узнать, кто говорит: речь при этом не распознаётся.';

  @override
  String get pipelineScreenVoiceNote =>
      'Реплики с экрана читаются этим голосом. С «Определением персонажа» поверх него ложится тембр того, кто говорил, когда реплика появилась.';

  @override
  String get pipelineScreenMixNote =>
      'Текст с экрана читается по одной реплике, поэтому голоса здесь не накладываются друг на друга.';

  @override
  String get pipelineScreenGlossaryPhrasesNote =>
      'Стоит до «Перевода»: реплика целиком сверяется с английским текстом с экрана, и фразы пакета звучат вашим переводом вместо ответа модели. Имена и слова пакета сверяются с готовым переводом — для них поставьте ноду этого пакета после «Перевода».';

  @override
  String get pipelineScreenGlossaryWordsNote =>
      'Переводить нечего: текст с экрана уже на языке озвучки и читается как есть. Нода поправляет в нём слова пакета; фразы и имена работают только при переводе.';

  @override
  String get pipelineScreenGlossaryAsideNote =>
      'Стоит после «Перевода», а перевод сейчас в стороне — текст с экрана читается как есть. Пока перевод не вернётся в линию, нода ничего не сверяет.';

  @override
  String get pipelineScreenGlossaryOutNote =>
      'Нода не стоит в линии текста и ничего не сверяет. Протяните в её «Текст» линию от «Экрана», «Перевода» или другого словаря — или из её «Текста» в «Перевод», «Реплики» или другой словарь. Поставленный в линию, словарь включается.';

  @override
  String get pipelineRefusalConverterMissing =>
      'Сначала скачайте конвертер голоса на экране «Модели».';

  @override
  String get pipelineCutVoices => 'Не определять голоса персонажей';

  @override
  String get pipelineCutScreenTranslation => 'Читать текст с экрана без перевода';

  @override
  String get pipelineSchemeVoices => 'С голосами персонажей';

  @override
  String get pipelineSchemeNoVoices => 'Без голосов персонажей';
}
