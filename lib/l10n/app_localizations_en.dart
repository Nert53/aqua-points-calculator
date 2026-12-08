// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get calculate => 'Calculate';

  @override
  String get calculator => 'Calculator';

  @override
  String get records => 'Records';

  @override
  String get settings => 'Settings';

  @override
  String get length => 'Length';

  @override
  String get stroke => 'Stroke';

  @override
  String get splits => 'Splits';

  @override
  String get discipline => 'Discipline';

  @override
  String get limits => 'Limits';

  @override
  String get limitsText =>
      '**1) Olympics and Worlds**: Limits are taken from the World Aquatics. For some countries may be harder. Qualification for swimming is from 1 March 2027 to 18 June 2028 (include). B limits are determined by adding 1 % to the A time. Limits for 50s (except freestyle) are only valid for swimmers already qualified in any other event. Direct qualification for 50s is done through Swimming World Cup. \n\n**2) Europeans and Universiade**: Limits are valid for Czech Aquatics and for any other federation it will be different. Czech limits are based on 16th or 8th place on the best of last 3 European Championships or one last Universiade.';

  @override
  String get tableBaseTimes => 'Table base times';

  @override
  String get failedToLoadData => 'Failed to load data.';

  @override
  String get men => 'Men';

  @override
  String get women => 'Women';

  @override
  String get mixed => 'Mixed';

  @override
  String get boys => 'Boys';

  @override
  String get girls => 'Girls';

  @override
  String get aquaPoints => 'Aqua Points';

  @override
  String get gender => 'Gender';

  @override
  String get course => 'Course';

  @override
  String get language => 'Language';

  @override
  String get colorTheme => 'Color theme';

  @override
  String get system => 'System';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get aboutApp => 'About the app';

  @override
  String get close => 'Close';

  @override
  String get lcm => 'LCM (50m)';

  @override
  String get scm => 'SCM (25m)';

  @override
  String get season => 'Season';

  @override
  String get min => 'min';

  @override
  String get sec => 'sec';

  @override
  String get hun => 'hun';

  @override
  String get freestyle => 'Freestyle';

  @override
  String get backstroke => 'Backstroke';

  @override
  String get butterfly => 'Butterfly';

  @override
  String get breaststroke => 'Breaststroke';

  @override
  String get medley => 'Medley';

  @override
  String get january => 'January';

  @override
  String get february => 'February';

  @override
  String get march => 'March';

  @override
  String get april => 'April';

  @override
  String get may => 'May';

  @override
  String get june => 'June';

  @override
  String get july => 'July';

  @override
  String get august => 'August';

  @override
  String get september => 'September';

  @override
  String get october => 'October';

  @override
  String get november => 'November';

  @override
  String get december => 'December';

  @override
  String get pointsSeason => 'Season for points';

  @override
  String get pointsSeasonText =>
      'Because some fedarations use older points tables for their own purposes, we have added the possibility to choose it. For the people unfamiliar with these terms, let us explain it. \n\nFor example the option of *season 24/25* means that the points are calculated according to tables released in 01. 09. 2024 (short course) or 01. 01. 2025 (long course). The tables are valid for one year from the release date.';

  @override
  String get disciplineNotExist => 'Selected discipline does not exist!';

  @override
  String get enterTimeWarn => 'Please enter time or Aqua Points to calculate!';

  @override
  String get splitsInfo =>
      'If you click on the world record tile, you will see the split times.';

  @override
  String get limitsInfo =>
      'Limits follow Czech Aquatics regulations. When two times are shown, they represent the A and B limit.';

  @override
  String get calcualteTooltip => 'Calculate Aqua Points from time.';

  @override
  String get clearTooltip => 'Clear time and points.';

  @override
  String get rateApp => 'Rate the app';

  @override
  String get newFeature => 'New Feature';

  @override
  String get newFeatureText =>
      'In the settings, you can enable junior mode, which displays the qualifying standards for junior events. It also displays junior records instead of adult world records.';

  @override
  String get gotIt => 'Got it';

  @override
  String get dontShowAgain => 'Don\'t show again';

  @override
  String get cityBudapest => 'Budapest';

  @override
  String get cityLosAngeles => 'Los Angeles';

  @override
  String get cityBeijing => 'Beijing';

  @override
  String get cityParis => 'Paris';

  @override
  String get cityLublin => 'Lublin';

  @override
  String get cityPrague => 'Prague';

  @override
  String get cityMunich => 'Munich';

  @override
  String get cityIstanbul => 'Istanbul';

  @override
  String get cityChungcheong => 'Chungcheong';

  @override
  String get cityLignano => 'Lignano';

  @override
  String get cityBjelovar => 'Bjelovar';

  @override
  String get cityOeiras => 'Oeiras';

  @override
  String get cityUnknown => 'Unknown';

  @override
  String get olympics => 'Olympics';

  @override
  String get juniorMode => 'Junior category mode';

  @override
  String get changelog => 'Changelog';

  @override
  String recordUpdated(String date) {
    return 'Records updated: $date';
  }

  @override
  String tablesUpdated(String date) {
    return 'Valid for season: winter $date';
  }
}
