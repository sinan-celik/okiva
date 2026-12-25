// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get pathAlreadyClear =>
      'Der Weg dieses Pfeils ist bereits frei. Tippe auf einen anderen Pfeil.';

  @override
  String get winTitle => '🎉 Super gemacht!';

  @override
  String winBody(String level) {
    return 'Level $level geschafft. Bereit für das nächste Abenteuer?';
  }

  @override
  String get noLivesTitle => 'Mach eine Pause 💜';

  @override
  String get noLivesBody =>
      'Keine Leben mehr. Starte kostenlos neu oder sieh dir eine Belohnungsanzeige für +3 Leben an.';

  @override
  String get restart => 'Neustart';

  @override
  String get watchAd => 'Werbung ansehen +3';

  @override
  String get tapTarget => 'Tippe auf den Zielpfeil auf dem Spielfeld';

  @override
  String get progressError => 'Fortschritt konnte nicht geladen werden';

  @override
  String get musicDetail => 'Menü- und Spielmusik';

  @override
  String get effectsDetail => 'Pfeilbewegungen und Jubelklänge';

  @override
  String get storageNotice =>
      'OKIVA • Fizosoft\nFortschritt und Hilfekarten werden auf diesem Gerät gespeichert. Werbung, Käufe und Play Games sind noch nicht aktiviert.';

  @override
  String get achievementFirst => 'Erster Schritt';

  @override
  String get achievementFirstDetail => 'Schließe 1 Level ab';

  @override
  String get achievementWarmup => 'Aufwärmrunde';

  @override
  String get achievementWarmupDetail => 'Schließe 25 Level ab';

  @override
  String get achievementMaster => 'Pfeilmeister';

  @override
  String get achievementMasterDetail => 'Schließe 100 Level ab';

  @override
  String get achievementPersistent => 'Ausdauernder Spieler';

  @override
  String get achievementPersistentDetail => 'Schließe 250 Level ab';

  @override
  String get achievementFourHundred => 'Vierhundert';

  @override
  String get achievementFourHundredDetail => 'Schließe 400 Level ab';

  @override
  String get achievementSixHundred => 'Sechshundert';

  @override
  String get achievementSixHundredDetail => 'Schließe 600 Level ab';

  @override
  String get achievementMoves => 'Flüssige Züge';

  @override
  String get achievementMovesDetail => 'Führe 500 erfolgreiche Pfeilzüge aus';

  @override
  String get achievementHints => 'Neugieriger Kopf';

  @override
  String get achievementHintsDetail => 'Verwende 10 Hinweise';

  @override
  String get allTiers => 'Alle';

  @override
  String get tier1 => 'Anfänger';

  @override
  String get tier2 => 'Einfach';

  @override
  String get tier3 => 'Mittel';

  @override
  String get tier4 => 'Schwer';

  @override
  String get tier5 => 'Experte';

  @override
  String get play => 'Los geht’s!';

  @override
  String get levels => 'Level';

  @override
  String get achievements => 'Erfolge';

  @override
  String get settings => 'Einstellungen';

  @override
  String get music => 'Musik';

  @override
  String get effects => 'Effekte';

  @override
  String get theme => 'Darstellung';

  @override
  String get language => 'Sprache';

  @override
  String get system => 'System';

  @override
  String get light => 'Hell';

  @override
  String get dark => 'Dunkel';

  @override
  String get subtitle => 'Ein Tipp. Viele Möglichkeiten.';

  @override
  String get instructions => 'Tippe auf einen freien Pfeil!';

  @override
  String get level => 'Level';

  @override
  String get remaining => 'PFEILE ÜBRIG';

  @override
  String get lives => 'LEBEN';

  @override
  String get hint => 'Tipp';

  @override
  String get eraser => 'Radierer';

  @override
  String get clear => 'Weg frei';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get completed => 'Level abgeschlossen';

  @override
  String get back => 'Zurück';

  @override
  String get soundSettings => 'Ton und Darstellung';

  @override
  String get motion => 'Weniger Bewegung';

  @override
  String get motionDetail => 'Animationen verkürzen';

  @override
  String levelCompleteTitle(String level) {
    return 'Level $level abgeschlossen';
  }

  @override
  String get nextLevel => 'Nächstes Level';

  @override
  String get playAgain => 'Noch einmal spielen';

  @override
  String get mainMenu => 'Hauptmenü';

  @override
  String get allLevelsComplete => 'Alle Level abgeschlossen';

  @override
  String get breakableTutorial =>
      'Tippe zweimal auf den rissigen Stein, um den Weg freizumachen.';

  @override
  String get rotatingTutorial =>
      'Tippe auf den blockierten Drehpfeil, um seine Richtung umzukehren.';

  @override
  String get achievementStoneBreaker => 'Steinbrecher';

  @override
  String get achievementArrowTurner => 'Pfeilwender';

  @override
  String get achievementCombo => 'Kombinationsmeister';

  @override
  String get claimReward => 'Abholen';

  @override
  String get rewardClaimed => 'Abgeholt';

  @override
  String get continueButton => 'Weiter';

  @override
  String get howToPlay => 'Spielanleitung';

  @override
  String get ruleBasic =>
      'Tippe auf einen Pfeil mit freiem Weg, um ihn zu entfernen.';

  @override
  String get ruleFrozen =>
      'Tippe einmal, um einen eingefrorenen Pfeil aufzutauen.';

  @override
  String get ruleLinked =>
      'Ein Kettenpfeil wartet, bis der verbundene Pfeil entfernt wurde.';

  @override
  String get ruleKey =>
      'Entferne den Schlüsselpfeil, um den gesperrten Pfeil freizugeben.';

  @override
  String get ruleLocked =>
      'Ein gesperrter Pfeil wartet auf den Schlüsselpfeil.';

  @override
  String get ruleStone => 'Feste Steine bleiben liegen; plane darum herum.';

  @override
  String get ruleBreakable =>
      'Tippe zweimal auf einen brüchigen Stein, um ihn zu entfernen.';

  @override
  String get ruleRotate =>
      'Ein blockierter Drehpfeil kann seine Richtung umkehren.';

  @override
  String get marketTitle => 'Shop';

  @override
  String get marketInventory => 'Meine Karten';

  @override
  String get marketEarn => 'Karten verdienen';

  @override
  String get marketRefill =>
      'Karten erhältst du durch Erfolge. Es gibt keine automatische Auffüllung.';

  @override
  String get marketUnavailable =>
      'Käufe und Kartenwerbung sind noch nicht verfügbar.';

  @override
  String get marketBuy => 'Kaufen';

  @override
  String get analyticsConsentTitle => 'Nutzungsanalyse und Absturzberichte';

  @override
  String get analyticsConsentDetail =>
      'Teile Spielstarts, Levelversuche, abgeschlossene Käufe, Impressionen belohnter Anzeigen, App-Sprache, Geräteregion und technische Absturzdaten mit Firebase. OKIVA sendet weder deinen Namen noch deine E-Mail-Adresse oder deinen GPS-Standort. Du kannst diese Auswahl jederzeit ändern.';
}
