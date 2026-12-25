// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get pathAlreadyClear =>
      'مسار هذا السهم خالٍ بالفعل. اضغط على سهم آخر.';

  @override
  String get winTitle => '🎉 أحسنت!';

  @override
  String winBody(String level) {
    return 'أكملت المستوى $level. هل أنت مستعد للمغامرة التالية؟';
  }

  @override
  String get noLivesTitle => 'لنأخذ استراحة 💜';

  @override
  String get noLivesBody =>
      'نفدت محاولاتك. أعد البدء مجانًا أو شاهد إعلانًا بمكافأة للحصول على 3 محاولات إضافية.';

  @override
  String get restart => 'إعادة البدء';

  @override
  String get watchAd => 'شاهد إعلانًا +3';

  @override
  String get tapTarget => 'اضغط على السهم المستهدف على اللوحة';

  @override
  String get progressError => 'تعذر تحميل التقدم';

  @override
  String get musicDetail => 'موسيقى القائمة واللعبة';

  @override
  String get effectsDetail => 'أصوات حركة الأسهم والاحتفال';

  @override
  String get storageNotice =>
      'OKIVA • Fizosoft\nيُحفظ التقدم وبطاقات المساعدة على هذا الجهاز. الإعلانات والمشتريات وPlay Games غير مفعّلة بعد.';

  @override
  String get achievementFirst => 'الخطوة الأولى';

  @override
  String get achievementFirstDetail => 'أكمل 1 مستوى';

  @override
  String get achievementWarmup => 'الإحماء';

  @override
  String get achievementWarmupDetail => 'أكمل 25 مستوى';

  @override
  String get achievementMaster => 'سيد الأسهم';

  @override
  String get achievementMasterDetail => 'أكمل 100 مستوى';

  @override
  String get achievementPersistent => 'لاعب مثابر';

  @override
  String get achievementPersistentDetail => 'أكمل 250 مستوى';

  @override
  String get achievementFourHundred => 'أربعمائة';

  @override
  String get achievementFourHundredDetail => 'أكمل 400 مستوى';

  @override
  String get achievementSixHundred => 'ستمائة';

  @override
  String get achievementSixHundredDetail => 'أكمل 600 مستوى';

  @override
  String get achievementMoves => 'حركات سلسة';

  @override
  String get achievementMovesDetail => 'نفّذ 500 حركة سهم ناجحة';

  @override
  String get achievementHints => 'عقل فضولي';

  @override
  String get achievementHintsDetail => 'استخدم 10 تلميحات';

  @override
  String get allTiers => 'الكل';

  @override
  String get tier1 => 'مبتدئ';

  @override
  String get tier2 => 'سهل';

  @override
  String get tier3 => 'متوسط';

  @override
  String get tier4 => 'صعب';

  @override
  String get tier5 => 'خبير';

  @override
  String get play => 'هيا نلعب!';

  @override
  String get levels => 'المستويات';

  @override
  String get achievements => 'الإنجازات';

  @override
  String get settings => 'الإعدادات';

  @override
  String get music => 'الموسيقى';

  @override
  String get effects => 'المؤثرات';

  @override
  String get theme => 'المظهر';

  @override
  String get language => 'اللغة';

  @override
  String get system => 'النظام';

  @override
  String get light => 'فاتح';

  @override
  String get dark => 'داكن';

  @override
  String get subtitle => 'لمسة واحدة، احتمالات كثيرة.';

  @override
  String get instructions => 'اضغط على سهم طريقه خالٍ!';

  @override
  String get level => 'المستوى';

  @override
  String get remaining => 'الأسهم المتبقية';

  @override
  String get lives => 'المحاولات';

  @override
  String get hint => 'تلميح';

  @override
  String get eraser => 'ممحاة';

  @override
  String get clear => 'إخلاء الطريق';

  @override
  String get cancel => 'إلغاء';

  @override
  String get completed => 'مستويات مكتملة';

  @override
  String get back => 'رجوع';

  @override
  String get soundSettings => 'الصوت والمظهر';

  @override
  String get motion => 'تقليل الحركة';

  @override
  String get motionDetail => 'تقليل مدة الرسوم';

  @override
  String levelCompleteTitle(String level) {
    return 'اكتمل المستوى $level';
  }

  @override
  String get nextLevel => 'المستوى التالي';

  @override
  String get playAgain => 'العب مجددًا';

  @override
  String get mainMenu => 'القائمة الرئيسية';

  @override
  String get allLevelsComplete => 'اكتملت جميع المستويات';

  @override
  String get breakableTutorial =>
      'اضغط على الحجر المتشقق مرتين لكسره وفتح الطريق.';

  @override
  String get rotatingTutorial => 'اضغط على السهم الدوار المحجوب لعكس اتجاهه.';

  @override
  String get achievementStoneBreaker => 'كسارة الحجارة';

  @override
  String get achievementArrowTurner => 'مغيّر اتجاه الأسهم';

  @override
  String get achievementCombo => 'خبير الآليات';

  @override
  String get claimReward => 'استلام';

  @override
  String get rewardClaimed => 'تم الاستلام';

  @override
  String get continueButton => 'متابعة';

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
  String get marketTitle => 'المتجر';

  @override
  String get marketInventory => 'بطاقاتي';

  @override
  String get marketEarn => 'اكسب بطاقات';

  @override
  String get marketRefill =>
      'تُكتسب البطاقات من الإنجازات. لا يوجد تجديد تلقائي.';

  @override
  String get marketUnavailable => 'الشراء وإعلانات البطاقات غير متاحين بعد.';

  @override
  String get marketBuy => 'شراء';

  @override
  String get analyticsConsentTitle => 'تحليلات الاستخدام وتقارير الأعطال';

  @override
  String get analyticsConsentDetail =>
      'شارك مع Firebase أحداث بدء اللعبة ومحاولات المراحل وعمليات الشراء المكتملة ومرات ظهور الإعلانات بمكافأة ولغة التطبيق ومنطقة الجهاز والتفاصيل التقنية للأعطال. لا ترسل OKIVA اسمك أو بريدك الإلكتروني أو موقع GPS. يمكنك تغيير هذا الاختيار في أي وقت.';
}
