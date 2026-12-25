// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get pathAlreadyClear =>
      'O caminho desta seta já está livre. Toque em outra seta.';

  @override
  String get winTitle => '🎉 Muito bem!';

  @override
  String winBody(String level) {
    return 'Nível $level concluído. Pronto para a próxima aventura?';
  }

  @override
  String get noLivesTitle => 'Vamos fazer uma pausa 💜';

  @override
  String get noLivesBody =>
      'Suas vidas acabaram. Reinicie de graça ou assista a um anúncio premiado para ganhar +3 vidas.';

  @override
  String get restart => 'Reiniciar';

  @override
  String get watchAd => 'Ver anúncio +3';

  @override
  String get tapTarget => 'Toque na seta desejada no tabuleiro';

  @override
  String get progressError => 'Não foi possível carregar o progresso';

  @override
  String get musicDetail => 'Música do menu e do jogo';

  @override
  String get effectsDetail => 'Sons de movimento e comemoração';

  @override
  String get storageNotice =>
      'OKIVA • Fizosoft\nO progresso e as cartas de ajuda são salvos neste dispositivo. Anúncios, compras e Play Games ainda não estão ativados.';

  @override
  String get achievementFirst => 'Primeiro passo';

  @override
  String get achievementFirstDetail => 'Conclua 1 níveis';

  @override
  String get achievementWarmup => 'Aquecimento';

  @override
  String get achievementWarmupDetail => 'Conclua 25 níveis';

  @override
  String get achievementMaster => 'Mestre das setas';

  @override
  String get achievementMasterDetail => 'Conclua 100 níveis';

  @override
  String get achievementPersistent => 'Jogador persistente';

  @override
  String get achievementPersistentDetail => 'Conclua 250 níveis';

  @override
  String get achievementFourHundred => 'Quatrocentos';

  @override
  String get achievementFourHundredDetail => 'Conclua 400 níveis';

  @override
  String get achievementSixHundred => 'Seiscentos';

  @override
  String get achievementSixHundredDetail => 'Conclua 600 níveis';

  @override
  String get achievementMoves => 'Movimentos suaves';

  @override
  String get achievementMovesDetail => 'Faça 500 movimentos de seta corretos';

  @override
  String get achievementHints => 'Mente curiosa';

  @override
  String get achievementHintsDetail => 'Use 10 dicas';

  @override
  String get allTiers => 'Todos';

  @override
  String get tier1 => 'Iniciante';

  @override
  String get tier2 => 'Fácil';

  @override
  String get tier3 => 'Médio';

  @override
  String get tier4 => 'Difícil';

  @override
  String get tier5 => 'Especialista';

  @override
  String get play => 'Vamos jogar!';

  @override
  String get levels => 'Níveis';

  @override
  String get achievements => 'Conquistas';

  @override
  String get settings => 'Configurações';

  @override
  String get music => 'Música';

  @override
  String get effects => 'Efeitos';

  @override
  String get theme => 'Aparência';

  @override
  String get language => 'Idioma';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Claro';

  @override
  String get dark => 'Escuro';

  @override
  String get subtitle => 'Um toque. Mil possibilidades.';

  @override
  String get instructions => 'Toque numa seta livre!';

  @override
  String get level => 'Nível';

  @override
  String get remaining => 'SETAS RESTANTES';

  @override
  String get lives => 'VIDAS';

  @override
  String get hint => 'Dica';

  @override
  String get eraser => 'Borracha';

  @override
  String get clear => 'Liberar caminho';

  @override
  String get cancel => 'Cancelar';

  @override
  String get completed => 'níveis concluídos';

  @override
  String get back => 'Voltar';

  @override
  String get soundSettings => 'Som e aparência';

  @override
  String get motion => 'Movimento reduzido';

  @override
  String get motionDetail => 'Encurtar animações';

  @override
  String levelCompleteTitle(String level) {
    return 'Nível $level concluído';
  }

  @override
  String get nextLevel => 'Próximo nível';

  @override
  String get playAgain => 'Jogar novamente';

  @override
  String get mainMenu => 'Menu principal';

  @override
  String get allLevelsComplete => 'Todos os níveis concluídos';

  @override
  String get breakableTutorial =>
      'Toque duas vezes na pedra rachada para quebrá-la e abrir o caminho.';

  @override
  String get rotatingTutorial =>
      'Toque numa seta giratória bloqueada para inverter sua direção.';

  @override
  String get achievementStoneBreaker => 'Quebra-pedras';

  @override
  String get achievementArrowTurner => 'Inversor de setas';

  @override
  String get achievementCombo => 'Mestre das combinações';

  @override
  String get claimReward => 'Resgatar';

  @override
  String get rewardClaimed => 'Resgatado';

  @override
  String get continueButton => 'Continuar';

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
  String get marketTitle => 'Loja';

  @override
  String get marketInventory => 'Minhas cartas';

  @override
  String get marketEarn => 'Ganhar cartas';

  @override
  String get marketRefill =>
      'As cartas são obtidas por conquistas. Sem recarga automática.';

  @override
  String get marketUnavailable => 'Compras e anúncios ainda indisponíveis.';

  @override
  String get marketBuy => 'Comprar';

  @override
  String get analyticsConsentTitle => 'Análise de uso e relatórios de falhas';

  @override
  String get analyticsConsentDetail =>
      'Partilhe com o Firebase os inícios do jogo, as tentativas de nível, as compras concluídas, as impressões de anúncios premiados, o idioma da aplicação, a região do dispositivo e os detalhes técnicos das falhas. A OKIVA não envia o seu nome, e-mail ou localização GPS. Pode alterar esta opção quando quiser.';
}
