// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get calculate => 'Calcola';

  @override
  String get calculator => 'Calcolatore';

  @override
  String get records => 'Records';

  @override
  String get settings => 'Impostazioni';

  @override
  String get length => 'Vasca';

  @override
  String get stroke => 'Stile';

  @override
  String get splits => 'Passaggi';

  @override
  String get discipline => 'Gara';

  @override
  String get limits => 'Tempi Limite';

  @override
  String get limitsText =>
      '**1) Mondiali e Olimpiadi**: I limiti sono presi da World Aquatics. Per alcuni paesi potrebbero essere più difficili. La qualificazione per il nuoto va dal 1 marzo 2027 al 18 giugno 2028 (incluso). I limiti B sono determinati aggiungendo l\'1% al tempo A. I limiti per i 50m (eccetto stile libero) sono validi solo per i nuotatori già qualificati in qualsiasi altro evento. La qualificazione diretta per i 50m avviene attraverso la Coppa del Mondo di nuoto. \n\n**2) Europei e Universiadi**: I limiti sono validi per Czech Aquatics e per qualsiasi altra federazione saranno diversi. I limiti cechi si basano sul 16° o 8° posto dei migliori degli ultimi 3 Campionati Europei o dell\'ultima Universiade.';

  @override
  String get tableBaseTimes => 'Tempi base delle tabelle';

  @override
  String get failedToLoadData => 'Impossibile caricare i dati.';

  @override
  String get men => 'Uomini';

  @override
  String get women => 'Donne';

  @override
  String get mixed => 'Mixed';

  @override
  String get boys => 'Ragazzi';

  @override
  String get girls => 'Ragazze';

  @override
  String get aquaPoints => 'Aqua Points';

  @override
  String get gender => 'Sesso';

  @override
  String get course => 'Vasca';

  @override
  String get language => 'Lingua';

  @override
  String get colorTheme => 'Colore tema';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Chiaro';

  @override
  String get dark => 'Scuro';

  @override
  String get aboutApp => 'Informazioni sull\'app';

  @override
  String get close => 'Chiudi';

  @override
  String get lcm => 'Lunga (50m)';

  @override
  String get scm => 'Corta (25m)';

  @override
  String get season => 'Stagione';

  @override
  String get min => 'min';

  @override
  String get sec => 'sec';

  @override
  String get hun => 'cent';

  @override
  String get freestyle => 'Stile Libero';

  @override
  String get backstroke => 'Dorso';

  @override
  String get butterfly => 'Farfalla';

  @override
  String get breaststroke => 'Rana';

  @override
  String get medley => 'Misti';

  @override
  String get january => 'Gennaio';

  @override
  String get february => 'Febbraio';

  @override
  String get march => 'Marzo';

  @override
  String get april => 'Aprile';

  @override
  String get may => 'Maggio';

  @override
  String get june => 'Giugno';

  @override
  String get july => 'Luglio';

  @override
  String get august => 'Agosto';

  @override
  String get september => 'Settembre';

  @override
  String get october => 'Ottobre';

  @override
  String get november => 'Novembre';

  @override
  String get december => 'Dicembre';

  @override
  String get pointsSeason => 'Stagione per punti';

  @override
  String get pointsSeasonText =>
      'Poiché alcune federazioni utilizzano tabelle dei punteggi più vecchie per i propri scopi, abbiamo aggiunto la possibilità di sceglierle. Per chi non è familiare con questi termini, lo spieghiamo. \n\nAd esempio, l\'opzione *stagione 24/25* significa che i punteggi sono calcolati secondo le tabelle rilasciate il 01.09.2024 per la corta distanza e il 01.01.2025 per la lunga distanza. Le tabelle sono valide per un anno dalla data di rilascio.';

  @override
  String get disciplineNotExist => 'La gara scelta non esiste!';

  @override
  String get enterTimeWarn =>
      'Per favore inserisci un tempo o i punti Aqua da calcolare!';

  @override
  String get splitsInfo =>
      'Se clicchi sulla casella del record del mondo vedrai i passaggi.';

  @override
  String get limitsInfo =>
      'I limiti seguono le normative di Czech Aquatics. Quando sono indicate due volte, rappresentano i limiti A e B limiti.';

  @override
  String get calcualteTooltip => 'Calcolo dei punti Aqua dal tempo.';

  @override
  String get clearTooltip => 'Tempo e punti chiari.';

  @override
  String get rateApp => 'Valuta l\'app';

  @override
  String get newFeature => 'Nuova funzionalità';

  @override
  String get newFeatureText =>
      'Nelle impostazioni è possibile attivare la modalità junior, che mostra i limiti relativi alle competizioni giovanili. Inoltre, al posto dei record mondiali assoluti, verranno visualizzati i record giovanili.';

  @override
  String get gotIt => 'Capito';

  @override
  String get dontShowAgain => 'Non mostrare più';

  @override
  String get cityBudapest => 'Budapest';

  @override
  String get cityLosAngeles => 'Los Angeles';

  @override
  String get cityBeijing => 'Pechino';

  @override
  String get cityParis => 'Parigi';

  @override
  String get cityLublin => 'Lublin';

  @override
  String get cityPrague => 'Praga';

  @override
  String get cityMunich => 'Monaco di Baviera';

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
  String get cityUnknown => 'Sconosciuto';

  @override
  String get olympics => 'Olimpiadi';

  @override
  String get juniorMode => 'Modalità categoria junior';

  @override
  String get changelog => 'Registro delle modifiche';

  @override
  String recordUpdated(String date) {
    return 'Records aggiornati al: $date';
  }

  @override
  String tablesUpdated(String date) {
    return 'Valido per la stagione: inverno $date';
  }
}
