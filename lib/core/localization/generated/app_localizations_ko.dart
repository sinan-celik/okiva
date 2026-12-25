// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get pathAlreadyClear => '이 화살표의 경로는 이미 비어 있습니다. 다른 화살표를 누르세요.';

  @override
  String get winTitle => '🎉 잘했어요!';

  @override
  String winBody(String level) {
    return '레벨 $level 완료! 다음 모험을 시작할까요?';
  }

  @override
  String get noLivesTitle => '잠깐 쉬어 가요 💜';

  @override
  String get noLivesBody =>
      '목숨이 모두 소진되었습니다. 무료로 다시 시작하거나 보상 광고를 보고 목숨 3개를 받으세요.';

  @override
  String get restart => '다시 시작';

  @override
  String get watchAd => '광고 보기 +3';

  @override
  String get tapTarget => '보드에서 대상 화살표를 누르세요';

  @override
  String get progressError => '진행 상황을 불러오지 못했습니다';

  @override
  String get musicDetail => '메뉴 및 게임 음악';

  @override
  String get effectsDetail => '화살표 이동 및 축하 효과음';

  @override
  String get storageNotice =>
      'OKIVA • Fizosoft\n진행 상황과 도움 카드는 이 기기에 저장됩니다. 광고, 구매 및 Play Games는 아직 활성화되지 않았습니다.';

  @override
  String get achievementFirst => '첫걸음';

  @override
  String get achievementFirstDetail => '레벨 1개 완료';

  @override
  String get achievementWarmup => '준비 운동';

  @override
  String get achievementWarmupDetail => '레벨 25개 완료';

  @override
  String get achievementMaster => '화살표 달인';

  @override
  String get achievementMasterDetail => '레벨 100개 완료';

  @override
  String get achievementPersistent => '끈기 있는 플레이어';

  @override
  String get achievementPersistentDetail => '레벨 250개 완료';

  @override
  String get achievementFourHundred => '400 달성';

  @override
  String get achievementFourHundredDetail => '레벨 400개 완료';

  @override
  String get achievementSixHundred => '600 달성';

  @override
  String get achievementSixHundredDetail => '레벨 600개 완료';

  @override
  String get achievementMoves => '부드러운 움직임';

  @override
  String get achievementMovesDetail => '화살표를 500번 성공적으로 움직이기';

  @override
  String get achievementHints => '호기심 많은 마음';

  @override
  String get achievementHintsDetail => '힌트 10번 사용';

  @override
  String get allTiers => '전체';

  @override
  String get tier1 => '입문';

  @override
  String get tier2 => '쉬움';

  @override
  String get tier3 => '보통';

  @override
  String get tier4 => '어려움';

  @override
  String get tier5 => '전문가';

  @override
  String get play => '게임 시작!';

  @override
  String get levels => '레벨';

  @override
  String get achievements => '업적';

  @override
  String get settings => '설정';

  @override
  String get music => '음악';

  @override
  String get effects => '효과음';

  @override
  String get theme => '테마';

  @override
  String get language => '언어';

  @override
  String get system => '시스템';

  @override
  String get light => '라이트';

  @override
  String get dark => '다크';

  @override
  String get subtitle => '한 번의 터치, 무한한 가능성.';

  @override
  String get instructions => '길이 열린 화살표를 터치하세요!';

  @override
  String get level => '레벨';

  @override
  String get remaining => '남은 화살표';

  @override
  String get lives => '생명';

  @override
  String get hint => '힌트';

  @override
  String get eraser => '지우개';

  @override
  String get clear => '길 비우기';

  @override
  String get cancel => '취소';

  @override
  String get completed => '완료한 레벨';

  @override
  String get back => '뒤로';

  @override
  String get soundSettings => '소리와 테마';

  @override
  String get motion => '움직임 줄이기';

  @override
  String get motionDetail => '애니메이션 단축';

  @override
  String levelCompleteTitle(String level) {
    return '레벨 $level 완료';
  }

  @override
  String get nextLevel => '다음 레벨';

  @override
  String get playAgain => '다시 플레이';

  @override
  String get mainMenu => '메인 메뉴';

  @override
  String get allLevelsComplete => '모든 레벨 완료';

  @override
  String get breakableTutorial => '금이 간 돌을 두 번 눌러 부수고 길을 여세요.';

  @override
  String get rotatingTutorial => '막힌 회전 화살표를 눌러 방향을 반대로 바꾸세요.';

  @override
  String get achievementStoneBreaker => '돌 깨기 달인';

  @override
  String get achievementArrowTurner => '화살표 반전 달인';

  @override
  String get achievementCombo => '콤보 마스터';

  @override
  String get claimReward => '받기';

  @override
  String get rewardClaimed => '받음';

  @override
  String get continueButton => '계속';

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
  String get marketTitle => '상점';

  @override
  String get marketInventory => '보유 카드';

  @override
  String get marketEarn => '카드 획득';

  @override
  String get marketRefill => '카드는 업적으로 획득합니다. 자동 충전은 없습니다.';

  @override
  String get marketUnavailable => '구매 및 카드 광고는 아직 사용할 수 없습니다.';

  @override
  String get marketBuy => '구매';

  @override
  String get analyticsConsentTitle => '사용 분석 및 비정상 종료 보고서';

  @override
  String get analyticsConsentDetail =>
      '게임 시작, 레벨 플레이 시도, 완료된 구매, 보상형 광고 노출, 앱 언어, 기기 지역 및 기술적인 오류 정보를 Firebase와 공유합니다. OKIVA는 이름, 이메일 주소 또는 GPS 위치를 전송하지 않습니다. 이 설정은 언제든지 변경할 수 있습니다.';
}
