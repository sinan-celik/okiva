// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get pathAlreadyClear =>
      'This arrow already has a clear path. Tap another arrow.';

  @override
  String get winTitle => '🎉 Great job!';

  @override
  String winBody(String level) {
    return 'Level $level completed. Ready for the next adventure?';
  }

  @override
  String get noLivesTitle => 'Take a break 💜';

  @override
  String get noLivesBody =>
      'Out of lives. Restart for free or watch a rewarded ad for +3 lives.';

  @override
  String get restart => 'Restart';

  @override
  String get watchAd => 'Watch ad +3';

  @override
  String get tapTarget => 'Tap the target arrow on the board';

  @override
  String get progressError => 'Could not load progress';

  @override
  String get musicDetail => 'Menu and game music';

  @override
  String get effectsDetail => 'Arrow movement and celebration sounds';

  @override
  String get storageNotice =>
      'OKIVA • Fizosoft\nProgress and help cards are saved on this device. Ads, purchases and Play Games are not yet enabled.';

  @override
  String get achievementFirst => 'First Step';

  @override
  String get achievementFirstDetail => 'Complete 1 level';

  @override
  String get achievementWarmup => 'Warm-up';

  @override
  String get achievementWarmupDetail => 'Complete 25 levels';

  @override
  String get achievementMaster => 'Arrow Master';

  @override
  String get achievementMasterDetail => 'Complete 100 levels';

  @override
  String get achievementPersistent => 'Persistent Player';

  @override
  String get achievementPersistentDetail => 'Complete 250 levels';

  @override
  String get achievementFourHundred => 'Four Hundred';

  @override
  String get achievementFourHundredDetail => 'Complete 400 levels';

  @override
  String get achievementSixHundred => 'Six Hundred';

  @override
  String get achievementSixHundredDetail => 'Complete 600 levels';

  @override
  String get achievementMoves => 'Smooth Moves';

  @override
  String get achievementMovesDetail => 'Make 500 successful arrow moves';

  @override
  String get achievementHints => 'Curious Mind';

  @override
  String get achievementHintsDetail => 'Use 10 hints';

  @override
  String get allTiers => 'All';

  @override
  String get tier1 => 'Starter';

  @override
  String get tier2 => 'Easy';

  @override
  String get tier3 => 'Medium';

  @override
  String get tier4 => 'Hard';

  @override
  String get tier5 => 'Expert';

  @override
  String get play => 'Let’s play!';

  @override
  String get levels => 'Levels';

  @override
  String get achievements => 'Achievements';

  @override
  String get settings => 'Settings';

  @override
  String get music => 'Music';

  @override
  String get effects => 'Effects';

  @override
  String get theme => 'Appearance';

  @override
  String get language => 'Language';

  @override
  String get system => 'System';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get subtitle => 'One tap. Endless possibilities.';

  @override
  String get instructions => 'Tap an arrow with a clear path!';

  @override
  String get level => 'Level';

  @override
  String get remaining => 'ARROWS LEFT';

  @override
  String get lives => 'LIVES';

  @override
  String get hint => 'Hint';

  @override
  String get eraser => 'Eraser';

  @override
  String get clear => 'Clear Path';

  @override
  String get cancel => 'Cancel';

  @override
  String get completed => 'levels completed';

  @override
  String get back => 'Back';

  @override
  String get soundSettings => 'Sound and appearance';

  @override
  String get motion => 'Reduced motion';

  @override
  String get motionDetail => 'Shorten animations';

  @override
  String levelCompleteTitle(String level) {
    return 'Level $level complete';
  }

  @override
  String get nextLevel => 'Next level';

  @override
  String get playAgain => 'Play again';

  @override
  String get mainMenu => 'Main menu';

  @override
  String get allLevelsComplete => 'All levels complete';

  @override
  String get breakableTutorial =>
      'Tap the cracked stone twice to break it and open the path.';

  @override
  String get rotatingTutorial =>
      'Tap a blocked rotating arrow to reverse its direction.';

  @override
  String get achievementStoneBreaker => 'Stone Breaker';

  @override
  String get achievementArrowTurner => 'Arrow Turner';

  @override
  String get achievementCombo => 'Combo Master';

  @override
  String get claimReward => 'Claim';

  @override
  String get rewardClaimed => 'Claimed';

  @override
  String get continueButton => 'Continue';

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
  String get marketTitle => 'Market';

  @override
  String get marketInventory => 'My cards';

  @override
  String get marketEarn => 'Earn cards';

  @override
  String get marketRefill =>
      'Cards are earned from achievements. No automatic timed refill is active.';

  @override
  String get marketUnavailable => 'Purchases and card ads are not enabled yet.';

  @override
  String get marketBuy => 'Buy';

  @override
  String get analyticsConsentTitle => 'Usage analytics and crash reports';

  @override
  String get analyticsConsentDetail =>
      'Share game starts, level attempts, completed purchases, rewarded-ad impressions, your app language, device region, and technical crash details with Firebase. OKIVA does not send your name, email, or GPS location. You can change this choice anytime.';
}
