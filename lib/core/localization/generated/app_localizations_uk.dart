// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get pathAlreadyClear =>
      'Ця стрілка вже має вільний шлях. Торкніться іншої.';

  @override
  String get winTitle => '🎉 Чудова робота!';

  @override
  String winBody(String level) {
    return 'Рівень $level пройдено. Готові до наступної пригоди?';
  }

  @override
  String get noLivesTitle => 'Зробіть перерву 💜';

  @override
  String get noLivesBody =>
      'Життя закінчилися. Почніть заново безкоштовно або перегляньте рекламу за 3 життя.';

  @override
  String get restart => 'Почати знову';

  @override
  String get watchAd => 'Переглянути рекламу +3';

  @override
  String get tapTarget => 'Торкніться потрібної стрілки на полі';

  @override
  String get progressError => 'Не вдалося завантажити прогрес';

  @override
  String get musicDetail => 'Музика меню та гри';

  @override
  String get effectsDetail => 'Звуки руху стрілок і святкування';

  @override
  String get storageNotice =>
      'OKIVA • Fizosoft\nПрогрес і картки допомоги зберігаються на цьому пристрої. Реклама, покупки та Play Games ще не ввімкнені.';

  @override
  String get achievementFirst => 'Перший крок';

  @override
  String get achievementFirstDetail => 'Пройдіть 1 рівень';

  @override
  String get achievementWarmup => 'Розминка';

  @override
  String get achievementWarmupDetail => 'Пройдіть 25 рівнів';

  @override
  String get achievementMaster => 'Майстер стрілок';

  @override
  String get achievementMasterDetail => 'Пройдіть 100 рівнів';

  @override
  String get achievementPersistent => 'Наполегливий гравець';

  @override
  String get achievementPersistentDetail => 'Пройдіть 250 рівнів';

  @override
  String get achievementFourHundred => 'Чотириста';

  @override
  String get achievementFourHundredDetail => 'Пройдіть 400 рівнів';

  @override
  String get achievementSixHundred => 'Шістсот';

  @override
  String get achievementSixHundredDetail => 'Пройдіть 600 рівнів';

  @override
  String get achievementMoves => 'Плавні рухи';

  @override
  String get achievementMovesDetail => 'Зробіть 500 успішних рухів стрілками';

  @override
  String get achievementHints => 'Допитливий розум';

  @override
  String get achievementHintsDetail => 'Скористайтеся 10 підказками';

  @override
  String get allTiers => 'Усі';

  @override
  String get tier1 => 'Початковий';

  @override
  String get tier2 => 'Легкий';

  @override
  String get tier3 => 'Середній';

  @override
  String get tier4 => 'Складний';

  @override
  String get tier5 => 'Експертний';

  @override
  String get play => 'Грати';

  @override
  String get levels => 'Рівні';

  @override
  String get achievements => 'Досягнення';

  @override
  String get settings => 'Налаштування';

  @override
  String get music => 'Музика';

  @override
  String get effects => 'Звукові ефекти';

  @override
  String get theme => 'Тема';

  @override
  String get language => 'Мова';

  @override
  String get system => 'Системна';

  @override
  String get light => 'Світла';

  @override
  String get dark => 'Темна';

  @override
  String get subtitle => 'Один дотик. Безмежні можливості.';

  @override
  String get instructions => 'Торкніться стрілки з вільним шляхом!';

  @override
  String get level => 'Рівень';

  @override
  String get remaining => 'Стрілок залишилося';

  @override
  String get lives => 'Життя';

  @override
  String get hint => 'Підказка';

  @override
  String get eraser => 'Гумка';

  @override
  String get clear => 'Звільнити шлях';

  @override
  String get cancel => 'Скасувати';

  @override
  String get completed => 'рівнів пройдено';

  @override
  String get back => 'Назад';

  @override
  String get soundSettings => 'Звук і вигляд';

  @override
  String get motion => 'Зменшення руху';

  @override
  String get motionDetail => 'Скоротити анімації';

  @override
  String levelCompleteTitle(String level) {
    return 'Рівень $level пройдено';
  }

  @override
  String get nextLevel => 'Наступний рівень';

  @override
  String get playAgain => 'Грати ще раз';

  @override
  String get mainMenu => 'Головне меню';

  @override
  String get allLevelsComplete => 'Усі рівні пройдено';

  @override
  String get breakableTutorial =>
      'Двічі торкніться тріснутого каменя, щоб розбити його й відкрити шлях.';

  @override
  String get rotatingTutorial =>
      'Торкніться заблокованої поворотної стрілки, щоб змінити напрямок.';

  @override
  String get achievementStoneBreaker => 'Каменяр';

  @override
  String get achievementArrowTurner => 'Майстер розвороту стрілок';

  @override
  String get achievementCombo => 'Майстер комбінацій';

  @override
  String get claimReward => 'Отримати';

  @override
  String get rewardClaimed => 'Отримано';

  @override
  String get continueButton => 'Продовжити';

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
  String get marketTitle => 'Магазин';

  @override
  String get marketInventory => 'Мої картки';

  @override
  String get marketEarn => 'Отримати картки';

  @override
  String get marketRefill =>
      'Картки надаються за досягнення. Автоматичного поповнення немає.';

  @override
  String get marketUnavailable => 'Покупки й реклама карток поки недоступні.';

  @override
  String get marketBuy => 'Купити';

  @override
  String get analyticsConsentTitle =>
      'Аналітика використання та звіти про збої';

  @override
  String get analyticsConsentDetail =>
      'Діліться з Firebase даними про запуск гри, спроби проходження рівнів, завершені покупки, покази реклами з винагородою, мову застосунку, регіон пристрою та технічні відомості про збої. OKIVA не надсилає ваше ім’я, електронну пошту чи GPS-місцезнаходження. Ви можете змінити цей вибір будь-коли.';
}
