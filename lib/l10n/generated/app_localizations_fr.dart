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
}
