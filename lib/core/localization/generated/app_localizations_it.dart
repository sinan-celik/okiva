// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get pathAlreadyClear =>
      'Il percorso di questa freccia è già libero. Tocca un\'altra freccia.';

  @override
  String get winTitle => '🎉 Ottimo lavoro!';

  @override
  String winBody(String level) {
    return 'Livello $level completato. Pronto per la prossima avventura?';
  }

  @override
  String get noLivesTitle => 'Facciamo una pausa 💜';

  @override
  String get noLivesBody =>
      'Hai esaurito le vite. Ricomincia gratis o guarda un annuncio con premio per ottenere +3 vite.';

  @override
  String get restart => 'Ricomincia';

  @override
  String get watchAd => 'Guarda annuncio +3';

  @override
  String get tapTarget => 'Tocca la freccia scelta sulla griglia';

  @override
  String get progressError => 'Impossibile caricare i progressi';

  @override
  String get musicDetail => 'Musica del menu e del gioco';

  @override
  String get effectsDetail => 'Suoni delle frecce e dei festeggiamenti';

  @override
  String get storageNotice =>
      'OKIVA • Fizosoft\nI progressi e le carte aiuto vengono salvati su questo dispositivo. Annunci, acquisti e Play Games non sono ancora attivi.';

  @override
  String get achievementFirst => 'Primo passo';

  @override
  String get achievementFirstDetail => 'Completa 1 livelli';

  @override
  String get achievementWarmup => 'Riscaldamento';

  @override
  String get achievementWarmupDetail => 'Completa 25 livelli';

  @override
  String get achievementMaster => 'Maestro delle frecce';

  @override
  String get achievementMasterDetail => 'Completa 100 livelli';

  @override
  String get achievementPersistent => 'Giocatore tenace';

  @override
  String get achievementPersistentDetail => 'Completa 250 livelli';

  @override
  String get achievementFourHundred => 'Quattrocento';

  @override
  String get achievementFourHundredDetail => 'Completa 400 livelli';

  @override
  String get achievementSixHundred => 'Seicento';

  @override
  String get achievementSixHundredDetail => 'Completa 600 livelli';

  @override
  String get achievementMoves => 'Mosse fluide';

  @override
  String get achievementMovesDetail =>
      'Esegui 500 mosse corrette con le frecce';

  @override
  String get achievementHints => 'Mente curiosa';

  @override
  String get achievementHintsDetail => 'Usa 10 suggerimenti';

  @override
  String get allTiers => 'Tutti';

  @override
  String get tier1 => 'Principiante';

  @override
  String get tier2 => 'Facile';

  @override
  String get tier3 => 'Medio';

  @override
  String get tier4 => 'Difficile';

  @override
  String get tier5 => 'Esperto';

  @override
  String get play => 'Giochiamo!';

  @override
  String get levels => 'Livelli';

  @override
  String get achievements => 'Obiettivi';

  @override
  String get settings => 'Impostazioni';

  @override
  String get music => 'Musica';

  @override
  String get effects => 'Effetti';

  @override
  String get theme => 'Aspetto';

  @override
  String get language => 'Lingua';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Chiaro';

  @override
  String get dark => 'Scuro';

  @override
  String get subtitle => 'Un tocco. Mille possibilità.';

  @override
  String get instructions => 'Tocca una freccia libera!';

  @override
  String get level => 'Livello';

  @override
  String get remaining => 'FRECCE RIMASTE';

  @override
  String get lives => 'VITE';

  @override
  String get hint => 'Suggerimento';

  @override
  String get eraser => 'Gomma';

  @override
  String get clear => 'Libera strada';

  @override
  String get cancel => 'Annulla';

  @override
  String get completed => 'livelli completati';

  @override
  String get back => 'Indietro';

  @override
  String get soundSettings => 'Audio e aspetto';

  @override
  String get motion => 'Movimento ridotto';

  @override
  String get motionDetail => 'Riduci le animazioni';

  @override
  String levelCompleteTitle(String level) {
    return 'Livello $level completato';
  }

  @override
  String get nextLevel => 'Livello successivo';

  @override
  String get playAgain => 'Gioca ancora';

  @override
  String get mainMenu => 'Menu principale';

  @override
  String get allLevelsComplete => 'Tutti i livelli completati';

  @override
  String get breakableTutorial =>
      'Tocca due volte la pietra crepata per romperla e liberare il percorso.';

  @override
  String get rotatingTutorial =>
      'Tocca una freccia girevole bloccata per invertirne la direzione.';

  @override
  String get achievementStoneBreaker => 'Spaccapietre';

  @override
  String get achievementArrowTurner => 'Inverti-frecce';

  @override
  String get achievementCombo => 'Maestro delle combinazioni';

  @override
  String get claimReward => 'Riscatta';

  @override
  String get rewardClaimed => 'Riscattato';

  @override
  String get continueButton => 'Continua';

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
  String get marketTitle => 'Negozio';

  @override
  String get marketInventory => 'Le mie carte';

  @override
  String get marketEarn => 'Ottieni carte';

  @override
  String get marketRefill =>
      'Le carte si ottengono con gli obiettivi. Nessuna ricarica automatica.';

  @override
  String get marketUnavailable => 'Acquisti e annunci non ancora disponibili.';

  @override
  String get marketBuy => 'Acquista';

  @override
  String get analyticsConsentTitle =>
      'Analisi di utilizzo e rapporti sugli arresti anomali';

  @override
  String get analyticsConsentDetail =>
      'Condividi con Firebase gli avvii del gioco, i tentativi dei livelli, gli acquisti completati, le impressioni degli annunci con premio, la lingua dell’app, la regione del dispositivo e i dettagli tecnici degli arresti anomali. OKIVA non invia il tuo nome, la tua e-mail o la posizione GPS. Puoi cambiare questa scelta in qualsiasi momento.';
}
