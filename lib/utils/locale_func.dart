import 'package:fina_points_calculator/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

String getLocalizedStroke(BuildContext context, String stroke) {
  switch (stroke.toLowerCase()) {
    case 'freestyle':
      return AppLocalizations.of(context)!.freestyle;
    case 'backstroke':
      return AppLocalizations.of(context)!.backstroke;
    case 'breaststroke':
      return AppLocalizations.of(context)!.breaststroke;
    case 'butterfly':
      return AppLocalizations.of(context)!.butterfly;
    case 'medley':
      return AppLocalizations.of(context)!.medley;
    default:
      return AppLocalizations.of(context)!.freestyle;
  }
}

String getLocalizedGender(BuildContext context, String gender, bool isJunior) {
  if (isJunior) {
    switch (gender.toLowerCase()) {
      case 'men':
        return AppLocalizations.of(context)!.boys;
      case 'women':
        return AppLocalizations.of(context)!.girls;
      case 'mixed':
        return AppLocalizations.of(context)!.mixed;
      default:
        return AppLocalizations.of(context)!.boys;
    }
  }

  switch (gender.toLowerCase()) {
    case 'men':
      return AppLocalizations.of(context)!.men;
    case 'women':
      return AppLocalizations.of(context)!.women;
    case 'mixed':
      return AppLocalizations.of(context)!.mixed;
    default:
      return AppLocalizations.of(context)!.men;
  }
}

String getLocalizedCourse(BuildContext context, String course) {
  switch (course.toLowerCase()) {
    case 'lcm':
      return AppLocalizations.of(context)!.lcm;
    case 'scm':
      return AppLocalizations.of(context)!.scm;
    default:
      return AppLocalizations.of(context)!.lcm;
  }
}

String getLocalizedMonth(BuildContext context, String month) {
  switch (month.toLowerCase()) {
    case 'january':
      return AppLocalizations.of(context)!.january;
    case 'february':
      return AppLocalizations.of(context)!.february;
    case 'march':
      return AppLocalizations.of(context)!.march;
    case 'april':
      return AppLocalizations.of(context)!.april;
    case 'may':
      return AppLocalizations.of(context)!.may;
    case 'june':
      return AppLocalizations.of(context)!.june;
    case 'july':
      return AppLocalizations.of(context)!.july;
    case 'august':
      return AppLocalizations.of(context)!.august;
    case 'september':
      return AppLocalizations.of(context)!.september;
    case 'october':
      return AppLocalizations.of(context)!.october;
    case 'november':
      return AppLocalizations.of(context)!.november;
    case 'december':
      return AppLocalizations.of(context)!.december;
    default:
      return AppLocalizations.of(context)!.january;
  }
}

String getLocalizedCity(BuildContext context, String city) {
  switch (city.toLowerCase()) {
    case 'budapest':
      return AppLocalizations.of(context)!.cityBudapest;
    case 'los angeles':
      return AppLocalizations.of(context)!.cityLosAngeles;
    case 'paris':
      return AppLocalizations.of(context)!.cityParis;
    case 'beijing':
      return AppLocalizations.of(context)!.cityBeijing;
    case 'lublin':
      return AppLocalizations.of(context)!.cityLublin;
    case 'munich':
      return AppLocalizations.of(context)!.cityMunich;
    case 'istanbul':
      return AppLocalizations.of(context)!.cityIstanbul;
    case 'chungcheong':
      return AppLocalizations.of(context)!.cityChungcheong;
    case 'lignano':
      return AppLocalizations.of(context)!.cityLignano;
    case 'bjelovar':
      return AppLocalizations.of(context)!.cityBjelovar;
    case 'oeiras':
      return AppLocalizations.of(context)!.cityOeiras;
    case 'olympics':
      return AppLocalizations.of(context)!.olympics;
    default:
      return AppLocalizations.of(context)!.cityUnknown;
  }
}

extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
  }
}
