// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get pathAlreadyClear =>
      'Această săgeată are deja calea liberă. Atinge altă săgeată.';

  @override
  String get winTitle => '🎉 Bravo!';

  @override
  String winBody(String level) {
    return 'Ai terminat nivelul $level. Ești gata pentru următoarea aventură?';
  }

  @override
  String get noLivesTitle => 'Ia o pauză 💜';

  @override
  String get noLivesBody =>
      'Ai rămas fără vieți. Reîncepe gratuit sau urmărește o reclamă recompensată pentru 3 vieți.';

  @override
  String get restart => 'Reîncepe';

  @override
  String get watchAd => 'Vezi reclamă +3';

  @override
  String get tapTarget => 'Atinge săgeata dorită de pe tablă';

  @override
  String get progressError => 'Progresul nu a putut fi încărcat';

  @override
  String get musicDetail => 'Muzica din meniu și joc';

  @override
  String get effectsDetail => 'Sunete pentru mișcarea săgeților și sărbătorire';

  @override
  String get storageNotice =>
      'OKIVA • Fizosoft\nProgresul și cărțile de ajutor sunt salvate pe acest dispozitiv. Reclamele, achizițiile și Play Games nu sunt încă activate.';

  @override
  String get achievementFirst => 'Primul pas';

  @override
  String get achievementFirstDetail => 'Termină 1 nivel';

  @override
  String get achievementWarmup => 'Încălzire';

  @override
  String get achievementWarmupDetail => 'Termină 25 de niveluri';

  @override
  String get achievementMaster => 'Maestrul săgeților';

  @override
  String get achievementMasterDetail => 'Termină 100 de niveluri';

  @override
  String get achievementPersistent => 'Jucător perseverent';

  @override
  String get achievementPersistentDetail => 'Termină 250 de niveluri';

  @override
  String get achievementFourHundred => 'Patru sute';

  @override
  String get achievementFourHundredDetail => 'Termină 400 de niveluri';

  @override
  String get achievementSixHundred => 'Șase sute';

  @override
  String get achievementSixHundredDetail => 'Termină 600 de niveluri';

  @override
  String get achievementMoves => 'Mișcări line';

  @override
  String get achievementMovesDetail =>
      'Efectuează 500 de mutări reușite ale săgeților';

  @override
  String get achievementHints => 'Minte curioasă';

  @override
  String get achievementHintsDetail => 'Folosește 10 indicii';

  @override
  String get allTiers => 'Toate';

  @override
  String get tier1 => 'Începător';

  @override
  String get tier2 => 'Ușor';

  @override
  String get tier3 => 'Mediu';

  @override
  String get tier4 => 'Greu';

  @override
  String get tier5 => 'Expert';

  @override
  String get play => 'Joacă';

  @override
  String get levels => 'Niveluri';

  @override
  String get achievements => 'Realizări';

  @override
  String get settings => 'Setări';

  @override
  String get music => 'Muzică';

  @override
  String get effects => 'Efecte sonore';

  @override
  String get theme => 'Temă';

  @override
  String get language => 'Limbă';

  @override
  String get system => 'Sistem';

  @override
  String get light => 'Luminos';

  @override
  String get dark => 'Întunecat';

  @override
  String get subtitle => 'O atingere. Posibilități nesfârșite.';

  @override
  String get instructions => 'Atinge o săgeată cu calea liberă!';

  @override
  String get level => 'Nivel';

  @override
  String get remaining => 'Săgeți rămase';

  @override
  String get lives => 'Vieți';

  @override
  String get hint => 'Indiciu';

  @override
  String get eraser => 'Radieră';

  @override
  String get clear => 'Eliberează calea';

  @override
  String get cancel => 'Anulează';

  @override
  String get completed => 'niveluri terminate';

  @override
  String get back => 'Înapoi';

  @override
  String get soundSettings => 'Sunet și aspect';

  @override
  String get motion => 'Mișcare redusă';

  @override
  String get motionDetail => 'Scurtează animațiile';

  @override
  String levelCompleteTitle(String level) {
    return 'Nivelul $level finalizat';
  }

  @override
  String get nextLevel => 'Nivelul următor';

  @override
  String get playAgain => 'Joacă din nou';

  @override
  String get mainMenu => 'Meniul principal';

  @override
  String get allLevelsComplete => 'Toate nivelurile finalizate';

  @override
  String get breakableTutorial =>
      'Atinge de două ori piatra crăpată ca să o spargi și să deschizi drumul.';

  @override
  String get rotatingTutorial =>
      'Atinge o săgeată rotativă blocată pentru a-i inversa direcția.';

  @override
  String get achievementStoneBreaker => 'Spărgător de pietre';

  @override
  String get achievementArrowTurner => 'Întoarcerea săgeților';

  @override
  String get achievementCombo => 'Maestrul combinațiilor';

  @override
  String get claimReward => 'Revendică';

  @override
  String get rewardClaimed => 'Revendicat';

  @override
  String get continueButton => 'Continuă';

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
  String get marketTitle => 'Magazin';

  @override
  String get marketInventory => 'Cardurile mele';

  @override
  String get marketEarn => 'Câștigă carduri';

  @override
  String get marketRefill =>
      'Cardurile se câștigă din realizări. Nu există reîncărcare automată.';

  @override
  String get marketUnavailable =>
      'Achizițiile și reclamele nu sunt încă disponibile.';

  @override
  String get marketBuy => 'Cumpără';

  @override
  String get analyticsConsentTitle =>
      'Analize de utilizare și rapoarte de blocare';

  @override
  String get analyticsConsentDetail =>
      'Partajează cu Firebase pornirile jocului, încercările de nivel, achizițiile finalizate, afișările reclamelor cu recompensă, limba aplicației, regiunea dispozitivului și detaliile tehnice ale blocărilor. OKIVA nu trimite numele, e-mailul sau locația GPS. Poți schimba această opțiune oricând.';
}
