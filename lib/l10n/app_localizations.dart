import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_cs.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_it.dart';
import 'app_localizations_pl.dart';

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
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('cs'),
    Locale('de'),
    Locale('en'),
    Locale('it'),
    Locale('pl')
  ];

  /// No description provided for @calculate.
  ///
  /// In en, this message translates to:
  /// **'Calculate'**
  String get calculate;

  /// No description provided for @calculator.
  ///
  /// In en, this message translates to:
  /// **'Calculator'**
  String get calculator;

  /// No description provided for @records.
  ///
  /// In en, this message translates to:
  /// **'Records'**
  String get records;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @length.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get length;

  /// No description provided for @stroke.
  ///
  /// In en, this message translates to:
  /// **'Stroke'**
  String get stroke;

  /// No description provided for @splits.
  ///
  /// In en, this message translates to:
  /// **'Splits'**
  String get splits;

  /// No description provided for @discipline.
  ///
  /// In en, this message translates to:
  /// **'Discipline'**
  String get discipline;

  /// No description provided for @limits.
  ///
  /// In en, this message translates to:
  /// **'Limits'**
  String get limits;

  /// No description provided for @limitsText.
  ///
  /// In en, this message translates to:
  /// **'**1) Olympics and Worlds**: Limits are taken from the World Aquatics. For some countries may be harder. Qualification for swimming is from 1 March 2027 to 18 June 2028 (include). B limits are determined by adding 1 % to the A time. Limits for 50s (except freestyle) are only valid for swimmers already qualified in any other event. Direct qualification for 50s is done through Swimming World Cup. \n\n**2) Europeans and Universiade**: Limits are valid for Czech Aquatics and for any other federation it will be different. Czech limits are based on 16th or 8th place on the best of last 3 European Championships or one last Universiade.'**
  String get limitsText;

  /// No description provided for @tableBaseTimes.
  ///
  /// In en, this message translates to:
  /// **'Table base times'**
  String get tableBaseTimes;

  /// No description provided for @failedToLoadData.
  ///
  /// In en, this message translates to:
  /// **'Failed to load data.'**
  String get failedToLoadData;

  /// No description provided for @men.
  ///
  /// In en, this message translates to:
  /// **'Men'**
  String get men;

  /// No description provided for @women.
  ///
  /// In en, this message translates to:
  /// **'Women'**
  String get women;

  /// No description provided for @mixed.
  ///
  /// In en, this message translates to:
  /// **'Mixed'**
  String get mixed;

  /// No description provided for @boys.
  ///
  /// In en, this message translates to:
  /// **'Boys'**
  String get boys;

  /// No description provided for @girls.
  ///
  /// In en, this message translates to:
  /// **'Girls'**
  String get girls;

  /// No description provided for @aquaPoints.
  ///
  /// In en, this message translates to:
  /// **'Aqua Points'**
  String get aquaPoints;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @course.
  ///
  /// In en, this message translates to:
  /// **'Course'**
  String get course;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @colorTheme.
  ///
  /// In en, this message translates to:
  /// **'Color theme'**
  String get colorTheme;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @aboutApp.
  ///
  /// In en, this message translates to:
  /// **'About the app'**
  String get aboutApp;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @lcm.
  ///
  /// In en, this message translates to:
  /// **'LCM (50m)'**
  String get lcm;

  /// No description provided for @scm.
  ///
  /// In en, this message translates to:
  /// **'SCM (25m)'**
  String get scm;

  /// No description provided for @season.
  ///
  /// In en, this message translates to:
  /// **'Season'**
  String get season;

  /// No description provided for @min.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get min;

  /// No description provided for @sec.
  ///
  /// In en, this message translates to:
  /// **'sec'**
  String get sec;

  /// No description provided for @hun.
  ///
  /// In en, this message translates to:
  /// **'hun'**
  String get hun;

  /// No description provided for @freestyle.
  ///
  /// In en, this message translates to:
  /// **'Freestyle'**
  String get freestyle;

  /// No description provided for @backstroke.
  ///
  /// In en, this message translates to:
  /// **'Backstroke'**
  String get backstroke;

  /// No description provided for @butterfly.
  ///
  /// In en, this message translates to:
  /// **'Butterfly'**
  String get butterfly;

  /// No description provided for @breaststroke.
  ///
  /// In en, this message translates to:
  /// **'Breaststroke'**
  String get breaststroke;

  /// No description provided for @medley.
  ///
  /// In en, this message translates to:
  /// **'Medley'**
  String get medley;

  /// No description provided for @january.
  ///
  /// In en, this message translates to:
  /// **'January'**
  String get january;

  /// No description provided for @february.
  ///
  /// In en, this message translates to:
  /// **'February'**
  String get february;

  /// No description provided for @march.
  ///
  /// In en, this message translates to:
  /// **'March'**
  String get march;

  /// No description provided for @april.
  ///
  /// In en, this message translates to:
  /// **'April'**
  String get april;

  /// No description provided for @may.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get may;

  /// No description provided for @june.
  ///
  /// In en, this message translates to:
  /// **'June'**
  String get june;

  /// No description provided for @july.
  ///
  /// In en, this message translates to:
  /// **'July'**
  String get july;

  /// No description provided for @august.
  ///
  /// In en, this message translates to:
  /// **'August'**
  String get august;

  /// No description provided for @september.
  ///
  /// In en, this message translates to:
  /// **'September'**
  String get september;

  /// No description provided for @october.
  ///
  /// In en, this message translates to:
  /// **'October'**
  String get october;

  /// No description provided for @november.
  ///
  /// In en, this message translates to:
  /// **'November'**
  String get november;

  /// No description provided for @december.
  ///
  /// In en, this message translates to:
  /// **'December'**
  String get december;

  /// No description provided for @pointsSeason.
  ///
  /// In en, this message translates to:
  /// **'Season for points'**
  String get pointsSeason;

  /// No description provided for @pointsSeasonText.
  ///
  /// In en, this message translates to:
  /// **'Because some fedarations use older points tables for their own purposes, we have added the possibility to choose it. For the people unfamiliar with these terms, let us explain it. \n\nFor example the option of *season 24/25* means that the points are calculated according to tables released in 01. 09. 2024 (short course) or 01. 01. 2025 (long course). The tables are valid for one year from the release date.'**
  String get pointsSeasonText;

  /// No description provided for @disciplineNotExist.
  ///
  /// In en, this message translates to:
  /// **'Selected discipline does not exist!'**
  String get disciplineNotExist;

  /// No description provided for @enterTimeWarn.
  ///
  /// In en, this message translates to:
  /// **'Please enter time or Aqua Points to calculate!'**
  String get enterTimeWarn;

  /// No description provided for @splitsInfo.
  ///
  /// In en, this message translates to:
  /// **'If you click on the world record tile, you will see the split times.'**
  String get splitsInfo;

  /// No description provided for @limitsInfo.
  ///
  /// In en, this message translates to:
  /// **'Limits follow Czech Aquatics regulations. When two times are shown, they represent the A and B limit.'**
  String get limitsInfo;

  /// No description provided for @calcualteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Calculate Aqua Points from time.'**
  String get calcualteTooltip;

  /// No description provided for @clearTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear time and points.'**
  String get clearTooltip;

  /// No description provided for @rateApp.
  ///
  /// In en, this message translates to:
  /// **'Rate the app'**
  String get rateApp;

  /// No description provided for @newFeature.
  ///
  /// In en, this message translates to:
  /// **'New Feature'**
  String get newFeature;

  /// No description provided for @newFeatureText.
  ///
  /// In en, this message translates to:
  /// **'In the settings, you can enable junior mode, which displays the qualifying standards for junior events. It also displays junior records instead of adult world records.'**
  String get newFeatureText;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get gotIt;

  /// No description provided for @dontShowAgain.
  ///
  /// In en, this message translates to:
  /// **'Don\'t show again'**
  String get dontShowAgain;

  /// No description provided for @cityBudapest.
  ///
  /// In en, this message translates to:
  /// **'Budapest'**
  String get cityBudapest;

  /// No description provided for @cityLosAngeles.
  ///
  /// In en, this message translates to:
  /// **'Los Angeles'**
  String get cityLosAngeles;

  /// No description provided for @cityBeijing.
  ///
  /// In en, this message translates to:
  /// **'Beijing'**
  String get cityBeijing;

  /// No description provided for @cityParis.
  ///
  /// In en, this message translates to:
  /// **'Paris'**
  String get cityParis;

  /// No description provided for @cityLublin.
  ///
  /// In en, this message translates to:
  /// **'Lublin'**
  String get cityLublin;

  /// No description provided for @cityPrague.
  ///
  /// In en, this message translates to:
  /// **'Prague'**
  String get cityPrague;

  /// No description provided for @cityMunich.
  ///
  /// In en, this message translates to:
  /// **'Munich'**
  String get cityMunich;

  /// No description provided for @cityIstanbul.
  ///
  /// In en, this message translates to:
  /// **'Istanbul'**
  String get cityIstanbul;

  /// No description provided for @cityChungcheong.
  ///
  /// In en, this message translates to:
  /// **'Chungcheong'**
  String get cityChungcheong;

  /// No description provided for @cityLignano.
  ///
  /// In en, this message translates to:
  /// **'Lignano'**
  String get cityLignano;

  /// No description provided for @cityBjelovar.
  ///
  /// In en, this message translates to:
  /// **'Bjelovar'**
  String get cityBjelovar;

  /// No description provided for @cityOeiras.
  ///
  /// In en, this message translates to:
  /// **'Oeiras'**
  String get cityOeiras;

  /// No description provided for @cityUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get cityUnknown;

  /// No description provided for @olympics.
  ///
  /// In en, this message translates to:
  /// **'Olympics'**
  String get olympics;

  /// No description provided for @juniorMode.
  ///
  /// In en, this message translates to:
  /// **'Junior category mode'**
  String get juniorMode;

  /// No description provided for @changelog.
  ///
  /// In en, this message translates to:
  /// **'Changelog'**
  String get changelog;

  /// No description provided for @recordUpdated.
  ///
  /// In en, this message translates to:
  /// **'Records updated: {date}'**
  String recordUpdated(String date);

  /// No description provided for @tablesUpdated.
  ///
  /// In en, this message translates to:
  /// **'Valid for season: winter {date}'**
  String tablesUpdated(String date);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['cs', 'de', 'en', 'it', 'pl'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'cs':
      return AppLocalizationsCs();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'it':
      return AppLocalizationsIt();
    case 'pl':
      return AppLocalizationsPl();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
