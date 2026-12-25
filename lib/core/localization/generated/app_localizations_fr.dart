// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get pathAlreadyClear =>
      'Le chemin de cette flèche est déjà libre. Touchez une autre flèche.';

  @override
  String get winTitle => '🎉 Bravo !';

  @override
  String winBody(String level) {
    return 'Niveau $level terminé. Prêt pour la prochaine aventure ?';
  }

  @override
  String get noLivesTitle => 'Faisons une pause 💜';

  @override
  String get noLivesBody =>
      'Vous n\'avez plus de vies. Recommencez gratuitement ou regardez une publicité récompensée pour obtenir +3 vies.';

  @override
  String get restart => 'Recommencer';

  @override
  String get watchAd => 'Voir une pub +3';

  @override
  String get tapTarget => 'Touchez la flèche cible sur le plateau';

  @override
  String get progressError => 'Impossible de charger la progression';

  @override
  String get musicDetail => 'Musique du menu et du jeu';

  @override
  String get effectsDetail => 'Sons des flèches et des célébrations';

  @override
  String get storageNotice =>
      'OKIVA • Fizosoft\nLa progression et les cartes d\'aide sont enregistrées sur cet appareil. Les publicités, achats et Play Games ne sont pas encore activés.';

  @override
  String get achievementFirst => 'Premier pas';

  @override
  String get achievementFirstDetail => 'Terminer 1 niveaux';

  @override
  String get achievementWarmup => 'Échauffement';

  @override
  String get achievementWarmupDetail => 'Terminer 25 niveaux';

  @override
  String get achievementMaster => 'Maître des flèches';

  @override
  String get achievementMasterDetail => 'Terminer 100 niveaux';

  @override
  String get achievementPersistent => 'Joueur persévérant';

  @override
  String get achievementPersistentDetail => 'Terminer 250 niveaux';

  @override
  String get achievementFourHundred => 'Quatre cents';

  @override
  String get achievementFourHundredDetail => 'Terminer 400 niveaux';

  @override
  String get achievementSixHundred => 'Six cents';

  @override
  String get achievementSixHundredDetail => 'Terminer 600 niveaux';

  @override
  String get achievementMoves => 'Mouvements fluides';

  @override
  String get achievementMovesDetail =>
      'Effectuer 500 déplacements de flèches réussis';

  @override
  String get achievementHints => 'Esprit curieux';

  @override
  String get achievementHintsDetail => 'Utiliser 10 indices';

  @override
  String get allTiers => 'Tous';

  @override
  String get tier1 => 'Débutant';

  @override
  String get tier2 => 'Facile';

  @override
  String get tier3 => 'Moyen';

  @override
  String get tier4 => 'Difficile';

  @override
  String get tier5 => 'Expert';

  @override
  String get play => 'Jouons !';

  @override
  String get levels => 'Niveaux';

  @override
  String get achievements => 'Succès';

  @override
  String get settings => 'Paramètres';

  @override
  String get music => 'Musique';

  @override
  String get effects => 'Effets';

  @override
  String get theme => 'Apparence';

  @override
  String get language => 'Langue';

  @override
  String get system => 'Système';

  @override
  String get light => 'Clair';

  @override
  String get dark => 'Sombre';

  @override
  String get subtitle => 'Un geste. Mille possibilités.';

  @override
  String get instructions => 'Touchez une flèche libre !';

  @override
  String get level => 'Niveau';

  @override
  String get remaining => 'FLÈCHES RESTANTES';

  @override
  String get lives => 'VIES';

  @override
  String get hint => 'Indice';

  @override
  String get eraser => 'Gomme';

  @override
  String get clear => 'Libérer';

  @override
  String get cancel => 'Annuler';

  @override
  String get completed => 'niveaux terminés';

  @override
  String get back => 'Retour';

  @override
  String get soundSettings => 'Son et apparence';

  @override
  String get motion => 'Mouvement réduit';

  @override
  String get motionDetail => 'Raccourcir les animations';

  @override
  String levelCompleteTitle(String level) {
    return 'Niveau $level terminé';
  }

  @override
  String get nextLevel => 'Niveau suivant';

  @override
  String get playAgain => 'Rejouer';

  @override
  String get mainMenu => 'Menu principal';

  @override
  String get allLevelsComplete => 'Tous les niveaux terminés';

  @override
  String get breakableTutorial =>
      'Touchez deux fois la pierre fissurée pour la briser et libérer le passage.';

  @override
  String get rotatingTutorial =>
      'Touchez une flèche rotative bloquée pour inverser son sens.';

  @override
  String get achievementStoneBreaker => 'Briseur de pierres';

  @override
  String get achievementArrowTurner => 'Retourneur de flèches';

  @override
  String get achievementCombo => 'Maître des combinaisons';

  @override
  String get claimReward => 'Récupérer';

  @override
  String get rewardClaimed => 'Récupéré';

  @override
  String get continueButton => 'Continuer';

  @override
  String get howToPlay => 'Comment jouer';

  @override
  String get ruleBasic =>
      'Touchez une flèche dont le chemin est libre pour la sortir.';

  @override
  String get ruleFrozen => 'Touchez une fois une flèche gelée pour la dégeler.';

  @override
  String get ruleLinked =>
      'Une flèche enchaînée attend le retrait de sa flèche liée.';

  @override
  String get ruleKey =>
      'Retirez la flèche clé pour déverrouiller la flèche bloquée.';

  @override
  String get ruleLocked => 'La flèche verrouillée attend la clé.';

  @override
  String get ruleStone => 'Les pierres fixes ne bougent pas.';

  @override
  String get ruleBreakable =>
      'Touchez deux fois une pierre fissurée pour la briser.';

  @override
  String get ruleRotate =>
      'Une flèche pivotante bloquée peut inverser sa direction.';

  @override
  String get marketTitle => 'Boutique';

  @override
  String get marketInventory => 'Mes cartes';

  @override
  String get marketEarn => 'Gagner des cartes';

  @override
  String get marketRefill =>
      'Les cartes se gagnent grâce aux succès. Pas de recharge automatique.';

  @override
  String get marketUnavailable =>
      'Achats et publicités de cartes indisponibles pour le moment.';

  @override
  String get marketBuy => 'Acheter';

  @override
  String get analyticsConsentTitle =>
      'Analyses d’utilisation et rapports de plantage';

  @override
  String get analyticsConsentDetail =>
      'Partagez avec Firebase les démarrages du jeu, les tentatives de niveau, les achats terminés, les impressions de publicités récompensées, la langue de l’application, la région de l’appareil et les détails techniques des plantages. OKIVA n’envoie ni votre nom, ni votre e-mail, ni votre position GPS. Vous pouvez modifier ce choix à tout moment.';
}
