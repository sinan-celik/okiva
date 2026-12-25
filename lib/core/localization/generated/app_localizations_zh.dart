// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get pathAlreadyClear => '这支箭的路径已经畅通。请点击另一支箭。';

  @override
  String get winTitle => '🎉 太棒了！';

  @override
  String winBody(String level) {
    return '已完成第$level关。准备好迎接下一次冒险了吗？';
  }

  @override
  String get noLivesTitle => '休息一下吧 💜';

  @override
  String get noLivesBody => '生命已用完。可免费重新开始，或观看奖励广告获得3条生命。';

  @override
  String get restart => '重新开始';

  @override
  String get watchAd => '观看广告 +3';

  @override
  String get tapTarget => '点击棋盘上的目标箭头';

  @override
  String get progressError => '无法加载进度';

  @override
  String get musicDetail => '菜单和游戏音乐';

  @override
  String get effectsDetail => '箭头移动和庆祝音效';

  @override
  String get storageNotice =>
      'OKIVA • Fizosoft\n进度和帮助卡保存在此设备上。广告、购买和 Play Games 尚未启用。';

  @override
  String get achievementFirst => '第一步';

  @override
  String get achievementFirstDetail => '完成1关';

  @override
  String get achievementWarmup => '热身';

  @override
  String get achievementWarmupDetail => '完成25关';

  @override
  String get achievementMaster => '箭头大师';

  @override
  String get achievementMasterDetail => '完成100关';

  @override
  String get achievementPersistent => '坚持不懈';

  @override
  String get achievementPersistentDetail => '完成250关';

  @override
  String get achievementFourHundred => '四百关';

  @override
  String get achievementFourHundredDetail => '完成400关';

  @override
  String get achievementSixHundred => '六百关';

  @override
  String get achievementSixHundredDetail => '完成600关';

  @override
  String get achievementMoves => '流畅操作';

  @override
  String get achievementMovesDetail => '成功移动箭头500次';

  @override
  String get achievementHints => '好奇之心';

  @override
  String get achievementHintsDetail => '使用10次提示';

  @override
  String get allTiers => '全部';

  @override
  String get tier1 => '入门';

  @override
  String get tier2 => '简单';

  @override
  String get tier3 => '中等';

  @override
  String get tier4 => '困难';

  @override
  String get tier5 => '专家';

  @override
  String get play => '开始游戏！';

  @override
  String get levels => '关卡';

  @override
  String get achievements => '成就';

  @override
  String get settings => '设置';

  @override
  String get music => '音乐';

  @override
  String get effects => '音效';

  @override
  String get theme => '外观';

  @override
  String get language => '语言';

  @override
  String get system => '系统';

  @override
  String get light => '浅色';

  @override
  String get dark => '深色';

  @override
  String get subtitle => '轻点一下，无限可能。';

  @override
  String get instructions => '点击前方畅通的箭头！';

  @override
  String get level => '关卡';

  @override
  String get remaining => '剩余箭头';

  @override
  String get lives => '生命';

  @override
  String get hint => '提示';

  @override
  String get eraser => '橡皮擦';

  @override
  String get clear => '清除障碍';

  @override
  String get cancel => '取消';

  @override
  String get completed => '已完成关卡';

  @override
  String get back => '返回';

  @override
  String get soundSettings => '声音与外观';

  @override
  String get motion => '减少动态效果';

  @override
  String get motionDetail => '缩短动画';

  @override
  String levelCompleteTitle(String level) {
    return '第$level关完成';
  }

  @override
  String get nextLevel => '下一关';

  @override
  String get playAgain => '再玩一次';

  @override
  String get mainMenu => '主菜单';

  @override
  String get allLevelsComplete => '已完成全部关卡';

  @override
  String get breakableTutorial => '点击裂开的石块两次，将其击碎并打开通路。';

  @override
  String get rotatingTutorial => '点击受阻的旋转箭头以反转方向。';

  @override
  String get achievementStoneBreaker => '碎石达人';

  @override
  String get achievementArrowTurner => '箭头转向达人';

  @override
  String get achievementCombo => '组合大师';

  @override
  String get claimReward => '领取';

  @override
  String get rewardClaimed => '已领取';

  @override
  String get continueButton => '继续';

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
  String get marketTitle => '商店';

  @override
  String get marketInventory => '我的卡片';

  @override
  String get marketEarn => '获取卡片';

  @override
  String get marketRefill => '通过成就获得卡片。没有定时自动补充。';

  @override
  String get marketUnavailable => '购买和卡片广告暂不可用。';

  @override
  String get marketBuy => '购买';

  @override
  String get analyticsConsentTitle => '使用情况分析与崩溃报告';

  @override
  String get analyticsConsentDetail =>
      '与 Firebase 分享游戏启动、关卡尝试、已完成的购买、激励广告展示、应用语言、设备区域和技术崩溃详情。OKIVA 不会发送你的姓名、电子邮件或 GPS 位置。你可以随时更改此选项。';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get pathAlreadyClear => '這支箭的路徑已經暢通。請點擊另一支箭。';

  @override
  String get winTitle => '🎉 太棒了！';

  @override
  String winBody(String level) {
    return '已完成第$level關。準備好迎接下一次冒險了嗎？';
  }

  @override
  String get noLivesTitle => '休息一下吧 💜';

  @override
  String get noLivesBody => '生命已用完。可免費重新開始，或觀看獎勵廣告獲得3條生命。';

  @override
  String get restart => '重新開始';

  @override
  String get watchAd => '觀看廣告 +3';

  @override
  String get tapTarget => '點擊棋盤上的目標箭頭';

  @override
  String get progressError => '無法載入進度';

  @override
  String get musicDetail => '選單與遊戲音樂';

  @override
  String get effectsDetail => '箭頭移動與慶祝音效';

  @override
  String get storageNotice =>
      'OKIVA • Fizosoft\n進度與幫助卡儲存在此裝置上。廣告、購買和 Play Games 尚未啟用。';

  @override
  String get achievementFirst => '第一步';

  @override
  String get achievementFirstDetail => '完成1關';

  @override
  String get achievementWarmup => '暖身';

  @override
  String get achievementWarmupDetail => '完成25關';

  @override
  String get achievementMaster => '箭頭大師';

  @override
  String get achievementMasterDetail => '完成100關';

  @override
  String get achievementPersistent => '堅持不懈';

  @override
  String get achievementPersistentDetail => '完成250關';

  @override
  String get achievementFourHundred => '四百關';

  @override
  String get achievementFourHundredDetail => '完成400關';

  @override
  String get achievementSixHundred => '六百關';

  @override
  String get achievementSixHundredDetail => '完成600關';

  @override
  String get achievementMoves => '流暢操作';

  @override
  String get achievementMovesDetail => '成功移動箭頭500次';

  @override
  String get achievementHints => '好奇之心';

  @override
  String get achievementHintsDetail => '使用10次提示';

  @override
  String get allTiers => '全部';

  @override
  String get tier1 => '入門';

  @override
  String get tier2 => '簡單';

  @override
  String get tier3 => '中等';

  @override
  String get tier4 => '困難';

  @override
  String get tier5 => '專家';

  @override
  String get play => '一起玩吧！';

  @override
  String get levels => '關卡';

  @override
  String get achievements => '成就';

  @override
  String get settings => '設定';

  @override
  String get music => '音樂';

  @override
  String get effects => '音效';

  @override
  String get theme => '外觀';

  @override
  String get language => '語言';

  @override
  String get system => '系統';

  @override
  String get light => '淺色';

  @override
  String get dark => '深色';

  @override
  String get subtitle => '輕輕一點，無限可能';

  @override
  String get instructions => '點擊路徑暢通的箭頭！';

  @override
  String get level => '關卡';

  @override
  String get remaining => '剩餘箭頭';

  @override
  String get lives => '生命';

  @override
  String get hint => '提示';

  @override
  String get eraser => '橡皮擦';

  @override
  String get clear => '清除障礙';

  @override
  String get cancel => '取消';

  @override
  String get completed => '已完成關卡';

  @override
  String get back => '返回';

  @override
  String get soundSettings => '聲音與外觀';

  @override
  String get motion => '減少動態效果';

  @override
  String get motionDetail => '縮短動畫';

  @override
  String levelCompleteTitle(String level) {
    return '第$level關完成';
  }

  @override
  String get nextLevel => '下一關';

  @override
  String get playAgain => '再玩一次';

  @override
  String get mainMenu => '主選單';

  @override
  String get allLevelsComplete => '已完成所有關卡';

  @override
  String get breakableTutorial => '點擊裂開的石塊兩次，將其擊碎並打開通路。';

  @override
  String get rotatingTutorial => '點擊受阻的旋轉箭頭以反轉方向。';

  @override
  String get achievementStoneBreaker => '碎石達人';

  @override
  String get achievementArrowTurner => '箭頭轉向達人';

  @override
  String get achievementCombo => '組合大師';

  @override
  String get claimReward => '領取';

  @override
  String get rewardClaimed => '已領取';

  @override
  String get continueButton => '繼續';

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
  String get marketTitle => '商店';

  @override
  String get marketInventory => '我的卡片';

  @override
  String get marketEarn => '獲取卡片';

  @override
  String get marketRefill => '透過成就獲得卡片。沒有定時自動補充。';

  @override
  String get marketUnavailable => '購買和卡片廣告暫不可用。';

  @override
  String get marketBuy => '購買';

  @override
  String get analyticsConsentTitle => '使用狀況分析與當機報告';

  @override
  String get analyticsConsentDetail =>
      '與 Firebase 分享遊戲啟動、關卡嘗試、已完成的購買、獎勵廣告曝光、應用程式語言、裝置地區及技術性當機詳細資料。OKIVA 不會傳送你的姓名、電子郵件或 GPS 位置。你可以隨時變更此選項。';
}
