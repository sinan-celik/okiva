// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get pathAlreadyClear =>
      'Путь этой стрелки уже свободен. Нажмите другую стрелку.';

  @override
  String get winTitle => '🎉 Отлично!';

  @override
  String winBody(String level) {
    return 'Уровень $level пройден. Готовы к следующему приключению?';
  }

  @override
  String get noLivesTitle => 'Сделаем перерыв 💜';

  @override
  String get noLivesBody =>
      'Жизни закончились. Начните заново бесплатно или посмотрите рекламу за награду +3 жизни.';

  @override
  String get restart => 'Начать заново';

  @override
  String get watchAd => 'Смотреть рекламу +3';

  @override
  String get tapTarget => 'Нажмите нужную стрелку на поле';

  @override
  String get progressError => 'Не удалось загрузить прогресс';

  @override
  String get musicDetail => 'Музыка меню и игры';

  @override
  String get effectsDetail => 'Звуки движения стрелок и победы';

  @override
  String get storageNotice =>
      'OKIVA • Fizosoft\nПрогресс и карты помощи хранятся на этом устройстве. Реклама, покупки и Play Games пока не включены.';

  @override
  String get achievementFirst => 'Первый шаг';

  @override
  String get achievementFirstDetail => 'Пройдите 1 уровней';

  @override
  String get achievementWarmup => 'Разминка';

  @override
  String get achievementWarmupDetail => 'Пройдите 25 уровней';

  @override
  String get achievementMaster => 'Мастер стрелок';

  @override
  String get achievementMasterDetail => 'Пройдите 100 уровней';

  @override
  String get achievementPersistent => 'Настойчивый игрок';

  @override
  String get achievementPersistentDetail => 'Пройдите 250 уровней';

  @override
  String get achievementFourHundred => 'Четыреста';

  @override
  String get achievementFourHundredDetail => 'Пройдите 400 уровней';

  @override
  String get achievementSixHundred => 'Шестьсот';

  @override
  String get achievementSixHundredDetail => 'Пройдите 600 уровней';

  @override
  String get achievementMoves => 'Ловкие ходы';

  @override
  String get achievementMovesDetail => 'Сделайте 500 успешных ходов стрелками';

  @override
  String get achievementHints => 'Любознательный ум';

  @override
  String get achievementHintsDetail => 'Используйте 10 подсказок';

  @override
  String get allTiers => 'Все';

  @override
  String get tier1 => 'Начальный';

  @override
  String get tier2 => 'Легко';

  @override
  String get tier3 => 'Средне';

  @override
  String get tier4 => 'Сложно';

  @override
  String get tier5 => 'Эксперт';

  @override
  String get play => 'Играть!';

  @override
  String get levels => 'Уровни';

  @override
  String get achievements => 'Достижения';

  @override
  String get settings => 'Настройки';

  @override
  String get music => 'Музыка';

  @override
  String get effects => 'Эффекты';

  @override
  String get theme => 'Оформление';

  @override
  String get language => 'Язык';

  @override
  String get system => 'Система';

  @override
  String get light => 'Светлая';

  @override
  String get dark => 'Тёмная';

  @override
  String get subtitle => 'Одно касание. Тысяча возможностей.';

  @override
  String get instructions => 'Нажми на свободную стрелку!';

  @override
  String get level => 'Уровень';

  @override
  String get remaining => 'ОСТАЛОСЬ СТРЕЛОК';

  @override
  String get lives => 'ЖИЗНИ';

  @override
  String get hint => 'Подсказка';

  @override
  String get eraser => 'Ластик';

  @override
  String get clear => 'Освободить путь';

  @override
  String get cancel => 'Отмена';

  @override
  String get completed => 'уровней пройдено';

  @override
  String get back => 'Назад';

  @override
  String get soundSettings => 'Звук и оформление';

  @override
  String get motion => 'Меньше анимаций';

  @override
  String get motionDetail => 'Сократить анимации';

  @override
  String levelCompleteTitle(String level) {
    return 'Уровень $level пройден';
  }

  @override
  String get nextLevel => 'Следующий уровень';

  @override
  String get playAgain => 'Играть снова';

  @override
  String get mainMenu => 'Главное меню';

  @override
  String get allLevelsComplete => 'Все уровни пройдены';

  @override
  String get breakableTutorial =>
      'Нажмите на треснувший камень дважды, чтобы разбить его и открыть путь.';

  @override
  String get rotatingTutorial =>
      'Нажмите на заблокированную поворотную стрелку, чтобы сменить направление.';

  @override
  String get achievementStoneBreaker => 'Камнелом';

  @override
  String get achievementArrowTurner => 'Мастер разворота стрелок';

  @override
  String get achievementCombo => 'Мастер комбинаций';

  @override
  String get claimReward => 'Получить';

  @override
  String get rewardClaimed => 'Получено';

  @override
  String get continueButton => 'Продолжить';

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
  String get marketInventory => 'Мои карты';

  @override
  String get marketEarn => 'Получить карты';

  @override
  String get marketRefill =>
      'Карты выдаются за достижения. Автоматического пополнения нет.';

  @override
  String get marketUnavailable => 'Покупки и реклама карт пока недоступны.';

  @override
  String get marketBuy => 'Купить';

  @override
  String get analyticsConsentTitle =>
      'Аналитика использования и отчёты о сбоях';

  @override
  String get analyticsConsentDetail =>
      'Передавать Firebase сведения о запусках игры, попытках прохождения уровней, завершённых покупках, показах рекламы с наградой, языке приложения, регионе устройства и технических данных о сбоях. OKIVA не отправляет ваше имя, электронную почту или GPS-местоположение. Вы можете изменить этот выбор в любое время.';
}
