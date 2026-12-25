// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get pathAlreadyClear =>
      'این پیکان از قبل مسیر بازی دارد. پیکان دیگری را لمس کنید.';

  @override
  String get winTitle => '🎉 آفرین!';

  @override
  String winBody(String level) {
    return 'مرحله $level تمام شد. برای ماجراجویی بعدی آماده‌اید؟';
  }

  @override
  String get noLivesTitle => 'کمی استراحت کنید 💜';

  @override
  String get noLivesBody =>
      'جان‌ها تمام شد. رایگان از نو شروع کنید یا با دیدن تبلیغ پاداش‌دار ۳ جان بگیرید.';

  @override
  String get restart => 'شروع دوباره';

  @override
  String get watchAd => 'تماشای تبلیغ +۳';

  @override
  String get tapTarget => 'پیکان موردنظر را روی صفحه لمس کنید';

  @override
  String get progressError => 'بارگیری پیشرفت ممکن نشد';

  @override
  String get musicDetail => 'موسیقی منو و بازی';

  @override
  String get effectsDetail => 'صدای حرکت پیکان‌ها و جشن';

  @override
  String get storageNotice =>
      'OKIVA • Fizosoft\nپیشرفت و کارت‌های کمکی در این دستگاه ذخیره می‌شوند. تبلیغات، خریدها و Play Games هنوز فعال نیستند.';

  @override
  String get achievementFirst => 'قدم اول';

  @override
  String get achievementFirstDetail => 'تکمیل ۱ مرحله';

  @override
  String get achievementWarmup => 'گرم کردن';

  @override
  String get achievementWarmupDetail => 'تکمیل ۲۵ مرحله';

  @override
  String get achievementMaster => 'استاد پیکان‌ها';

  @override
  String get achievementMasterDetail => 'تکمیل ۱۰۰ مرحله';

  @override
  String get achievementPersistent => 'بازیکن پیگیر';

  @override
  String get achievementPersistentDetail => 'تکمیل ۲۵۰ مرحله';

  @override
  String get achievementFourHundred => 'چهارصد';

  @override
  String get achievementFourHundredDetail => 'تکمیل ۴۰۰ مرحله';

  @override
  String get achievementSixHundred => 'ششصد';

  @override
  String get achievementSixHundredDetail => 'تکمیل ۶۰۰ مرحله';

  @override
  String get achievementMoves => 'حرکت‌های روان';

  @override
  String get achievementMovesDetail => 'انجام ۵۰۰ حرکت موفق پیکان';

  @override
  String get achievementHints => 'ذهن کنجکاو';

  @override
  String get achievementHintsDetail => 'استفاده از ۱۰ راهنمایی';

  @override
  String get allTiers => 'همه';

  @override
  String get tier1 => 'مبتدی';

  @override
  String get tier2 => 'آسان';

  @override
  String get tier3 => 'متوسط';

  @override
  String get tier4 => 'سخت';

  @override
  String get tier5 => 'حرفه‌ای';

  @override
  String get play => 'بازی کن';

  @override
  String get levels => 'مراحل';

  @override
  String get achievements => 'دستاوردها';

  @override
  String get settings => 'تنظیمات';

  @override
  String get music => 'موسیقی';

  @override
  String get effects => 'جلوه‌های صوتی';

  @override
  String get theme => 'پوسته';

  @override
  String get language => 'زبان';

  @override
  String get system => 'سیستم';

  @override
  String get light => 'روشن';

  @override
  String get dark => 'تیره';

  @override
  String get subtitle => 'یک لمس. امکانات بی‌پایان.';

  @override
  String get instructions => 'پیکانی را لمس کنید که مسیرش باز است!';

  @override
  String get level => 'مرحله';

  @override
  String get remaining => 'تیرهای باقی‌مانده';

  @override
  String get lives => 'جان‌ها';

  @override
  String get hint => 'راهنمایی';

  @override
  String get eraser => 'پاک‌کن';

  @override
  String get clear => 'باز کردن مسیر';

  @override
  String get cancel => 'لغو';

  @override
  String get completed => 'مرحله تکمیل شده';

  @override
  String get back => 'بازگشت';

  @override
  String get soundSettings => 'صدا و ظاهر';

  @override
  String get motion => 'کاهش حرکت';

  @override
  String get motionDetail => 'کوتاه کردن پویانمایی‌ها';

  @override
  String levelCompleteTitle(String level) {
    return 'مرحلهٔ $level کامل شد';
  }

  @override
  String get nextLevel => 'مرحلهٔ بعد';

  @override
  String get playAgain => 'دوباره بازی کن';

  @override
  String get mainMenu => 'منوی اصلی';

  @override
  String get allLevelsComplete => 'همهٔ مراحل کامل شد';

  @override
  String get breakableTutorial =>
      'برای شکستن سنگ ترک‌خورده و باز شدن راه، دو بار روی آن بزنید.';

  @override
  String get rotatingTutorial =>
      'روی پیکان چرخان مسدود ضربه بزنید تا جهتش برعکس شود.';

  @override
  String get achievementStoneBreaker => 'سنگ‌شکن';

  @override
  String get achievementArrowTurner => 'تغییردهنده جهت پیکان';

  @override
  String get achievementCombo => 'استاد ترکیب';

  @override
  String get claimReward => 'دریافت';

  @override
  String get rewardClaimed => 'دریافت شد';

  @override
  String get continueButton => 'ادامه';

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
  String get marketTitle => 'فروشگاه';

  @override
  String get marketInventory => 'کارت‌های من';

  @override
  String get marketEarn => 'دریافت کارت';

  @override
  String get marketRefill =>
      'کارت‌ها از دستاوردها به دست می‌آیند. شارژ خودکار وجود ندارد.';

  @override
  String get marketUnavailable => 'خرید و تبلیغات کارت هنوز فعال نیست.';

  @override
  String get marketBuy => 'خرید';

  @override
  String get analyticsConsentTitle => 'تحلیل استفاده و گزارش خرابی';

  @override
  String get analyticsConsentDetail =>
      'شروع بازی، تلاش برای مراحل، خریدهای تکمیل‌شده، نمایش تبلیغ‌های پاداش‌دار، زبان برنامه، منطقه دستگاه و جزئیات فنی خرابی را با Firebase به‌اشتراک بگذارید. OKIVA نام، ایمیل یا موقعیت GPS شما را ارسال نمی‌کند. هر زمان می‌توانید این انتخاب را تغییر دهید.';
}
