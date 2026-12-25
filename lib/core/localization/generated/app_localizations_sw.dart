// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swahili (`sw`).
class AppLocalizationsSw extends AppLocalizations {
  AppLocalizationsSw([String locale = 'sw']) : super(locale);

  @override
  String get pathAlreadyClear =>
      'Mshale huu tayari una njia wazi. Gusa mshale mwingine.';

  @override
  String get winTitle => '🎉 Hongera!';

  @override
  String winBody(String level) {
    return 'Umekamilisha kiwango cha $level. Uko tayari kwa hatua inayofuata?';
  }

  @override
  String get noLivesTitle => 'Pumzika kidogo 💜';

  @override
  String get noLivesBody =>
      'Maisha yameisha. Anza upya bila malipo au tazama tangazo la zawadi upate maisha 3.';

  @override
  String get restart => 'Anza upya';

  @override
  String get watchAd => 'Tazama tangazo +3';

  @override
  String get tapTarget => 'Gusa mshale unaolengwa kwenye ubao';

  @override
  String get progressError => 'Imeshindikana kupakia maendeleo';

  @override
  String get musicDetail => 'Muziki wa menyu na mchezo';

  @override
  String get effectsDetail => 'Sauti za kusogeza mishale na kusherehekea';

  @override
  String get storageNotice =>
      'OKIVA • Fizosoft\nMaendeleo na kadi za msaada huhifadhiwa kwenye kifaa hiki. Matangazo, ununuzi na Play Games bado havijawashwa.';

  @override
  String get achievementFirst => 'Hatua ya Kwanza';

  @override
  String get achievementFirstDetail => 'Kamilisha kiwango 1';

  @override
  String get achievementWarmup => 'Mazoezi ya Mwanzo';

  @override
  String get achievementWarmupDetail => 'Kamilisha viwango 25';

  @override
  String get achievementMaster => 'Bingwa wa Mishale';

  @override
  String get achievementMasterDetail => 'Kamilisha viwango 100';

  @override
  String get achievementPersistent => 'Mchezaji Mwenye Bidii';

  @override
  String get achievementPersistentDetail => 'Kamilisha viwango 250';

  @override
  String get achievementFourHundred => 'Mia Nne';

  @override
  String get achievementFourHundredDetail => 'Kamilisha viwango 400';

  @override
  String get achievementSixHundred => 'Mia Sita';

  @override
  String get achievementSixHundredDetail => 'Kamilisha viwango 600';

  @override
  String get achievementMoves => 'Hatua Laini';

  @override
  String get achievementMovesDetail => 'Sogeza mishale mara 500 kwa mafanikio';

  @override
  String get achievementHints => 'Akili ya Udadisi';

  @override
  String get achievementHintsDetail => 'Tumia vidokezo 10';

  @override
  String get allTiers => 'Zote';

  @override
  String get tier1 => 'Mwanzo';

  @override
  String get tier2 => 'Rahisi';

  @override
  String get tier3 => 'Wastani';

  @override
  String get tier4 => 'Ngumu';

  @override
  String get tier5 => 'Mtaalamu';

  @override
  String get play => 'Cheza';

  @override
  String get levels => 'Viwango';

  @override
  String get achievements => 'Mafanikio';

  @override
  String get settings => 'Mipangilio';

  @override
  String get music => 'Muziki';

  @override
  String get effects => 'Athari za sauti';

  @override
  String get theme => 'Mandhari';

  @override
  String get language => 'Lugha';

  @override
  String get system => 'Mfumo';

  @override
  String get light => 'Angavu';

  @override
  String get dark => 'Giza';

  @override
  String get subtitle => 'Mguso mmoja. Uwezekano usio na mwisho.';

  @override
  String get instructions => 'Gusa mshale wenye njia wazi!';

  @override
  String get level => 'Kiwango';

  @override
  String get remaining => 'Mishale iliyobaki';

  @override
  String get lives => 'Maisha';

  @override
  String get hint => 'Kidokezo';

  @override
  String get eraser => 'Kifutio';

  @override
  String get clear => 'Fungua Njia';

  @override
  String get cancel => 'Ghairi';

  @override
  String get completed => 'viwango vimekamilika';

  @override
  String get back => 'Rudi';

  @override
  String get soundSettings => 'Sauti na mwonekano';

  @override
  String get motion => 'Punguza mwendo';

  @override
  String get motionDetail => 'Fupisha uhuishaji';

  @override
  String levelCompleteTitle(String level) {
    return 'Kiwango cha $level kimekamilika';
  }

  @override
  String get nextLevel => 'Kiwango kinachofuata';

  @override
  String get playAgain => 'Cheza tena';

  @override
  String get mainMenu => 'Menyu kuu';

  @override
  String get allLevelsComplete => 'Viwango vyote vimekamilika';

  @override
  String get breakableTutorial =>
      'Gusa jiwe lenye ufa mara mbili kulivunja na kufungua njia.';

  @override
  String get rotatingTutorial =>
      'Gusa mshale unaozunguka uliokwama ili kubadili mwelekeo wake.';

  @override
  String get achievementStoneBreaker => 'Mvunja Mawe';

  @override
  String get achievementArrowTurner => 'Mgeuza Mishale';

  @override
  String get achievementCombo => 'Bingwa wa Mchanganyiko';

  @override
  String get claimReward => 'Dai';

  @override
  String get rewardClaimed => 'Imedaiwa';

  @override
  String get continueButton => 'Endelea';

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
  String get marketTitle => 'Duka';

  @override
  String get marketInventory => 'Kadi zangu';

  @override
  String get marketEarn => 'Pata kadi';

  @override
  String get marketRefill =>
      'Kadi hupatikana kupitia mafanikio. Hakuna kujaza kiotomatiki.';

  @override
  String get marketUnavailable =>
      'Ununuzi na matangazo ya kadi bado hayapatikani.';

  @override
  String get marketBuy => 'Nunua';

  @override
  String get analyticsConsentTitle =>
      'Takwimu za matumizi na ripoti za hitilafu';

  @override
  String get analyticsConsentDetail =>
      'Shiriki na Firebase taarifa za kuanzisha mchezo, majaribio ya viwango, manunuzi yaliyokamilika, matangazo ya zawadi yaliyoonyeshwa, lugha ya programu, eneo la kifaa na maelezo ya hitilafu za kiufundi. OKIVA haitumi jina lako, barua pepe au eneo la GPS. Unaweza kubadilisha chaguo hili wakati wowote.';
}
