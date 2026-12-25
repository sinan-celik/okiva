// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get pathAlreadyClear => 'ทางของลูกศรนี้ว่างอยู่แล้ว แตะลูกศรอื่น';

  @override
  String get winTitle => '🎉 เก่งมาก!';

  @override
  String winBody(String level) {
    return 'ผ่านด่าน $level แล้ว พร้อมผจญภัยต่อหรือยัง?';
  }

  @override
  String get noLivesTitle => 'พักสักหน่อย 💜';

  @override
  String get noLivesBody =>
      'หัวใจหมดแล้ว เริ่มใหม่ได้ฟรี หรือดูโฆษณารับรางวัลเพื่อรับหัวใจเพิ่ม 3 ดวง';

  @override
  String get restart => 'เริ่มใหม่';

  @override
  String get watchAd => 'ดูโฆษณา +3';

  @override
  String get tapTarget => 'แตะลูกศรเป้าหมายบนกระดาน';

  @override
  String get progressError => 'โหลดความคืบหน้าไม่ได้';

  @override
  String get musicDetail => 'เพลงเมนูและเกม';

  @override
  String get effectsDetail => 'เสียงลูกศรเคลื่อนที่และเสียงฉลอง';

  @override
  String get storageNotice =>
      'OKIVA • Fizosoft\nความคืบหน้าและการ์ดช่วยเหลือถูกบันทึกในอุปกรณ์นี้ โฆษณา การซื้อ และ Play Games ยังไม่เปิดใช้งาน';

  @override
  String get achievementFirst => 'ก้าวแรก';

  @override
  String get achievementFirstDetail => 'ผ่าน 1 ด่าน';

  @override
  String get achievementWarmup => 'อุ่นเครื่อง';

  @override
  String get achievementWarmupDetail => 'ผ่าน 25 ด่าน';

  @override
  String get achievementMaster => 'ปรมาจารย์ลูกศร';

  @override
  String get achievementMasterDetail => 'ผ่าน 100 ด่าน';

  @override
  String get achievementPersistent => 'ผู้เล่นมุ่งมั่น';

  @override
  String get achievementPersistentDetail => 'ผ่าน 250 ด่าน';

  @override
  String get achievementFourHundred => 'สี่ร้อย';

  @override
  String get achievementFourHundredDetail => 'ผ่าน 400 ด่าน';

  @override
  String get achievementSixHundred => 'หกร้อย';

  @override
  String get achievementSixHundredDetail => 'ผ่าน 600 ด่าน';

  @override
  String get achievementMoves => 'เคลื่อนไหวลื่นไหล';

  @override
  String get achievementMovesDetail => 'ขยับลูกศรสำเร็จ 500 ครั้ง';

  @override
  String get achievementHints => 'ใจใฝ่รู้';

  @override
  String get achievementHintsDetail => 'ใช้คำใบ้ 10 ครั้ง';

  @override
  String get allTiers => 'ทั้งหมด';

  @override
  String get tier1 => 'เริ่มต้น';

  @override
  String get tier2 => 'ง่าย';

  @override
  String get tier3 => 'ปานกลาง';

  @override
  String get tier4 => 'ยาก';

  @override
  String get tier5 => 'ผู้เชี่ยวชาญ';

  @override
  String get play => 'มาเล่นกัน!';

  @override
  String get levels => 'ด่าน';

  @override
  String get achievements => 'ความสำเร็จ';

  @override
  String get settings => 'ตั้งค่า';

  @override
  String get music => 'เพลง';

  @override
  String get effects => 'เอฟเฟกต์เสียง';

  @override
  String get theme => 'รูปลักษณ์';

  @override
  String get language => 'ภาษา';

  @override
  String get system => 'ระบบ';

  @override
  String get light => 'สว่าง';

  @override
  String get dark => 'มืด';

  @override
  String get subtitle => 'แตะครั้งเดียว สนุกไม่สิ้นสุด';

  @override
  String get instructions => 'แตะลูกศรที่ไม่มีสิ่งกีดขวาง!';

  @override
  String get level => 'ด่าน';

  @override
  String get remaining => 'ลูกศรที่เหลือ';

  @override
  String get lives => 'หัวใจ';

  @override
  String get hint => 'คำใบ้';

  @override
  String get eraser => 'ยางลบ';

  @override
  String get clear => 'เปิดทาง';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get completed => 'ด่านที่ผ่านแล้ว';

  @override
  String get back => 'กลับ';

  @override
  String get soundSettings => 'เสียงและรูปลักษณ์';

  @override
  String get motion => 'ลดการเคลื่อนไหว';

  @override
  String get motionDetail => 'ลดระยะเวลาแอนิเมชัน';

  @override
  String levelCompleteTitle(String level) {
    return 'ผ่านด่าน $level แล้ว';
  }

  @override
  String get nextLevel => 'ด่านถัดไป';

  @override
  String get playAgain => 'เล่นอีกครั้ง';

  @override
  String get mainMenu => 'เมนูหลัก';

  @override
  String get allLevelsComplete => 'ผ่านครบทุกด่านแล้ว';

  @override
  String get breakableTutorial =>
      'แตะหินที่แตกร้าวสองครั้งเพื่อทำลายและเปิดทาง';

  @override
  String get rotatingTutorial => 'แตะลูกศรหมุนที่ติดขัดเพื่อกลับทิศทาง';

  @override
  String get achievementStoneBreaker => 'นักทุบหิน';

  @override
  String get achievementArrowTurner => 'นักกลับทิศลูกศร';

  @override
  String get achievementCombo => 'ปรมาจารย์คอมโบ';

  @override
  String get claimReward => 'รับรางวัล';

  @override
  String get rewardClaimed => 'รับแล้ว';

  @override
  String get continueButton => 'ดำเนินต่อ';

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
  String get marketTitle => 'ร้านค้า';

  @override
  String get marketInventory => 'การ์ดของฉัน';

  @override
  String get marketEarn => 'รับการ์ด';

  @override
  String get marketRefill => 'รับการ์ดจากความสำเร็จ ไม่มีการเติมอัตโนมัติ';

  @override
  String get marketUnavailable => 'การซื้อและโฆษณาการ์ดยังไม่พร้อมใช้งาน';

  @override
  String get marketBuy => 'ซื้อ';

  @override
  String get analyticsConsentTitle =>
      'การวิเคราะห์การใช้งานและรายงานข้อขัดข้อง';

  @override
  String get analyticsConsentDetail =>
      'แชร์ข้อมูลการเริ่มเกม การลองเล่นด่าน การซื้อที่สำเร็จ การแสดงโฆษณาที่มีรางวัล ภาษาแอป ภูมิภาคของอุปกรณ์ และรายละเอียดข้อขัดข้องทางเทคนิคกับ Firebase OKIVA จะไม่ส่งชื่อ อีเมล หรือตำแหน่ง GPS ของคุณ คุณเปลี่ยนตัวเลือกนี้ได้ทุกเมื่อ';
}
