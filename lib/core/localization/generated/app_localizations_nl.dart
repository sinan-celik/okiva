// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get pathAlreadyClear =>
      'Het pad van deze pijl is al vrij. Tik op een andere pijl.';

  @override
  String get winTitle => '🎉 Goed gedaan!';

  @override
  String winBody(String level) {
    return 'Level $level voltooid. Klaar voor het volgende avontuur?';
  }

  @override
  String get noLivesTitle => 'Neem even pauze 💜';

  @override
  String get noLivesBody =>
      'Je levens zijn op. Begin gratis opnieuw of bekijk een beloningsadvertentie voor +3 levens.';

  @override
  String get restart => 'Opnieuw beginnen';

  @override
  String get watchAd => 'Advertentie bekijken +3';

  @override
  String get tapTarget => 'Tik op de doelpijl op het bord';

  @override
  String get progressError => 'Voortgang kon niet worden geladen';

  @override
  String get musicDetail => 'Menu- en spelmuziek';

  @override
  String get effectsDetail => 'Geluiden van pijlen en vieringen';

  @override
  String get storageNotice =>
      'OKIVA • Fizosoft\nVoortgang en hulpkaarten worden op dit apparaat opgeslagen. Advertenties, aankopen en Play Games zijn nog niet actief.';

  @override
  String get achievementFirst => 'Eerste stap';

  @override
  String get achievementFirstDetail => 'Voltooi 1 levels';

  @override
  String get achievementWarmup => 'Opwarming';

  @override
  String get achievementWarmupDetail => 'Voltooi 25 levels';

  @override
  String get achievementMaster => 'Pijlenmeester';

  @override
  String get achievementMasterDetail => 'Voltooi 100 levels';

  @override
  String get achievementPersistent => 'Volhouder';

  @override
  String get achievementPersistentDetail => 'Voltooi 250 levels';

  @override
  String get achievementFourHundred => 'Vierhonderd';

  @override
  String get achievementFourHundredDetail => 'Voltooi 400 levels';

  @override
  String get achievementSixHundred => 'Zeshonderd';

  @override
  String get achievementSixHundredDetail => 'Voltooi 600 levels';

  @override
  String get achievementMoves => 'Soepele zetten';

  @override
  String get achievementMovesDetail => 'Maak 500 geslaagde pijlbewegingen';

  @override
  String get achievementHints => 'Nieuwsgierige geest';

  @override
  String get achievementHintsDetail => 'Gebruik 10 hints';

  @override
  String get allTiers => 'Alles';

  @override
  String get tier1 => 'Beginner';

  @override
  String get tier2 => 'Makkelijk';

  @override
  String get tier3 => 'Gemiddeld';

  @override
  String get tier4 => 'Moeilijk';

  @override
  String get tier5 => 'Expert';

  @override
  String get play => 'Spelen maar!';

  @override
  String get levels => 'Niveaus';

  @override
  String get achievements => 'Prestaties';

  @override
  String get settings => 'Instellingen';

  @override
  String get music => 'Muziek';

  @override
  String get effects => 'Effecten';

  @override
  String get theme => 'Weergave';

  @override
  String get language => 'Taal';

  @override
  String get system => 'Systeem';

  @override
  String get light => 'Licht';

  @override
  String get dark => 'Donker';

  @override
  String get subtitle => 'Eén tik. Duizend mogelijkheden.';

  @override
  String get instructions => 'Tik op een vrije pijl!';

  @override
  String get level => 'Niveau';

  @override
  String get remaining => 'PIJLEN OVER';

  @override
  String get lives => 'LEVENS';

  @override
  String get hint => 'Hint';

  @override
  String get eraser => 'Gum';

  @override
  String get clear => 'Maak vrij';

  @override
  String get cancel => 'Annuleren';

  @override
  String get completed => 'niveaus voltooid';

  @override
  String get back => 'Terug';

  @override
  String get soundSettings => 'Geluid en weergave';

  @override
  String get motion => 'Minder beweging';

  @override
  String get motionDetail => 'Verkort animaties';

  @override
  String levelCompleteTitle(String level) {
    return 'Level $level voltooid';
  }

  @override
  String get nextLevel => 'Volgend level';

  @override
  String get playAgain => 'Opnieuw spelen';

  @override
  String get mainMenu => 'Hoofdmenu';

  @override
  String get allLevelsComplete => 'Alle levels voltooid';

  @override
  String get breakableTutorial =>
      'Tik twee keer op de gebarsten steen om de weg vrij te maken.';

  @override
  String get rotatingTutorial =>
      'Tik op een geblokkeerde draaipijl om de richting om te keren.';

  @override
  String get achievementStoneBreaker => 'Steenbreker';

  @override
  String get achievementArrowTurner => 'Pijlomkeerder';

  @override
  String get achievementCombo => 'Combinatiemeester';

  @override
  String get claimReward => 'Ophalen';

  @override
  String get rewardClaimed => 'Opgehaald';

  @override
  String get continueButton => 'Doorgaan';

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
  String get marketTitle => 'Winkel';

  @override
  String get marketInventory => 'Mijn kaarten';

  @override
  String get marketEarn => 'Kaarten verdienen';

  @override
  String get marketRefill =>
      'Verdien kaarten via prestaties. Er is geen automatische aanvulling.';

  @override
  String get marketUnavailable =>
      'Aankopen en kaartadvertenties zijn nog niet beschikbaar.';

  @override
  String get marketBuy => 'Kopen';

  @override
  String get analyticsConsentTitle => 'Gebruiksanalyses en crashrapporten';

  @override
  String get analyticsConsentDetail =>
      'Deel met Firebase wanneer het spel start, levelpogingen, voltooide aankopen, vertoningen van beloonde advertenties, de app-taal, de apparaatregio en technische crashgegevens. OKIVA verstuurt je naam, e-mailadres of GPS-locatie niet. Je kunt deze keuze altijd wijzigen.';
}
