// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get pathAlreadyClear =>
      'इस तीर का रास्ता पहले से साफ़ है। किसी दूसरे तीर पर टैप करें।';

  @override
  String get winTitle => '🎉 बहुत बढ़िया!';

  @override
  String winBody(String level) {
    return 'स्तर $level पूरा हुआ। अगली चुनौती के लिए तैयार हैं?';
  }

  @override
  String get noLivesTitle => 'थोड़ा आराम करें 💜';

  @override
  String get noLivesBody =>
      'आपके जीवन समाप्त हो गए हैं। मुफ़्त में फिर शुरू करें या विज्ञापन देखकर 3 जीवन पाएँ।';

  @override
  String get restart => 'फिर शुरू करें';

  @override
  String get watchAd => 'विज्ञापन देखें +3';

  @override
  String get tapTarget => 'बोर्ड पर चुने हुए तीर पर टैप करें';

  @override
  String get progressError => 'प्रगति लोड नहीं हो सकी';

  @override
  String get musicDetail => 'मेनू और खेल का संगीत';

  @override
  String get effectsDetail => 'तीरों की चाल और जीत की ध्वनियाँ';

  @override
  String get storageNotice =>
      'OKIVA • Fizosoft\nप्रगति और सहायता कार्ड इस डिवाइस पर सहेजे जाते हैं। विज्ञापन, खरीदारी और Play Games अभी चालू नहीं हैं।';

  @override
  String get achievementFirst => 'पहला कदम';

  @override
  String get achievementFirstDetail => '1 स्तर पूरे करें';

  @override
  String get achievementWarmup => 'अभ्यास';

  @override
  String get achievementWarmupDetail => '25 स्तर पूरे करें';

  @override
  String get achievementMaster => 'तीरों का उस्ताद';

  @override
  String get achievementMasterDetail => '100 स्तर पूरे करें';

  @override
  String get achievementPersistent => 'दृढ़ खिलाड़ी';

  @override
  String get achievementPersistentDetail => '250 स्तर पूरे करें';

  @override
  String get achievementFourHundred => 'चार सौ';

  @override
  String get achievementFourHundredDetail => '400 स्तर पूरे करें';

  @override
  String get achievementSixHundred => 'छह सौ';

  @override
  String get achievementSixHundredDetail => '600 स्तर पूरे करें';

  @override
  String get achievementMoves => 'सहज चालें';

  @override
  String get achievementMovesDetail => 'तीरों की 500 सफल चालें चलें';

  @override
  String get achievementHints => 'जिज्ञासु मन';

  @override
  String get achievementHintsDetail => '10 संकेत उपयोग करें';

  @override
  String get allTiers => 'सभी';

  @override
  String get tier1 => 'शुरुआती';

  @override
  String get tier2 => 'आसान';

  @override
  String get tier3 => 'मध्यम';

  @override
  String get tier4 => 'कठिन';

  @override
  String get tier5 => 'विशेषज्ञ';

  @override
  String get play => 'खेलें!';

  @override
  String get levels => 'स्तर';

  @override
  String get achievements => 'उपलब्धियाँ';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get music => 'संगीत';

  @override
  String get effects => 'ध्वनि प्रभाव';

  @override
  String get theme => 'रूप';

  @override
  String get language => 'भाषा';

  @override
  String get system => 'सिस्टम';

  @override
  String get light => 'हल्का';

  @override
  String get dark => 'गहरा';

  @override
  String get subtitle => 'एक टैप, अनगिनत संभावनाएँ।';

  @override
  String get instructions => 'खुले रास्ते वाले तीर को छुएँ!';

  @override
  String get level => 'स्तर';

  @override
  String get remaining => 'बचे हुए तीर';

  @override
  String get lives => 'जीवन';

  @override
  String get hint => 'संकेत';

  @override
  String get eraser => 'इरेज़र';

  @override
  String get clear => 'रास्ता साफ़ करें';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get completed => 'पूरे किए गए स्तर';

  @override
  String get back => 'वापस';

  @override
  String get soundSettings => 'ध्वनि और रूप';

  @override
  String get motion => 'कम गति';

  @override
  String get motionDetail => 'एनिमेशन छोटा करें';

  @override
  String levelCompleteTitle(String level) {
    return 'लेवल $level पूरा हुआ';
  }

  @override
  String get nextLevel => 'अगला लेवल';

  @override
  String get playAgain => 'फिर से खेलें';

  @override
  String get mainMenu => 'मुख्य मेन्यू';

  @override
  String get allLevelsComplete => 'सभी लेवल पूरे हुए';

  @override
  String get breakableTutorial =>
      'दरार वाले पत्थर को दो बार टैप करके रास्ता खोलें।';

  @override
  String get rotatingTutorial =>
      'रुके हुए घूमने वाले तीर को टैप करके उसकी दिशा उलटें।';

  @override
  String get achievementStoneBreaker => 'पत्थर तोड़ने वाला';

  @override
  String get achievementArrowTurner => 'तीर मोड़ने वाला';

  @override
  String get achievementCombo => 'संयोजन विशेषज्ञ';

  @override
  String get claimReward => 'प्राप्त करें';

  @override
  String get rewardClaimed => 'प्राप्त हुआ';

  @override
  String get continueButton => 'जारी रखें';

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
  String get marketTitle => 'दुकान';

  @override
  String get marketInventory => 'मेरे कार्ड';

  @override
  String get marketEarn => 'कार्ड कमाएँ';

  @override
  String get marketRefill =>
      'कार्ड उपलब्धियों से मिलते हैं। स्वतः रीफ़िल नहीं है।';

  @override
  String get marketUnavailable => 'खरीद और कार्ड विज्ञापन अभी उपलब्ध नहीं हैं।';

  @override
  String get marketBuy => 'खरीदें';

  @override
  String get analyticsConsentTitle => 'उपयोग विश्लेषण और क्रैश रिपोर्ट';

  @override
  String get analyticsConsentDetail =>
      'गेम शुरू होने, स्तर खेलने के प्रयासों, पूरी हुई खरीदारी, रिवॉर्ड विज्ञापन दिखने, ऐप की भाषा, डिवाइस क्षेत्र और तकनीकी क्रैश विवरण को Firebase के साथ साझा करें। OKIVA आपका नाम, ईमेल या GPS स्थान नहीं भेजता। आप यह विकल्प कभी भी बदल सकते हैं।';
}
