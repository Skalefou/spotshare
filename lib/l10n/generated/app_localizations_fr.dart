// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'SpotShare';

  @override
  String get navFeed => 'Feed';

  @override
  String get navMap => 'Carte';

  @override
  String get navCreate => 'Créer';

  @override
  String get navProfile => 'Profil';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsTheme => 'Thème';

  @override
  String get optionSystem => 'Système';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageEnglish => 'English';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get comingSoon => 'Bientôt disponible';

  @override
  String get retry => 'Réessayer';

  @override
  String get errorGeneric => 'Une erreur est survenue. Veuillez réessayer.';

  @override
  String get errorNetwork => 'Pas de connexion réseau.';

  @override
  String get errorPermission =>
      'Vous n\'avez pas l\'autorisation d\'effectuer cette action.';

  @override
  String get signInTitle => 'Bon retour';

  @override
  String get signInSubtitle =>
      'Découvrez et partagez les meilleurs spots autour de vous.';

  @override
  String get signUpTitle => 'Créer votre compte';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get passwordLabel => 'Mot de passe';

  @override
  String get displayNameLabel => 'Nom affiché';

  @override
  String get showPassword => 'Afficher le mot de passe';

  @override
  String get hidePassword => 'Masquer le mot de passe';

  @override
  String get signInButton => 'Se connecter';

  @override
  String get signUpButton => 'Créer un compte';

  @override
  String get continueWithGoogle => 'Continuer avec Google';

  @override
  String get orSeparator => 'ou';

  @override
  String get noAccountPrompt => 'Pas encore de compte ?';

  @override
  String get haveAccountPrompt => 'Déjà un compte ?';

  @override
  String get emailEmpty => 'Veuillez saisir votre e-mail.';

  @override
  String get emailInvalid => 'Cette adresse e-mail n\'est pas valide.';

  @override
  String get passwordEmpty => 'Veuillez saisir votre mot de passe.';

  @override
  String passwordTooShort(int min) {
    return 'Au moins $min caractères.';
  }

  @override
  String get displayNameEmpty => 'Veuillez saisir un nom.';

  @override
  String displayNameTooLong(int max) {
    return '$max caractères maximum.';
  }

  @override
  String get authInvalidCredentials => 'E-mail ou mot de passe incorrect.';

  @override
  String get authEmailInUse => 'Un compte existe déjà avec cet e-mail.';

  @override
  String get authWeakPassword => 'Ce mot de passe est trop faible.';

  @override
  String get authUserDisabled => 'Ce compte a été désactivé.';

  @override
  String get authTooManyRequests => 'Trop de tentatives. Réessayez plus tard.';

  @override
  String get profileEdit => 'Modifier le profil';

  @override
  String get bioLabel => 'Bio';

  @override
  String get bioPlaceholder => 'Pas encore de bio.';

  @override
  String get favoriteCategoriesLabel => 'Catégories préférées';

  @override
  String get save => 'Enregistrer';

  @override
  String get profileSaved => 'Profil mis à jour.';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get mySpots => 'Mes spots';

  @override
  String get myFavorites => 'Favoris';

  @override
  String get mySpotsEmpty => 'Vous n\'avez encore partagé aucun spot.';

  @override
  String get myFavoritesEmpty => 'Aucun favori pour l\'instant.';

  @override
  String get profileMissing => 'Votre profil n\'a pas pu être chargé.';

  @override
  String get categoryCafe => 'Café de spécialité';

  @override
  String get categoryViewpoint => 'Point de vue';

  @override
  String get categoryStreetArt => 'Street art';

  @override
  String get categoryRestaurant => 'Restaurant insolite';

  @override
  String get categoryPark => 'Parc urbain';

  @override
  String get feedEmpty =>
      'Aucun spot pour l\'instant. Soyez le premier à en partager un !';

  @override
  String get seedDemoSpots => 'Charger des spots de démo';

  @override
  String get spotNotFound => 'Ce spot n\'existe plus.';

  @override
  String get spotDescription => 'Description';

  @override
  String get spotAddress => 'Adresse';

  @override
  String get spotTags => 'Tags';

  @override
  String get spotNoPhotos => 'Aucune photo';

  @override
  String spotSharedBy(String name) {
    return 'Partagé par $name';
  }

  @override
  String get reviewsTitle => 'Avis de la communauté';

  @override
  String get reviewsEmpty => 'Aucun avis pour l\'instant.';

  @override
  String get noRatingYet => 'Pas encore noté';

  @override
  String ratingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avis',
      one: '1 avis',
    );
    return '$_temp0';
  }

  @override
  String ratingSemantics(String rating) {
    return 'Noté $rating sur 5';
  }

  @override
  String photoCounter(int current, int total) {
    return '$current / $total';
  }

  @override
  String photoSemantics(int current, int total) {
    return 'Photo $current sur $total';
  }

  @override
  String get close => 'Fermer';

  @override
  String get favoriteAdd => 'Ajouter aux favoris';

  @override
  String get favoriteRemove => 'Retirer des favoris';

  @override
  String get rateAction => 'Noter';

  @override
  String get rateSheetTitle => 'Noter ce spot';

  @override
  String starSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count étoiles',
      one: '1 étoile',
    );
    return '$_temp0';
  }

  @override
  String get ratingRequired => 'Choisissez une note.';

  @override
  String get reviewCommentHint => 'Partagez votre expérience (facultatif)';

  @override
  String get publish => 'Publier';

  @override
  String get reviewSaved => 'Merci pour votre avis !';

  @override
  String get commentsAction => 'Commentaires';

  @override
  String get commentsEmpty => 'Aucun commentaire. Lancez la conversation !';

  @override
  String get commentHint => 'Ajouter un commentaire…';

  @override
  String get send => 'Envoyer';

  @override
  String get deleteComment => 'Supprimer le commentaire';

  @override
  String textTooLong(int max) {
    return '$max caractères maximum.';
  }

  @override
  String get openDetails => 'Détails';

  @override
  String get mapRadiusAll => 'Tous';

  @override
  String mapRadiusKm(int km) {
    return '$km km';
  }

  @override
  String get myLocation => 'Ma position';

  @override
  String get locationServiceDisabled => 'La localisation est désactivée.';

  @override
  String get locationPermissionDenied => 'Permission de localisation refusée.';

  @override
  String get locationDeniedForever =>
      'La localisation est bloquée pour SpotShare. Activez-la dans les réglages.';

  @override
  String get openSettings => 'Réglages';

  @override
  String distanceMeters(int meters) {
    return '$meters m';
  }

  @override
  String distanceKm(String km) {
    return '$km km';
  }

  @override
  String get mapNoSpotsInRadius =>
      'Aucun spot dans cette zone. Élargissez le rayon.';

  @override
  String mapClusterSemantics(int count) {
    return '$count spots';
  }

  @override
  String get mapAttribution => '© Contributeurs OpenStreetMap';

  @override
  String get createSpotTitle => 'Nouveau spot';

  @override
  String get editSpotTitle => 'Modifier le spot';

  @override
  String get editAction => 'Modifier';

  @override
  String get spotTitleLabel => 'Titre';

  @override
  String get spotDescriptionLabel => 'Description';

  @override
  String get spotCategoryLabel => 'Catégorie';

  @override
  String get spotPhotosLabel => 'Photos';

  @override
  String get spotLocationLabel => 'Localisation';

  @override
  String get spotTagsLabel => 'Tags';

  @override
  String get tagHint => 'Ajoutez un tag puis Entrée';

  @override
  String get takePhoto => 'Appareil photo';

  @override
  String get pickFromGallery => 'Galerie';

  @override
  String get removePhoto => 'Retirer la photo';

  @override
  String get annotatePhoto => 'Dessiner sur la photo';

  @override
  String get titleEmpty => 'Veuillez saisir un titre.';

  @override
  String textTooShort(int min) {
    return 'Au moins $min caractères.';
  }

  @override
  String get descriptionEmpty => 'Veuillez décrire ce spot.';

  @override
  String get categoryRequired => 'Choisissez une catégorie.';

  @override
  String get photosRequired => 'Ajoutez au moins une photo.';

  @override
  String photosMax(int max) {
    return '$max photos maximum.';
  }

  @override
  String get locationRequired => 'Indiquez l\'emplacement du spot.';

  @override
  String get useMyLocation => 'Ma position';

  @override
  String get searchAddress => 'Rechercher une adresse';

  @override
  String get searchAddressHint => 'Adresse, lieu…';

  @override
  String get noAddressFound => 'Aucune adresse trouvée.';

  @override
  String get tagDuplicate => 'Ce tag est déjà ajouté.';

  @override
  String tagsTooMany(int max) {
    return '$max tags maximum.';
  }

  @override
  String get publishSpot => 'Publier le spot';

  @override
  String get saveChanges => 'Enregistrer';

  @override
  String get spotPublished => 'Spot publié !';

  @override
  String get spotUpdated => 'Spot mis à jour.';

  @override
  String get annotationTitle => 'Dessiner sur la photo';

  @override
  String get undo => 'Annuler le dernier trait';

  @override
  String get clearDrawing => 'Tout effacer';

  @override
  String get done => 'Terminé';

  @override
  String get shareAction => 'Partager';

  @override
  String shareSpotMessage(String title, String link) {
    return 'Découvre « $title » sur SpotShare : $link';
  }

  @override
  String get backToFeed => 'Retour au feed';

  @override
  String get changeAvatar => 'Changer la photo de profil';

  @override
  String get removeAvatar => 'Retirer la photo';

  @override
  String get offlineBanner => 'Hors ligne. Affichage du contenu enregistré.';

  @override
  String get spotSavedOffline =>
      'Spot enregistré. Il sera publié au retour du réseau.';

  @override
  String get spotEditSavedOffline =>
      'Modifications enregistrées. Elles seront publiées au retour du réseau.';

  @override
  String get pendingEditWaiting => 'Modifications envoyées au retour du réseau';

  @override
  String get pendingEditDiscard => 'Abandonner les modifications';

  @override
  String get discardPendingEditTitle => 'Abandonner ces modifications ?';

  @override
  String get discardPendingEditMessage => 'Le spot publié restera tel quel.';

  @override
  String get pendingSpotsTitle => 'En attente de publication';

  @override
  String get pendingSpotWaiting => 'Sera envoyé au retour du réseau';

  @override
  String get pendingSpotSending => 'Envoi en cours…';

  @override
  String get pendingSpotFailed => 'Refusé par le serveur';

  @override
  String get pendingSpotRetry => 'Renvoyer';

  @override
  String get pendingSpotDiscard => 'Supprimer de l\'appareil';

  @override
  String get discardPendingSpotTitle => 'Supprimer ce spot ?';

  @override
  String get discardPendingSpotMessage =>
      'Il n\'a pas encore été publié : il sera perdu, avec ses photos.';

  @override
  String favoritesSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favoris',
      one: '1 favori',
      zero: 'Aucun favori',
    );
    return '$_temp0';
  }

  @override
  String commentsSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commentaires',
      one: '1 commentaire',
      zero: 'Aucun commentaire',
    );
    return '$_temp0';
  }

  @override
  String brushColorName(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'red': 'Rouge',
      'yellow': 'Jaune',
      'white': 'Blanc',
      'black': 'Noir',
      'blue': 'Bleu',
      'other': 'Couleur du pinceau',
    });
    return '$_temp0';
  }

  @override
  String brushSizeName(String size) {
    String _temp0 = intl.Intl.selectLogic(size, {
      'thin': 'Pinceau fin',
      'medium': 'Pinceau moyen',
      'other': 'Pinceau épais',
    });
    return '$_temp0';
  }
}
