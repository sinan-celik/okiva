// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get pathAlreadyClear =>
      'Droga tej strzałki jest już wolna. Dotknij innej strzałki.';

  @override
  String get winTitle => '🎉 Świetna robota!';

  @override
  String winBody(String level) {
    return 'Poziom $level ukończony. Gotowy na kolejną przygodę?';
  }

  @override
  String get noLivesTitle => 'Zróbmy przerwę 💜';

  @override
  String get noLivesBody =>
      'Skończyły się życia. Zacznij za darmo od nowa lub obejrzyj reklamę z nagrodą, aby dostać +3 życia.';

  @override
  String get restart => 'Zacznij od nowa';

  @override
  String get watchAd => 'Obejrzyj reklamę +3';

  @override
  String get tapTarget => 'Dotknij wybranej strzałki na planszy';

  @override
  String get progressError => 'Nie udało się wczytać postępów';

  @override
  String get musicDetail => 'Muzyka menu i gry';

  @override
  String get effectsDetail => 'Dźwięki ruchu strzałek i świętowania';

  @override
  String get storageNotice =>
      'OKIVA • Fizosoft\nPostępy i karty pomocy są zapisywane na tym urządzeniu. Reklamy, zakupy i Play Games nie są jeszcze aktywne.';

  @override
  String get achievementFirst => 'Pierwszy krok';

  @override
  String get achievementFirstDetail => 'Ukończ 1 poziomów';

  @override
  String get achievementWarmup => 'Rozgrzewka';

  @override
  String get achievementWarmupDetail => 'Ukończ 25 poziomów';

  @override
  String get achievementMaster => 'Mistrz strzałek';

  @override
  String get achievementMasterDetail => 'Ukończ 100 poziomów';

  @override
  String get achievementPersistent => 'Wytrwały gracz';

  @override
  String get achievementPersistentDetail => 'Ukończ 250 poziomów';

  @override
  String get achievementFourHundred => 'Czterysta';

  @override
  String get achievementFourHundredDetail => 'Ukończ 400 poziomów';

  @override
  String get achievementSixHundred => 'Sześćset';

  @override
  String get achievementSixHundredDetail => 'Ukończ 600 poziomów';

  @override
  String get achievementMoves => 'Płynne ruchy';

  @override
  String get achievementMovesDetail => 'Wykonaj 500 udanych ruchów strzałkami';

  @override
  String get achievementHints => 'Ciekawy umysł';

  @override
  String get achievementHintsDetail => 'Użyj 10 podpowiedzi';

  @override
  String get allTiers => 'Wszystkie';

  @override
  String get tier1 => 'Początkujący';

  @override
  String get tier2 => 'Łatwy';

  @override
  String get tier3 => 'Średni';

  @override
  String get tier4 => 'Trudny';

  @override
  String get tier5 => 'Ekspert';

  @override
  String get play => 'Zagrajmy!';

  @override
  String get levels => 'Poziomy';

  @override
  String get achievements => 'Osiągnięcia';

  @override
  String get settings => 'Ustawienia';

  @override
  String get music => 'Muzyka';

  @override
  String get effects => 'Efekty';

  @override
  String get theme => 'Wygląd';

  @override
  String get language => 'Język';

  @override
  String get system => 'System';

  @override
  String get light => 'Jasny';

  @override
  String get dark => 'Ciemny';

  @override
  String get subtitle => 'Jedno dotknięcie. Tysiąc możliwości.';

  @override
  String get instructions => 'Dotknij wolnej strzałki!';

  @override
  String get level => 'Poziom';

  @override
  String get remaining => 'POZOSTAŁE STRZAŁKI';

  @override
  String get lives => 'ŻYCIA';

  @override
  String get hint => 'Podpowiedź';

  @override
  String get eraser => 'Gumka';

  @override
  String get clear => 'Oczyść drogę';

  @override
  String get cancel => 'Anuluj';

  @override
  String get completed => 'ukończone poziomy';

  @override
  String get back => 'Wstecz';

  @override
  String get soundSettings => 'Dźwięk i wygląd';

  @override
  String get motion => 'Mniej ruchu';

  @override
  String get motionDetail => 'Skróć animacje';

  @override
  String levelCompleteTitle(String level) {
    return 'Poziom $level ukończony';
  }

  @override
  String get nextLevel => 'Następny poziom';

  @override
  String get playAgain => 'Zagraj ponownie';

  @override
  String get mainMenu => 'Menu główne';

  @override
  String get allLevelsComplete => 'Wszystkie poziomy ukończone';

  @override
  String get breakableTutorial =>
      'Dotknij pękniętego kamienia dwa razy, aby go rozbić i otworzyć drogę.';

  @override
  String get rotatingTutorial =>
      'Dotknij zablokowanej obracanej strzałki, aby odwrócić jej kierunek.';

  @override
  String get achievementStoneBreaker => 'Łamacz kamieni';

  @override
  String get achievementArrowTurner => 'Odwracacz strzałek';

  @override
  String get achievementCombo => 'Mistrz kombinacji';

  @override
  String get claimReward => 'Odbierz';

  @override
  String get rewardClaimed => 'Odebrano';

  @override
  String get continueButton => 'Kontynuuj';

  @override
  String get howToPlay => 'How to play';

  @override
  String get ruleBasic =>
      'Tap an arrow with a clear path to send it off the board.';

  @override
  String get ruleFrozen => 'Tap once to thaw a frozen arrow.';

  @override
  String get ruleLinked =>
      'A chained arrow waits until its linked arrow is removed.';

  @override
  String get ruleKey => 'The key arrow unlocks the locked arrow when removed.';

  @override
  String get ruleLocked =>
      'A locked arrow cannot move until the key arrow is removed.';

  @override
  String get ruleStone => 'Solid stones never move; plan around them.';

  @override
  String get ruleBreakable =>
      'Tap a cracked stone twice to break it and open a path.';

  @override
  String get ruleRotate =>
      'A rotating arrow can reverse direction when blocked.';

  @override
  String get marketTitle => 'Sklep';

  @override
  String get marketInventory => 'Moje karty';

  @override
  String get marketEarn => 'Zdobądź karty';

  @override
  String get marketRefill =>
      'Karty zdobywa się za osiągnięcia. Brak automatycznego odnawiania.';

  @override
  String get marketUnavailable =>
      'Zakupy i reklamy kart nie są jeszcze dostępne.';

  @override
  String get marketBuy => 'Kup';

  @override
  String get analyticsConsentTitle => 'Analityka użycia i raporty o awariach';

  @override
  String get analyticsConsentDetail =>
      'Udostępniaj Firebase informacje o uruchomieniach gry, próbach ukończenia poziomów, zakończonych zakupach, wyświetleniach reklam z nagrodą, języku aplikacji, regionie urządzenia i technicznych szczegółach awarii. OKIVA nie wysyła Twojego imienia, adresu e-mail ani lokalizacji GPS. Możesz zmienić tę decyzję w dowolnym momencie.';
}
