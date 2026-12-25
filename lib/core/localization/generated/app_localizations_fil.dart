// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get pathAlreadyClear =>
      'Maluwag na ang daan ng palasong ito. Pumili ng ibang palaso.';

  @override
  String get winTitle => '🎉 Ang galing!';

  @override
  String winBody(String level) {
    return 'Natapos ang level $level. Handa ka na ba sa susunod na hamon?';
  }

  @override
  String get noLivesTitle => 'Magpahinga muna 💜';

  @override
  String get noLivesBody =>
      'Ubos na ang buhay. Magsimula ulit nang libre o manood ng reward ad para sa 3 buhay.';

  @override
  String get restart => 'Ulitin';

  @override
  String get watchAd => 'Manood ng ad +3';

  @override
  String get tapTarget => 'I-tap ang target na palaso sa board';

  @override
  String get progressError => 'Hindi ma-load ang progreso';

  @override
  String get musicDetail => 'Musika sa menu at laro';

  @override
  String get effectsDetail => 'Tunog ng paggalaw ng palaso at pagdiriwang';

  @override
  String get storageNotice =>
      'OKIVA • Fizosoft\nNaka-save sa device na ito ang progreso at mga help card. Hindi pa aktibo ang ads, purchases, at Play Games.';

  @override
  String get achievementFirst => 'Unang Hakbang';

  @override
  String get achievementFirstDetail => 'Tapusin ang 1 level';

  @override
  String get achievementWarmup => 'Pampainit';

  @override
  String get achievementWarmupDetail => 'Tapusin ang 25 level';

  @override
  String get achievementMaster => 'Dalubhasa sa Palaso';

  @override
  String get achievementMasterDetail => 'Tapusin ang 100 level';

  @override
  String get achievementPersistent => 'Masipag na Manlalaro';

  @override
  String get achievementPersistentDetail => 'Tapusin ang 250 level';

  @override
  String get achievementFourHundred => 'Apat na Raan';

  @override
  String get achievementFourHundredDetail => 'Tapusin ang 400 level';

  @override
  String get achievementSixHundred => 'Anim na Raan';

  @override
  String get achievementSixHundredDetail => 'Tapusin ang 600 level';

  @override
  String get achievementMoves => 'Mahusay na Galaw';

  @override
  String get achievementMovesDetail =>
      'Gumawa ng 500 matagumpay na galaw ng palaso';

  @override
  String get achievementHints => 'Mapagtanong na Isip';

  @override
  String get achievementHintsDetail => 'Gumamit ng 10 hint';

  @override
  String get allTiers => 'Lahat';

  @override
  String get tier1 => 'Panimula';

  @override
  String get tier2 => 'Madali';

  @override
  String get tier3 => 'Katamtaman';

  @override
  String get tier4 => 'Mahirap';

  @override
  String get tier5 => 'Eksperto';

  @override
  String get play => 'Maglaro';

  @override
  String get levels => 'Mga Antas';

  @override
  String get achievements => 'Mga Nakamit';

  @override
  String get settings => 'Mga Setting';

  @override
  String get music => 'Musika';

  @override
  String get effects => 'Mga Sound Effect';

  @override
  String get theme => 'Tema';

  @override
  String get language => 'Wika';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Maliwanag';

  @override
  String get dark => 'Madilim';

  @override
  String get subtitle => 'Isang tap. Walang katapusang posibilidad.';

  @override
  String get instructions => 'I-tap ang palasong may maluwag na daan!';

  @override
  String get level => 'Antas';

  @override
  String get remaining => 'Natitirang mga palaso';

  @override
  String get lives => 'Mga Buhay';

  @override
  String get hint => 'Pahiwatig';

  @override
  String get eraser => 'Pambura';

  @override
  String get clear => 'Linisin ang Daan';

  @override
  String get cancel => 'Kanselahin';

  @override
  String get completed => 'mga level na natapos';

  @override
  String get back => 'Bumalik';

  @override
  String get soundSettings => 'Tunog at hitsura';

  @override
  String get motion => 'Bawasan ang galaw';

  @override
  String get motionDetail => 'Paikliin ang mga animation';

  @override
  String levelCompleteTitle(String level) {
    return 'Kumpleto ang Level $level';
  }

  @override
  String get nextLevel => 'Susunod na level';

  @override
  String get playAgain => 'Maglaro muli';

  @override
  String get mainMenu => 'Pangunahing menu';

  @override
  String get allLevelsComplete => 'Kumpleto na ang lahat ng level';

  @override
  String get breakableTutorial =>
      'I-tap nang dalawang beses ang basag na bato para mabuksan ang daan.';

  @override
  String get rotatingTutorial =>
      'I-tap ang nakaharang na umiikot na palaso para baligtarin ang direksyon.';

  @override
  String get achievementStoneBreaker => 'Tagabasag ng Bato';

  @override
  String get achievementArrowTurner => 'Tagabaligtad ng Palaso';

  @override
  String get achievementCombo => 'Dalubhasa sa Kombinasyon';

  @override
  String get claimReward => 'Kunin';

  @override
  String get rewardClaimed => 'Nakuha na';

  @override
  String get continueButton => 'Magpatuloy';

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
  String get marketTitle => 'Tindahan';

  @override
  String get marketInventory => 'Mga card ko';

  @override
  String get marketEarn => 'Kumita ng card';

  @override
  String get marketRefill =>
      'Nakukuha ang mga card sa mga achievement. Walang awtomatikong refill.';

  @override
  String get marketUnavailable =>
      'Hindi pa available ang pagbili at mga ad ng card.';

  @override
  String get marketBuy => 'Bilhin';

  @override
  String get analyticsConsentTitle =>
      'Analytics ng paggamit at mga ulat ng pag-crash';

  @override
  String get analyticsConsentDetail =>
      'Ibahagi sa Firebase ang pagsisimula ng laro, mga pagsubok sa level, mga natapos na pagbili, mga ipinakitang reward ad, wika ng app, rehiyon ng device, at mga teknikal na detalye ng pag-crash. Hindi ipinapadala ng OKIVA ang iyong pangalan, email, o lokasyon ng GPS. Maaari mong baguhin ito anumang oras.';
}
