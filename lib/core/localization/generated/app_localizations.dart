// ignore_for_file: deprecated_member_use

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fil.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sw.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fa'),
    Locale('fil'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('mr'),
    Locale('ms'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('sw'),
    Locale('ta'),
    Locale('te'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// No description provided for @pathAlreadyClear.
  ///
  /// In en, this message translates to:
  /// **'This arrow already has a clear path. Tap another arrow.'**
  String get pathAlreadyClear;

  /// No description provided for @winTitle.
  ///
  /// In en, this message translates to:
  /// **'🎉 Great job!'**
  String get winTitle;

  /// Level completion dialog
  ///
  /// In en, this message translates to:
  /// **'Level {level} completed. Ready for the next adventure?'**
  String winBody(String level);

  /// No description provided for @noLivesTitle.
  ///
  /// In en, this message translates to:
  /// **'Take a break 💜'**
  String get noLivesTitle;

  /// No description provided for @noLivesBody.
  ///
  /// In en, this message translates to:
  /// **'Out of lives. Restart for free or watch a rewarded ad for +3 lives.'**
  String get noLivesBody;

  /// No description provided for @restart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get restart;

  /// No description provided for @watchAd.
  ///
  /// In en, this message translates to:
  /// **'Watch ad +3'**
  String get watchAd;

  /// No description provided for @tapTarget.
  ///
  /// In en, this message translates to:
  /// **'Tap the target arrow on the board'**
  String get tapTarget;

  /// No description provided for @progressError.
  ///
  /// In en, this message translates to:
  /// **'Could not load progress'**
  String get progressError;

  /// No description provided for @musicDetail.
  ///
  /// In en, this message translates to:
  /// **'Menu and game music'**
  String get musicDetail;

  /// No description provided for @effectsDetail.
  ///
  /// In en, this message translates to:
  /// **'Arrow movement and celebration sounds'**
  String get effectsDetail;

  /// No description provided for @storageNotice.
  ///
  /// In en, this message translates to:
  /// **'OKIVA • Fizosoft\nProgress and help cards are saved on this device. Ads, purchases and Play Games are not yet enabled.'**
  String get storageNotice;

  /// No description provided for @achievementFirst.
  ///
  /// In en, this message translates to:
  /// **'First Step'**
  String get achievementFirst;

  /// No description provided for @achievementFirstDetail.
  ///
  /// In en, this message translates to:
  /// **'Complete 1 level'**
  String get achievementFirstDetail;

  /// No description provided for @achievementWarmup.
  ///
  /// In en, this message translates to:
  /// **'Warm-up'**
  String get achievementWarmup;

  /// No description provided for @achievementWarmupDetail.
  ///
  /// In en, this message translates to:
  /// **'Complete 25 levels'**
  String get achievementWarmupDetail;

  /// No description provided for @achievementMaster.
  ///
  /// In en, this message translates to:
  /// **'Arrow Master'**
  String get achievementMaster;

  /// No description provided for @achievementMasterDetail.
  ///
  /// In en, this message translates to:
  /// **'Complete 100 levels'**
  String get achievementMasterDetail;

  /// No description provided for @achievementPersistent.
  ///
  /// In en, this message translates to:
  /// **'Persistent Player'**
  String get achievementPersistent;

  /// No description provided for @achievementPersistentDetail.
  ///
  /// In en, this message translates to:
  /// **'Complete 250 levels'**
  String get achievementPersistentDetail;

  /// No description provided for @achievementFourHundred.
  ///
  /// In en, this message translates to:
  /// **'Four Hundred'**
  String get achievementFourHundred;

  /// No description provided for @achievementFourHundredDetail.
  ///
  /// In en, this message translates to:
  /// **'Complete 400 levels'**
  String get achievementFourHundredDetail;

  /// No description provided for @achievementSixHundred.
  ///
  /// In en, this message translates to:
  /// **'Six Hundred'**
  String get achievementSixHundred;

  /// No description provided for @achievementSixHundredDetail.
  ///
  /// In en, this message translates to:
  /// **'Complete 600 levels'**
  String get achievementSixHundredDetail;

  /// No description provided for @achievementMoves.
  ///
  /// In en, this message translates to:
  /// **'Smooth Moves'**
  String get achievementMoves;

  /// No description provided for @achievementMovesDetail.
  ///
  /// In en, this message translates to:
  /// **'Make 500 successful arrow moves'**
  String get achievementMovesDetail;

  /// No description provided for @achievementHints.
  ///
  /// In en, this message translates to:
  /// **'Curious Mind'**
  String get achievementHints;

  /// No description provided for @achievementHintsDetail.
  ///
  /// In en, this message translates to:
  /// **'Use 10 hints'**
  String get achievementHintsDetail;

  /// No description provided for @allTiers.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allTiers;

  /// No description provided for @tier1.
  ///
  /// In en, this message translates to:
  /// **'Starter'**
  String get tier1;

  /// No description provided for @tier2.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get tier2;

  /// No description provided for @tier3.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get tier3;

  /// No description provided for @tier4.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get tier4;

  /// No description provided for @tier5.
  ///
  /// In en, this message translates to:
  /// **'Expert'**
  String get tier5;

  /// No description provided for @play.
  ///
  /// In en, this message translates to:
  /// **'Let’s play!'**
  String get play;

  /// No description provided for @levels.
  ///
  /// In en, this message translates to:
  /// **'Levels'**
  String get levels;

  /// No description provided for @achievements.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get achievements;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @music.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get music;

  /// No description provided for @effects.
  ///
  /// In en, this message translates to:
  /// **'Effects'**
  String get effects;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get theme;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @subtitle.
  ///
  /// In en, this message translates to:
  /// **'One tap. Endless possibilities.'**
  String get subtitle;

  /// No description provided for @instructions.
  ///
  /// In en, this message translates to:
  /// **'Tap an arrow with a clear path!'**
  String get instructions;

  /// No description provided for @level.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get level;

  /// No description provided for @remaining.
  ///
  /// In en, this message translates to:
  /// **'ARROWS LEFT'**
  String get remaining;

  /// No description provided for @lives.
  ///
  /// In en, this message translates to:
  /// **'LIVES'**
  String get lives;

  /// No description provided for @hint.
  ///
  /// In en, this message translates to:
  /// **'Hint'**
  String get hint;

  /// No description provided for @eraser.
  ///
  /// In en, this message translates to:
  /// **'Eraser'**
  String get eraser;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear Path'**
  String get clear;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'levels completed'**
  String get completed;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @soundSettings.
  ///
  /// In en, this message translates to:
  /// **'Sound and appearance'**
  String get soundSettings;

  /// No description provided for @motion.
  ///
  /// In en, this message translates to:
  /// **'Reduced motion'**
  String get motion;

  /// No description provided for @motionDetail.
  ///
  /// In en, this message translates to:
  /// **'Shorten animations'**
  String get motionDetail;

  /// Title shown when a level is completed.
  ///
  /// In en, this message translates to:
  /// **'Level {level} complete'**
  String levelCompleteTitle(String level);

  /// No description provided for @nextLevel.
  ///
  /// In en, this message translates to:
  /// **'Next level'**
  String get nextLevel;

  /// No description provided for @playAgain.
  ///
  /// In en, this message translates to:
  /// **'Play again'**
  String get playAgain;

  /// No description provided for @mainMenu.
  ///
  /// In en, this message translates to:
  /// **'Main menu'**
  String get mainMenu;

  /// No description provided for @allLevelsComplete.
  ///
  /// In en, this message translates to:
  /// **'All levels complete'**
  String get allLevelsComplete;

  /// No description provided for @breakableTutorial.
  ///
  /// In en, this message translates to:
  /// **'Tap the cracked stone twice to break it and open the path.'**
  String get breakableTutorial;

  /// No description provided for @rotatingTutorial.
  ///
  /// In en, this message translates to:
  /// **'Tap a blocked rotating arrow to reverse its direction.'**
  String get rotatingTutorial;

  /// No description provided for @achievementStoneBreaker.
  ///
  /// In en, this message translates to:
  /// **'Stone Breaker'**
  String get achievementStoneBreaker;

  /// No description provided for @achievementArrowTurner.
  ///
  /// In en, this message translates to:
  /// **'Arrow Turner'**
  String get achievementArrowTurner;

  /// No description provided for @achievementCombo.
  ///
  /// In en, this message translates to:
  /// **'Combo Master'**
  String get achievementCombo;

  /// No description provided for @claimReward.
  ///
  /// In en, this message translates to:
  /// **'Claim'**
  String get claimReward;

  /// No description provided for @rewardClaimed.
  ///
  /// In en, this message translates to:
  /// **'Claimed'**
  String get rewardClaimed;

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// No description provided for @howToPlay.
  ///
  /// In en, this message translates to:
  /// **'How to play'**
  String get howToPlay;

  /// No description provided for @ruleBasic.
  ///
  /// In en, this message translates to:
  /// **'Tap an arrow with a clear path to send it off the board.'**
  String get ruleBasic;

  /// No description provided for @ruleFrozen.
  ///
  /// In en, this message translates to:
  /// **'Tap once to thaw a frozen arrow.'**
  String get ruleFrozen;

  /// No description provided for @ruleLinked.
  ///
  /// In en, this message translates to:
  /// **'A chained arrow waits until its linked arrow is removed.'**
  String get ruleLinked;

  /// No description provided for @ruleKey.
  ///
  /// In en, this message translates to:
  /// **'The key arrow unlocks the locked arrow when removed.'**
  String get ruleKey;

  /// No description provided for @ruleLocked.
  ///
  /// In en, this message translates to:
  /// **'A locked arrow cannot move until the key arrow is removed.'**
  String get ruleLocked;

  /// No description provided for @ruleStone.
  ///
  /// In en, this message translates to:
  /// **'Solid stones never move; plan around them.'**
  String get ruleStone;

  /// No description provided for @ruleBreakable.
  ///
  /// In en, this message translates to:
  /// **'Tap a cracked stone twice to break it and open a path.'**
  String get ruleBreakable;

  /// No description provided for @ruleRotate.
  ///
  /// In en, this message translates to:
  /// **'A rotating arrow can reverse direction when blocked.'**
  String get ruleRotate;

  /// No description provided for @marketTitle.
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get marketTitle;

  /// No description provided for @marketInventory.
  ///
  /// In en, this message translates to:
  /// **'My cards'**
  String get marketInventory;

  /// No description provided for @marketEarn.
  ///
  /// In en, this message translates to:
  /// **'Earn cards'**
  String get marketEarn;

  /// No description provided for @marketRefill.
  ///
  /// In en, this message translates to:
  /// **'Cards are earned from achievements. No automatic timed refill is active.'**
  String get marketRefill;

  /// No description provided for @marketUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Purchases and card ads are not enabled yet.'**
  String get marketUnavailable;

  /// No description provided for @marketBuy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get marketBuy;

  /// No description provided for @analyticsConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Usage analytics and crash reports'**
  String get analyticsConsentTitle;

  /// No description provided for @analyticsConsentDetail.
  ///
  /// In en, this message translates to:
  /// **'Share game starts, level attempts, completed purchases, rewarded-ad impressions, your app language, device region, and technical crash details with Firebase. OKIVA does not send your name, email, or GPS location. You can change this choice anytime.'**
  String get analyticsConsentDetail;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'de',
    'en',
    'es',
    'fa',
    'fil',
    'fr',
    'hi',
    'id',
    'it',
    'ja',
    'ko',
    'mr',
    'ms',
    'nl',
    'pl',
    'pt',
    'ro',
    'ru',
    'sw',
    'ta',
    'te',
    'th',
    'tr',
    'uk',
    'ur',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fil':
      return AppLocalizationsFil();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'mr':
      return AppLocalizationsMr();
    case 'ms':
      return AppLocalizationsMs();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sw':
      return AppLocalizationsSw();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
