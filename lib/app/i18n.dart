// MODIFIED BY HAND - BEWARE!
// TODO rework/redesign usage of translations
// ignore_for_file: public_member_api_docs, prefer_single_quotes, avoid_escaping_inner_quotes, prefer_const_constructors, sort_constructors_first, always_specify_types

import 'dart:async';

import 'package:csv/csv.dart';
import 'package:csv/csv_settings_autodetection.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

class I18n {
  String get addFirstSlideTitle => _getText("addFirstSlideTitle");

  String get addFirstSlideContent => _getText("addFirstSlideContent");

  String get addSlideTitle => _getText("addSlideTitle");

  String get addPersonaScreenTitle => _getText("addPersonaScreenTitle");

  String get addPersonaScreenSubtitle => _getText("addPersonaScreenSubtitle");

  String get appSettingsHelp => _getText("appSettingsHelp");

  String get appSettingsAbout => _getText("appSettingsAbout");

  String get appSettingsReloadMessage => _getText("appSettingsReloadMessage");

  String get appSettingsFeedbackTitle => _getText("appSettingsFeedbackTitle");

  String get appSettingsCopyrightTitle => _getText("appSettingsCopyrightTitle");

  String get appSettingsLicensesTitle => _getText("appSettingsLicensesTitle");

  String get briefing => _getText("briefing");

  String get briefingWordSingular => _getText("briefingWordSingular");

  String get briefingWordPlural => _getText("briefingWordPlural");

  String get briefingDeleteTitle => _getText("briefingDeleteTitle");

  String get briefingDeleteDialogContentText =>
      _getText("briefingDeleteDialogContentText");

  String get briefingDeleteDialogTitle => _getText("briefingDeleteDialogTitle");

  String get briefingDeleteDialogPositiveButtonText =>
      _getText("briefingDeleteDialogPositiveButtonText");

  String get briefingEmailTitle => _getText("briefingEmailTitle");

  String get briefingEmailSubject => _getText("briefingEmailSubject");

  String get briefingEmailBody => _getText("briefingEmailBody");

  String get briefingEmailNoMailerFound =>
      _getText("briefingEmailNoMailerFound");

  String get briefingLastEdit => _getText("briefingLastEdit");

  String get briefingNewNameTitle => _getText("briefingNewNameTitle");

  String get briefingNewNameHint => _getText("briefingNewNameHint");

  String get briefingOptionsTitle => _getText("briefingOptionsTitle");

  String get briefingRename => _getText("briefingRename");

  String get briefingGeneratePdfTitle => _getText("briefingGeneratePdfTitle");

  String get briefingGeneratePdfContent =>
      _getText("briefingGeneratePdfContent");

  String get briefingRenameDialogPositiveButtonText =>
      _getText("briefingRenameDialogPositiveButtonText");

  String get briefingDialogNegativeButtonText =>
      _getText("briefingDialogNegativeButtonText");

  String get briefingCreateDialogPositiveButtonText =>
      _getText("briefingCreateDialogPositiveButtonText");

  String get briefingStarted => _getText("briefingStarted");

  String get businessIdeaSlideDefaultName =>
      _getText("businessIdeaSlideDefaultName");

  String get businessIdeaSlideEditHint => _getText("businessIdeaSlideEditHint");

  String get businessIdeaSlideDescriptionHint =>
      _getText("businessIdeaSlideDescriptionHint");

  String get buttonTextCancel => _getText("buttonTextCancel");

  String get buttonTextEdit => _getText("buttonTextEdit");

  String get buttonTextImport => _getText("buttonTextImport");

  String get buttonTextOk => _getText("buttonTextOk");

  String get buttonTextUndo => _getText("buttonTextUndo");

  String get cardinality0 => _getText("cardinality0");

  String get cardinality1 => _getText("cardinality1");

  String get cardinality2 => _getText("cardinality2");

  String get cardinality3 => _getText("cardinality3");

  String get cardinality4 => _getText("cardinality4");

  String get cardinality5 => _getText("cardinality5");

  String get cardinality6 => _getText("cardinality6");

  String get cardinality7 => _getText("cardinality7");

  String get cardinality8 => _getText("cardinality8");

  String get cardinality9 => _getText("cardinality9");

  String get cardinality10 => _getText("cardinality10");

  String get chartEntryTableTopLeftLabel =>
      _getText("chartEntryTableTopLeftLabel");

  String get chartSlideDefaultName => _getText("chartSlideDefaultName");

  String get chartSlideSeriesLabelHint => _getText("chartSlideSeriesLabelHint");

  String get chartSlideXLabelHint => _getText("chartSlideXLabelHint");

  String get chartSlideValueHint => _getText("chartSlideValueHint");

  String get chartSlideEditHint => _getText("chartSlideEditHint");

  String get checklistSlideDefaultName => _getText("checklistSlideDefaultName");

  String get checklistSlideEditHint => _getText("checklistSlideEditHint");

  String get checklistSlideHintText => _getText("checklistSlideHintText");

  String get defaultSlideContent => _getText("defaultSlideContent");

  String get defaultSlideContentHint => _getText("defaultSlideContentHint");

  String get defaultTextSlideContentHint => _getText("defaultTextSlideContentHint");

  String get donutEntryTableTopLeftLabel =>
      _getText("donutEntryTableTopLeftLabel");

  String get donutEntryTableSeriesLabel =>
      _getText("donutEntryTableSeriesLabel");

  String get donutSlideXLabelHint => _getText("donutSlideXLabelHint");

  String get donutSlideValueHint => _getText("donutSlideValueHint");

  String get donutSlideDefaultName => _getText("donutSlideDefaultName");

  String get donutSlideEditHint => _getText("donutSlideEditHint");

  String get editScreenDiscardButtonText =>
      _getText("editScreenDiscardButtonText");

  String get editScreenSaveButtonText => _getText("editScreenSaveButtonText");

  String get entryTableSeriesLabelHint => _getText("entryTableSeriesLabelHint");

  String get entryTableValueHint => _getText("entryTableValueHint");

  String get entryTableXLabelHint => _getText("entryTableXLabelHint");

  String get funnelEntryTableStartingPointTitleLabel =>
      _getText("funnelEntryTableStartingPointTitleLabel");

  String get funnelEntryTableStartingPointValueLabel =>
      _getText("funnelEntryTableStartingPointValueLabel");

  String get funnelEntryTableStepsTitleLabel =>
      _getText("funnelEntryTableStepsTitleLabel");

  String get funnelEntryTableStepsValueLabel =>
      _getText("funnelEntryTableStepsValueLabel");

  String get funnelSlideDefaultName => _getText("funnelSlideDefaultName");

  String get funnelSlideEditHint => _getText("funnelSlideEditHint");

  String get funnelSlideStartingPointTitleHint =>
      _getText("funnelSlideStartingPointTitleHint");

  String get funnelSlideStartingPointValueHint =>
      _getText("funnelSlideStartingPointValueHint");

  String get funnelSlideStepsTitleHint => _getText("funnelSlideStepsTitleHint");

  String get funnelSlideStepsValueHint => _getText("funnelSlideStepsValueHint");

  String get funnelSlideStepMoreThan20TitleHint =>
      _getText("funnelSlideStepMoreThan20TitleHint");

  String get imageDescriptionHint => _getText("imageDescriptionHint");

  String get imagesSlideDefaultName => _getText("imagesSlideDefaultName");

  String get imagesSlideEditHint => _getText("imagesSlideEditHint");

  String get imagesSlideTapToCycleHint => _getText("imagesSlideTapToCycleHint");

  String get importBriefingDialogTitle => _getText("importBriefingDialogTitle");

  String get importBriefingMessagePart1 =>
      _getText("importBriefingMessagePart1");

  String get importBriefingMessagePart2 =>
      _getText("importBriefingMessagePart2");

  String get importBriefingMessagePart3 =>
      _getText("importBriefingMessagePart3");

  String get importBriefingError => _getText("importBriefingError");

  String get briefingHelpTitle => _getText("briefingHelpTitle");

  String get journeySlideDefaultName => _getText("journeySlideDefaultName");

  String get journeySlideEditHint => _getText("journeySlideEditHint");

  String get journeySlideDefaultQuestion =>
      _getText("journeySlideDefaultQuestion");

  String get journeySlideDefaultAnswer => _getText("journeySlideDefaultAnswer");

  String get keyboardDoneButtonText => _getText("keyboardDoneButtonText");

  String get manageSlides => _getText("manageSlides");

  String get manageSlidesHint => _getText("manageSlidesHint");

  String get mvpSlideDefaultName => _getText("mvpSlideDefaultName");

  String get mvpSlideEditHint => _getText("mvpSlideEditHint");

  String get mvpSlideMustHaveLabel => _getText("mvpSlideMustHaveLabel");

  String get mvpSlideNiceToHaveLabel => _getText("mvpSlideNiceToHaveLabel");

  String get mvpSlideHintText => _getText("mvpSlideHintText");

  String get personasSlideDefaultName => _getText("personasSlideDefaultName");

  String get personasSlideEditHint => _getText("personasSlideEditHint");

  String get personaNameHint => _getText("personaNameHint");

  String get personaStoryHint => _getText("personaStoryHint");

  String get pdfNotesHeader => _getText("pdfNotesHeader");

  String get settingsShareBriefingTitle =>
      _getText("settingsShareBriefingTitle");

  String get settingsShareBriefingErrorMessage =>
      _getText("settingsShareBriefingErrorMessage");

  String get settingsGeneratePdfTitle => _getText("settingsGeneratePdfTitle");

  String get slideWordSingular => _getText("slideWordSingular");

  String get slideWordPlural => _getText("slideWordPlural");

  String get slideWordNoSlides => _getText("slideWordNoSlides");

  String get slideDeletedMessage => _getText("slideDeletedMessage");

  String get swotSlideDefaultName => _getText("swotSlideDefaultName");

  String get swotSlideEditHint => _getText("swotSlideEditHint");

  String get textSlideDefaultName => _getText("textSlideDefaultName");

  String get textSlideEditHint => _getText("textSlideEditHint");

  String get tableSlideDefaultName => _getText("tableSlideDefaultName");

  String get tableSlideEditHint => _getText("tableSlideEditHint");

  String get timelineSlideDefaultName => _getText("timelineSlideDefaultName");

  String get timelideSlideEditHint => _getText("timelideSlideEditHint");

  static late Map<String, String> _localizedValues;

  I18n(Locale locale) : _locale = locale {
    _localizedValues = {};
  }

  final Locale _locale;

  static I18n of(BuildContext context) =>
      Localizations.of<I18n>(context, I18n)!;

  String _getText(String key) => _localizedValues[key] ?? '** $key not found';

  Locale get currentLocale => _locale;

  String get currentLanguage => _locale.languageCode;

  static Future<I18n> load(Locale locale) async {
    final translations = I18n(locale);
    // _localizedValues = _allValues[locale.toString()]!;
    final csv = await rootBundle.loadString('assets/i18n/i18n_table.csv');
    var d = FirstOccurrenceSettingsDetector(eols: ['\r\n', '\n']);
    final rows = CsvToListConverter(csvSettingsDetector: d).convert(csv);
    if (rows.length > 1) {
      for (var i = 1; i < rows.length; i++) {
        final row = rows[i];
        _localizedValues[row[0]] = (row[1] as String).replaceAll('\\n', '\n');
      }
    }
    return translations;
  }
}

class I18nDelegate extends LocalizationsDelegate<I18n> {
  const I18nDelegate();

  static final Set<Locale> supportedLocals = {
    Locale('en'),
  };

  @override
  bool isSupported(Locale locale) => supportedLocals.contains(locale);

  @override
  Future<I18n> load(Locale locale) => I18n.load(locale);

  @override
  bool shouldReload(I18nDelegate old) => false;
}
