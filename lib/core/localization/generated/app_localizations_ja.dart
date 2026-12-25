// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get pathAlreadyClear => 'この矢印の進路はすでに空いています。別の矢印をタップしてください。';

  @override
  String get winTitle => '🎉 よくできました！';

  @override
  String winBody(String level) {
    return 'レベル$levelクリア！次の冒険に進みますか？';
  }

  @override
  String get noLivesTitle => '少し休みましょう 💜';

  @override
  String get noLivesBody => 'ライフがなくなりました。無料でやり直すか、報酬広告を見てライフを3つ獲得できます。';

  @override
  String get restart => 'やり直す';

  @override
  String get watchAd => '広告を見る +3';

  @override
  String get tapTarget => 'ボード上の対象の矢印をタップ';

  @override
  String get progressError => '進行状況を読み込めませんでした';

  @override
  String get musicDetail => 'メニューとゲームの音楽';

  @override
  String get effectsDetail => '矢印の移動音とお祝いの音';

  @override
  String get storageNotice =>
      'OKIVA • Fizosoft\n進行状況とヘルプカードはこの端末に保存されます。広告、購入、Play Gamesはまだ有効ではありません。';

  @override
  String get achievementFirst => 'はじめの一歩';

  @override
  String get achievementFirstDetail => '1レベルをクリア';

  @override
  String get achievementWarmup => 'ウォームアップ';

  @override
  String get achievementWarmupDetail => '25レベルをクリア';

  @override
  String get achievementMaster => '矢印マスター';

  @override
  String get achievementMasterDetail => '100レベルをクリア';

  @override
  String get achievementPersistent => 'ねばり強いプレイヤー';

  @override
  String get achievementPersistentDetail => '250レベルをクリア';

  @override
  String get achievementFourHundred => '400達成';

  @override
  String get achievementFourHundredDetail => '400レベルをクリア';

  @override
  String get achievementSixHundred => '600達成';

  @override
  String get achievementSixHundredDetail => '600レベルをクリア';

  @override
  String get achievementMoves => 'スムーズな動き';

  @override
  String get achievementMovesDetail => '矢印を500回正しく動かす';

  @override
  String get achievementHints => '好奇心旺盛';

  @override
  String get achievementHintsDetail => 'ヒントを10回使う';

  @override
  String get allTiers => 'すべて';

  @override
  String get tier1 => '入門';

  @override
  String get tier2 => '簡単';

  @override
  String get tier3 => '普通';

  @override
  String get tier4 => '難しい';

  @override
  String get tier5 => '達人';

  @override
  String get play => 'プレイしよう！';

  @override
  String get levels => 'レベル';

  @override
  String get achievements => '実績';

  @override
  String get settings => '設定';

  @override
  String get music => '音楽';

  @override
  String get effects => '効果音';

  @override
  String get theme => '外観';

  @override
  String get language => '言語';

  @override
  String get system => 'システム';

  @override
  String get light => 'ライト';

  @override
  String get dark => 'ダーク';

  @override
  String get subtitle => 'ひとタップで広がる可能性。';

  @override
  String get instructions => '進める矢印をタップ！';

  @override
  String get level => 'レベル';

  @override
  String get remaining => '残りの矢印';

  @override
  String get lives => 'ライフ';

  @override
  String get hint => 'ヒント';

  @override
  String get eraser => '消しゴム';

  @override
  String get clear => '道を空ける';

  @override
  String get cancel => 'キャンセル';

  @override
  String get completed => 'クリアしたレベル';

  @override
  String get back => '戻る';

  @override
  String get soundSettings => '音と外観';

  @override
  String get motion => '動きを減らす';

  @override
  String get motionDetail => 'アニメーションを短く';

  @override
  String levelCompleteTitle(String level) {
    return 'レベル$levelクリア';
  }

  @override
  String get nextLevel => '次のレベル';

  @override
  String get playAgain => 'もう一度プレイ';

  @override
  String get mainMenu => 'メインメニュー';

  @override
  String get allLevelsComplete => 'すべてのレベルをクリア';

  @override
  String get breakableTutorial => 'ひび割れた石を2回タップして壊し、道を開こう。';

  @override
  String get rotatingTutorial => '動けない回転矢印をタップして向きを反転しよう。';

  @override
  String get achievementStoneBreaker => '石割り名人';

  @override
  String get achievementArrowTurner => '矢印反転名人';

  @override
  String get achievementCombo => 'コンボマスター';

  @override
  String get claimReward => '受け取る';

  @override
  String get rewardClaimed => '受取済み';

  @override
  String get continueButton => '続ける';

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
  String get marketTitle => 'ショップ';

  @override
  String get marketInventory => '所持カード';

  @override
  String get marketEarn => 'カードを獲得';

  @override
  String get marketRefill => 'カードは実績で獲得できます。時間による自動回復はありません。';

  @override
  String get marketUnavailable => '購入と広告による獲得はまだ利用できません。';

  @override
  String get marketBuy => '購入';

  @override
  String get analyticsConsentTitle => '利用状況の分析とクラッシュレポート';

  @override
  String get analyticsConsentDetail =>
      'ゲームの開始、レベルへの挑戦、完了した購入、報酬付き広告の表示、アプリの言語、端末の地域、技術的なクラッシュ情報をFirebaseと共有します。OKIVAは氏名、メールアドレス、GPS位置情報を送信しません。この設定はいつでも変更できます。';
}
