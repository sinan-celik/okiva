// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get pathAlreadyClear =>
      'El camino de esta flecha ya está libre. Toca otra flecha.';

  @override
  String get winTitle => '🎉 ¡Excelente!';

  @override
  String winBody(String level) {
    return 'Nivel $level completado. ¿Listo para la próxima aventura?';
  }

  @override
  String get noLivesTitle => 'Tomemos un descanso 💜';

  @override
  String get noLivesBody =>
      'Te has quedado sin vidas. Reinicia gratis o mira un anuncio recompensado para obtener +3 vidas.';

  @override
  String get restart => 'Reiniciar';

  @override
  String get watchAd => 'Ver anuncio +3';

  @override
  String get tapTarget => 'Toca la flecha objetivo en el tablero';

  @override
  String get progressError => 'No se pudo cargar el progreso';

  @override
  String get musicDetail => 'Música del menú y del juego';

  @override
  String get effectsDetail => 'Sonidos de flechas y celebraciones';

  @override
  String get storageNotice =>
      'OKIVA • Fizosoft\nEl progreso y las cartas de ayuda se guardan en este dispositivo. Los anuncios, las compras y Play Games aún no están habilitados.';

  @override
  String get achievementFirst => 'Primer paso';

  @override
  String get achievementFirstDetail => 'Completa 1 niveles';

  @override
  String get achievementWarmup => 'Calentamiento';

  @override
  String get achievementWarmupDetail => 'Completa 25 niveles';

  @override
  String get achievementMaster => 'Maestro de flechas';

  @override
  String get achievementMasterDetail => 'Completa 100 niveles';

  @override
  String get achievementPersistent => 'Jugador perseverante';

  @override
  String get achievementPersistentDetail => 'Completa 250 niveles';

  @override
  String get achievementFourHundred => 'Cuatrocientos';

  @override
  String get achievementFourHundredDetail => 'Completa 400 niveles';

  @override
  String get achievementSixHundred => 'Seiscientos';

  @override
  String get achievementSixHundredDetail => 'Completa 600 niveles';

  @override
  String get achievementMoves => 'Movimientos fluidos';

  @override
  String get achievementMovesDetail =>
      'Realiza 500 movimientos de flechas correctos';

  @override
  String get achievementHints => 'Mente curiosa';

  @override
  String get achievementHintsDetail => 'Usa 10 pistas';

  @override
  String get allTiers => 'Todos';

  @override
  String get tier1 => 'Inicial';

  @override
  String get tier2 => 'Fácil';

  @override
  String get tier3 => 'Medio';

  @override
  String get tier4 => 'Difícil';

  @override
  String get tier5 => 'Experto';

  @override
  String get play => '¡A jugar!';

  @override
  String get levels => 'Niveles';

  @override
  String get achievements => 'Logros';

  @override
  String get settings => 'Ajustes';

  @override
  String get music => 'Música';

  @override
  String get effects => 'Efectos';

  @override
  String get theme => 'Apariencia';

  @override
  String get language => 'Idioma';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Claro';

  @override
  String get dark => 'Oscuro';

  @override
  String get subtitle => 'Un toque. Mil posibilidades.';

  @override
  String get instructions => '¡Toca una flecha libre!';

  @override
  String get level => 'Nivel';

  @override
  String get remaining => 'FLECHAS RESTANTES';

  @override
  String get lives => 'VIDAS';

  @override
  String get hint => 'Pista';

  @override
  String get eraser => 'Borrador';

  @override
  String get clear => 'Despejar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get completed => 'niveles completados';

  @override
  String get back => 'Volver';

  @override
  String get soundSettings => 'Sonido y apariencia';

  @override
  String get motion => 'Movimiento reducido';

  @override
  String get motionDetail => 'Acortar animaciones';

  @override
  String levelCompleteTitle(String level) {
    return 'Nivel $level completado';
  }

  @override
  String get nextLevel => 'Siguiente nivel';

  @override
  String get playAgain => 'Jugar de nuevo';

  @override
  String get mainMenu => 'Menú principal';

  @override
  String get allLevelsComplete => 'Todos los niveles completados';

  @override
  String get breakableTutorial =>
      'Toca dos veces la piedra agrietada para romperla y abrir el camino.';

  @override
  String get rotatingTutorial =>
      'Toca una flecha giratoria bloqueada para invertir su dirección.';

  @override
  String get achievementStoneBreaker => 'Rompepiedras';

  @override
  String get achievementArrowTurner => 'Giro de flechas';

  @override
  String get achievementCombo => 'Maestro de combinaciones';

  @override
  String get claimReward => 'Reclamar';

  @override
  String get rewardClaimed => 'Reclamado';

  @override
  String get continueButton => 'Continuar';

  @override
  String get howToPlay => 'Cómo jugar';

  @override
  String get ruleBasic =>
      'Toca una flecha con el camino libre para sacarla del tablero.';

  @override
  String get ruleFrozen => 'Toca una vez para descongelar una flecha.';

  @override
  String get ruleLinked =>
      'Una flecha encadenada espera a que retires su flecha vinculada.';

  @override
  String get ruleKey =>
      'Retira la flecha llave para abrir la flecha bloqueada.';

  @override
  String get ruleLocked => 'La flecha bloqueada espera a que retires la llave.';

  @override
  String get ruleStone => 'Las piedras fijas no se mueven.';

  @override
  String get ruleBreakable =>
      'Toca dos veces una piedra agrietada para romperla.';

  @override
  String get ruleRotate =>
      'Una flecha giratoria bloqueada puede invertir su dirección.';

  @override
  String get marketTitle => 'Tienda';

  @override
  String get marketInventory => 'Mis cartas';

  @override
  String get marketEarn => 'Conseguir cartas';

  @override
  String get marketRefill =>
      'Las cartas se obtienen con logros. No hay recarga automática.';

  @override
  String get marketUnavailable =>
      'Las compras y los anuncios de cartas aún no están disponibles.';

  @override
  String get marketBuy => 'Comprar';

  @override
  String get analyticsConsentTitle => 'Analítica de uso e informes de errores';

  @override
  String get analyticsConsentDetail =>
      'Comparte con Firebase los inicios del juego, los intentos de nivel, las compras completadas, las impresiones de anuncios con recompensa, el idioma de la aplicación, la región del dispositivo y los detalles técnicos de los errores. OKIVA no envía tu nombre, correo electrónico ni ubicación GPS. Puedes cambiar esta opción cuando quieras.';
}
