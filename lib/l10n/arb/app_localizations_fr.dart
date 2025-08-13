// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get onboardingTitle =>
      'Sortez avec des amis, redécouvrez votre ville.';

  @override
  String get continueWithEmail => 'Continuer avec Email';

  @override
  String get continueWithApple => 'Continuer avec Apple';

  @override
  String get continueWithGoogle => 'Continuer avec Google';

  @override
  String get termsAndPrivacy =>
      'En tapant sur Continuer, vous acceptez nos Conditions et Politique de confidentialité';

  @override
  String get googleAuthError =>
      'Une erreur est survenue lors de l\'authentification Google.';

  @override
  String get googleAuthSuccess => 'L\'authentification Google a réussi.';

  @override
  String get appleAuthError =>
      'Une erreur est survenue lors de l\'authentification Apple.';

  @override
  String get appleAuthSuccess => 'L\'authentification Apple a réussi.';

  @override
  String get enterCode => 'Entrez le Code';

  @override
  String get signInDescription =>
      'Connectez-vous ou inscrivez-vous avec votre email.';

  @override
  String enterCodeDescription(String email) {
    return 'Entrez le code de vérification que nous avons envoyé à votre adresse email : $email';
  }

  @override
  String get emailAddress => 'Adresse Email';

  @override
  String get enter6DigitCode => 'Entrez le code à 6 chiffres';

  @override
  String get next => 'Suivant';

  @override
  String get submit => 'Soumettre';

  @override
  String get emailSentSuccess => 'Email envoyé avec succès';

  @override
  String get welcomeToTribe => 'Bienvenue chez Tribe';

  @override
  String get errorOccurred => 'Une erreur est survenue';

  @override
  String get fullName => 'Nom Complet';

  @override
  String get fullNameHint => 'Quel est votre nom ?';

  @override
  String get fullNameDesc => 'Un texte amical ici';

  @override
  String get phoneNumberHint => 'Numéro de Téléphone';

  @override
  String get phoneNumberDesc => 'Entrez votre numéro de téléphone';

  @override
  String enterCodePhoneDesc(String phone) {
    return 'Entrez le code de vérification que nous avons envoyé à votre téléphone : $phone';
  }

  @override
  String get birthday => 'Anniversaire';

  @override
  String get birthdayHint => 'Quand célébrez-vous votre anniversaire ?';

  @override
  String get birthdayDesc => 'Un texte amical ici';

  @override
  String get about => 'Courte Bio';

  @override
  String get aboutHint => 'Parlez de vous';

  @override
  String get aboutDesc =>
      'Un texte amical ici qui explique pourquoi nous avons besoin de cette information';

  @override
  String get nextButton => 'Suivant';

  @override
  String get errorToast => 'Une erreur est survenue';

  @override
  String get successToast => 'Opération réussie';

  @override
  String get toastPhoneError =>
      'Erreur lors de la mise à jour du numéro de téléphone.';

  @override
  String get toastPhoneSuccess => 'Numéro de téléphone mis à jour avec succès.';

  @override
  String get verifyPhoneError => 'Erreur lors de la vérification du téléphone.';

  @override
  String get verifyPhoneSuccess => 'Téléphone vérifié avec succès.';

  @override
  String get verifyEmailError =>
      'Erreur lors de la vérification de l\'adresse email, code invalide.';

  @override
  String get registerUserError =>
      'Une erreur est survenue lors de l\'enregistrement de l\'utilisateur.';

  @override
  String get saveUserSuccess =>
      'Informations de l\'utilisateur enregistrées avec succès.';

  @override
  String get navigateToTopics => 'Navigation vers les sujets...';

  @override
  String get interestsTitle =>
      'Une dernière chose…\nQuels sont vos centres d\'intérêt ?';

  @override
  String get interestsDesc =>
      'Sélectionnez au moins 3 sujets qui vous intéressent, afin que nous puissions vous recommander les meilleurs événements !';

  @override
  String get updateIntrestErrror =>
      'Erreur lors de la mise à jour des centres d\'intérêt.';

  @override
  String get updateIntrestSuccess =>
      'Centres d\'intérêt mis à jour avec succès.';

  @override
  String get selected => 'Sélectionné';

  @override
  String welcomeTitle(String firstname) {
    return 'Salut $firstname ! \nÊtes-vous prêt à redécouvrir votre ville ?';
  }

  @override
  String get home => 'Accueil';

  @override
  String get radar => 'Radar';

  @override
  String get yourEvents => 'Vos Événements';

  @override
  String get profile => 'Profil';

  @override
  String get editProfile => 'Modifier le Profil';

  @override
  String get preference => 'Préférences & Intérêts';

  @override
  String get preferredinterests => 'Intérêts Préférés';

  @override
  String get notifications => 'Notifications';

  @override
  String get language => 'Langue';

  @override
  String get accountsettings => 'Paramètres du Compte';

  @override
  String get dataprivacysettings => 'Paramètres de Données & Confidentialité';

  @override
  String get accountdeletion => 'Suppression du Compte';

  @override
  String get legalpolicies => 'Législation & Politiques';

  @override
  String get termsofservice => 'Conditions d\'Utilisation';

  @override
  String get privacypolicy => 'Politique de Confidentialité';

  @override
  String get neweventnearyou => 'Nouveaux événements près de chez vous';

  @override
  String get eventsbasedonyourinterests => 'Événements Basés sur Vos Intérêts';

  @override
  String get remainderforattendingevents =>
      'Rappels pour Assister aux Événements';

  @override
  String get exclusiveoffersdiscounts => 'Offres Exclusives & Réductions';

  @override
  String get appupdatesannouncement =>
      'Mises à Jour de l\'Application & Annonces';

  @override
  String get usesystemlang => 'Utiliser la Langue du Système';

  @override
  String get selectlang => 'S��lectionner la Langue';

  @override
  String get english => 'Anglais';

  @override
  String get spanish => 'Espagnol';

  @override
  String get savechanges => 'Sauvegarder les Modifications';

  @override
  String get dataprivacy => 'Données & Confidentialité';

  @override
  String get shareanonymizeddata =>
      'Partager des Données Anonymisées pour l\'Analytique';

  @override
  String get blockedaccounts => 'Comptes Bloqués';

  @override
  String get unblock => 'Débloquer';

  @override
  String get hiking => 'Randonnée';

  @override
  String get biking => 'Vélo';

  @override
  String get dancing => 'Danse';

  @override
  String get cafe => 'Café';

  @override
  String get bar => 'Bar';

  @override
  String get movies => 'Cinéma';

  @override
  String get activity => 'Activité';

  @override
  String get dining => 'Repas';

  @override
  String get florist => 'Fleuriste';

  @override
  String get grocery => 'Épicerie';

  @override
  String get hospital => 'Hôpital';

  @override
  String get laundry => 'Laverie';

  @override
  String get library => 'Bibliothèque';

  @override
  String get mall => 'Centre Commercial';

  @override
  String get profilepicture => 'Photo de Profil';

  @override
  String get removephoto => 'Supprimer la Photo';

  @override
  String get changephoto => 'Changer la Photo';

  @override
  String get uploadaphoto => 'Télécharger une Photo';

  @override
  String get bio => 'Biographie';

  @override
  String get email => 'Email';

  @override
  String get change => 'Modifier';

  @override
  String get savingchanges => 'Enregistrement des Modifications';

  @override
  String get updateuserphotoerror =>
      'Erreur lors de la mise à jour de la photo de l\'utilisateur, veuillez réessayer.';

  @override
  String get deleteuserphotoerror =>
      'Erreur lors de la suppression de la photo de l\'utilisateur, veuillez réessayer.';

  @override
  String get updateuserphotosuccess =>
      'Photo de l\'utilisateur mise à jour avec succès.';

  @override
  String get updateusererror =>
      'Erreur lors de la mise à jour de l\'utilisateur, veuillez réessayer.';

  @override
  String get updateusersuccess => 'Utilisateur mis à jour avec succès.';

  @override
  String get uploadphoto => 'Télécharger une Photo';

  @override
  String get fromdevice => 'Depuis l\'Appareil';

  @override
  String get opencamera => 'Ouvrir la Caméra';

  @override
  String get updateemailaddress => 'Mettre à jour l\'adresse email';

  @override
  String get updateemailaddressdesc =>
      'Entrez votre nouvelle adresse email. Nous vous enverrons un code de vérification.';

  @override
  String get updateemaillabelhint => 'Entrez la nouvelle adresse email';

  @override
  String get confirm => 'Confirmer';

  @override
  String get updateuseremailerror =>
      'Erreur lors de la mise à jour de l\'adresse email, veuillez réessayer.';

  @override
  String get verifyemailaddress => 'Vérifiez votre adresse email';

  @override
  String verifyemailaddressdesc(String email) {
    return 'Entrez le code de vérification que nous avons envoyé à votre email : $email';
  }

  @override
  String get updatephonenumber => 'Mettre à jour le numéro de téléphone';

  @override
  String get updatephonenumberdesc =>
      'Entrez votre nouveau numéro de téléphone. Nous vous enverrons un code de vérification.';

  @override
  String get updatephonenumberlabelhint =>
      'Entrez le nouveau numéro de téléphone';

  @override
  String get updateuserphoneerror =>
      'Erreur lors de la mise à jour du numéro de téléphone, veuillez réessayer.';

  @override
  String get verifyphonenumber => 'Vérifiez votre numéro de téléphone';

  @override
  String verifyphonenumberdesc(String phone) {
    return 'Entrez le code de vérification que nous avons envoyé à $phone';
  }

  @override
  String get verifyphoneerror =>
      'Erreur lors de la vérification du numéro de téléphone, code invalide.';

  @override
  String get updateLanguagePreferenceError =>
      'Erreur lors de la mise à jour des préférences linguistiques.';

  @override
  String get updateLanguagePreferenceSuccess =>
      'Préférences linguistiques mises à jour avec succès.';

  @override
  String get savingYourPreferences => 'Enregistrement de vos préférences';

  @override
  String get pleaseWait => 'Veuillez patienter ...';

  @override
  String get updateSharePrivateDataError =>
      'Erreur lors de la mise à jour des préférences de confidentialité des données';

  @override
  String get updateSharePrivateDataSuccess =>
      'Préférences de confidentialité des données mises à jour avec succès';

  @override
  String get accountDeletionHeader1 =>
      'Nous sommes désolés de vous voir partir ! En supprimant votre compte, vous supprimerez définitivement toutes vos données personnelles de notre système, y compris :';

  @override
  String get accountDeletionDetails =>
      '• Vos informations de profil\n• Historique des événements et RSVPs\n• Préférences et paramètres enregistrés\n• Toutes les informations de paiement (si stockées)';

  @override
  String get accountDeletionHeader2 => 'Une fois votre compte supprimé :';

  @override
  String get accountDeletionDetails2 =>
      '• Vous n\'aurez plus accès à votre historique d\'événements ou à vos préférences enregistrées.\n• Toutes les inscriptions à des événements à venir seront annulées.\n• Cette action est irréversible. Vous devrez créer un nouveau compte pour utiliser à nouveau l\'application.';

  @override
  String get accountDeletionHeader3 =>
      'Êtes-vous sûr de vouloir supprimer votre compte ?';

  @override
  String get continuebtn => 'Continuer';

  @override
  String toconfirmDelete(String delete) {
    return 'Pour confirmer, veuillez taper \'$delete\' pour supprimer définitivement votre compte.';
  }

  @override
  String get deleteAccountError =>
      'Erreur lors de la suppression du compte, veuillez réessayer.';

  @override
  String get deleteMyAccount => 'SUPPRIMER MON COMPTE';

  @override
  String get cancel => 'ANNULER';

  @override
  String get delete => 'Supprimer';

  @override
  String get logout => 'Déconnexion';

  @override
  String get internetError => 'Vérifiez votre connexion Internet.';

  @override
  String get explore => 'Explorer';

  @override
  String get happeningnow => 'En ce moment';

  @override
  String get djs => 'DJs';

  @override
  String get concerts => 'Concerts';

  @override
  String get getEventError => 'Échec de l\'obtention des événements';

  @override
  String get all => 'Tous';

  @override
  String get attending => 'Participant';

  @override
  String get saved => 'Enregistré';

  @override
  String get noEvent => 'Vous n\'avez actuellement aucun événement';

  @override
  String get noEventDesc => 'Revenez plus tard pour de nouveaux événements';

  @override
  String get noEventArround => 'Aucun événement autour de vous';

  @override
  String get noEventRightNow => 'Aucun événement pour le moment';

  @override
  String get search => 'Recherche';

  @override
  String get attend => 'Participer';

  @override
  String get moreInfo => 'Plus d\'Infos';

  @override
  String get save => 'Enregistrer';

  @override
  String get eventInfo => 'Infos sur l\'Événement';

  @override
  String get host => 'Hôte';

  @override
  String get location => 'Lieu';

  @override
  String get reportAnIssue => 'Signaler un Problème';

  @override
  String get orderSummary => 'Résumé de la Commande';

  @override
  String get checkout => 'Paiement';

  @override
  String get subTotal => 'Sous-total';

  @override
  String get fees => 'Frais';

  @override
  String get total => 'Total';

  @override
  String get iAccept => 'J\'accepte les';

  @override
  String get termsOfService => 'Conditions d\'Utilisation de TRIBE';

  @override
  String get pay => 'Payer';

  @override
  String get orPaywithCard => 'Ou payer par carte';

  @override
  String get proceedToPayment => 'Procéder au Paiement';

  @override
  String get orderComplete => 'Commande Terminée';

  @override
  String get orderCompleteDesc1 =>
      'Votre commande a été complétée avec succès. Voici les détails';

  @override
  String get orderCompleteDesc2 =>
      'Un email de confirmation vous a été envoyé. Vous pouvez également trouver ces informations dans l\'onglet Vos Événements.';

  @override
  String get gotoYourEvents => 'Aller à Vos Événements';

  @override
  String get seeAllTickets => 'Voir Tous les Billets';

  @override
  String get trySearchingForEvents => 'Essayez de rechercher des événements';

  @override
  String get refresh => 'Actualiser';

  @override
  String get noNotificationsYet => 'Pas encore de notifications';

  @override
  String get youHaveNoTicketPurchased =>
      'Vous n\'avez pas encore acheté de billets.';

  @override
  String get dateText => 'Date';

  @override
  String get locationText => 'Lieu';

  @override
  String get priceRangeText => 'Fourchette de prix';

  @override
  String get nearMeText => 'Près de moi';

  @override
  String get customText => 'Personnalisé';

  @override
  String get searchRadiusText => 'Rayon de recherche';

  @override
  String get applyFiltersText => 'Appliquer les filtres';
}
