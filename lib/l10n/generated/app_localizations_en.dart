// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'SpotShare';

  @override
  String get navFeed => 'Feed';

  @override
  String get navMap => 'Map';

  @override
  String get navCreate => 'Create';

  @override
  String get navProfile => 'Profile';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get optionSystem => 'System';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageEnglish => 'English';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get retry => 'Retry';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get errorNetwork => 'No network connection.';

  @override
  String get errorPermission => 'You are not allowed to do this.';

  @override
  String get signInTitle => 'Welcome back';

  @override
  String get signInSubtitle => 'Discover and share the best spots around you.';

  @override
  String get signUpTitle => 'Create your account';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get displayNameLabel => 'Display name';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get signInButton => 'Sign in';

  @override
  String get signUpButton => 'Create account';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get orSeparator => 'or';

  @override
  String get noAccountPrompt => 'No account yet?';

  @override
  String get haveAccountPrompt => 'Already have an account?';

  @override
  String get emailEmpty => 'Please enter your email.';

  @override
  String get emailInvalid => 'This email address is not valid.';

  @override
  String get passwordEmpty => 'Please enter your password.';

  @override
  String passwordTooShort(int min) {
    return 'At least $min characters.';
  }

  @override
  String get displayNameEmpty => 'Please enter a name.';

  @override
  String displayNameTooLong(int max) {
    return '$max characters maximum.';
  }

  @override
  String get authInvalidCredentials => 'Incorrect email or password.';

  @override
  String get authEmailInUse => 'An account already exists with this email.';

  @override
  String get authWeakPassword => 'This password is too weak.';

  @override
  String get authUserDisabled => 'This account has been disabled.';

  @override
  String get authTooManyRequests =>
      'Too many attempts. Please try again later.';

  @override
  String get profileEdit => 'Edit profile';

  @override
  String get bioLabel => 'Bio';

  @override
  String get bioPlaceholder => 'No bio yet.';

  @override
  String get favoriteCategoriesLabel => 'Favorite categories';

  @override
  String get save => 'Save';

  @override
  String get profileSaved => 'Profile updated.';

  @override
  String get signOut => 'Sign out';

  @override
  String get mySpots => 'My spots';

  @override
  String get myFavorites => 'Favorites';

  @override
  String get mySpotsEmpty => 'You haven\'t shared any spot yet.';

  @override
  String get myFavoritesEmpty => 'No favorites yet.';

  @override
  String get profileMissing => 'Your profile could not be loaded.';

  @override
  String get categoryCafe => 'Specialty coffee';

  @override
  String get categoryViewpoint => 'Viewpoint';

  @override
  String get categoryStreetArt => 'Street art';

  @override
  String get categoryRestaurant => 'Unusual restaurant';

  @override
  String get categoryPark => 'Urban park';

  @override
  String get feedEmpty => 'No spots yet. Be the first to share one!';

  @override
  String get seedDemoSpots => 'Load demo spots';

  @override
  String get spotNotFound => 'This spot no longer exists.';

  @override
  String get spotDescription => 'About';

  @override
  String get spotAddress => 'Address';

  @override
  String get spotTags => 'Tags';

  @override
  String get spotNoPhotos => 'No photos';

  @override
  String spotSharedBy(String name) {
    return 'Shared by $name';
  }

  @override
  String get reviewsTitle => 'Community reviews';

  @override
  String get reviewsEmpty => 'No reviews yet.';

  @override
  String get noRatingYet => 'Not rated yet';

  @override
  String ratingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews',
      one: '1 review',
    );
    return '$_temp0';
  }

  @override
  String ratingSemantics(String rating) {
    return 'Rated $rating out of 5';
  }

  @override
  String photoCounter(int current, int total) {
    return '$current / $total';
  }

  @override
  String photoSemantics(int current, int total) {
    return 'Photo $current of $total';
  }

  @override
  String get close => 'Close';

  @override
  String get favoriteAdd => 'Add to favorites';

  @override
  String get favoriteRemove => 'Remove from favorites';

  @override
  String get rateAction => 'Rate';

  @override
  String get rateSheetTitle => 'Rate this spot';

  @override
  String starSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stars',
      one: '1 star',
    );
    return '$_temp0';
  }

  @override
  String get ratingRequired => 'Choose a rating.';

  @override
  String get reviewCommentHint => 'Share your experience (optional)';

  @override
  String get publish => 'Publish';

  @override
  String get reviewSaved => 'Thanks for your review!';

  @override
  String get commentsAction => 'Comments';

  @override
  String get commentsEmpty => 'No comments yet. Start the conversation!';

  @override
  String get commentHint => 'Add a comment…';

  @override
  String get send => 'Send';

  @override
  String get deleteComment => 'Delete comment';

  @override
  String textTooLong(int max) {
    return '$max characters maximum.';
  }

  @override
  String get openDetails => 'Details';

  @override
  String get mapRadiusAll => 'All';

  @override
  String mapRadiusKm(int km) {
    return '$km km';
  }

  @override
  String get myLocation => 'My location';

  @override
  String get locationServiceDisabled => 'Location services are turned off.';

  @override
  String get locationPermissionDenied => 'Location permission denied.';

  @override
  String get locationDeniedForever =>
      'Location is blocked for SpotShare. Enable it in the settings.';

  @override
  String get openSettings => 'Settings';

  @override
  String distanceMeters(int meters) {
    return '$meters m';
  }

  @override
  String distanceKm(String km) {
    return '$km km';
  }

  @override
  String get mapNoSpotsInRadius => 'No spots in this area. Try a wider radius.';

  @override
  String mapClusterSemantics(int count) {
    return '$count spots';
  }

  @override
  String get mapAttribution => '© OpenStreetMap contributors';

  @override
  String get createSpotTitle => 'New spot';

  @override
  String get editSpotTitle => 'Edit spot';

  @override
  String get editAction => 'Edit';

  @override
  String get spotTitleLabel => 'Title';

  @override
  String get spotDescriptionLabel => 'Description';

  @override
  String get spotCategoryLabel => 'Category';

  @override
  String get spotPhotosLabel => 'Photos';

  @override
  String get spotLocationLabel => 'Location';

  @override
  String get spotTagsLabel => 'Tags';

  @override
  String get tagHint => 'Add a tag and press Enter';

  @override
  String get takePhoto => 'Camera';

  @override
  String get pickFromGallery => 'Gallery';

  @override
  String get removePhoto => 'Remove photo';

  @override
  String get annotatePhoto => 'Draw on photo';

  @override
  String get titleEmpty => 'Please enter a title.';

  @override
  String textTooShort(int min) {
    return 'At least $min characters.';
  }

  @override
  String get descriptionEmpty => 'Please describe this spot.';

  @override
  String get categoryRequired => 'Choose a category.';

  @override
  String get photosRequired => 'Add at least one photo.';

  @override
  String photosMax(int max) {
    return '$max photos maximum.';
  }

  @override
  String get locationRequired => 'Set the location of the spot.';

  @override
  String get useMyLocation => 'Use my location';

  @override
  String get searchAddress => 'Search an address';

  @override
  String get searchAddressHint => 'Address, place…';

  @override
  String get noAddressFound => 'No address found.';

  @override
  String get tagDuplicate => 'This tag is already added.';

  @override
  String tagsTooMany(int max) {
    return '$max tags maximum.';
  }

  @override
  String get publishSpot => 'Publish spot';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get spotPublished => 'Spot published!';

  @override
  String get spotUpdated => 'Spot updated.';

  @override
  String get annotationTitle => 'Draw on photo';

  @override
  String get undo => 'Undo';

  @override
  String get clearDrawing => 'Clear drawing';

  @override
  String get done => 'Done';

  @override
  String get shareAction => 'Share';

  @override
  String shareSpotMessage(String title, String link) {
    return 'Check out “$title” on SpotShare: $link';
  }

  @override
  String get backToFeed => 'Back to feed';

  @override
  String get changeAvatar => 'Change profile photo';

  @override
  String get removeAvatar => 'Remove photo';

  @override
  String get offlineBanner => 'You\'re offline. Showing saved content.';

  @override
  String get spotSavedOffline =>
      'Spot saved. It will be published once you\'re back online.';

  @override
  String get spotEditSavedOffline =>
      'Changes saved. They will be published once you\'re back online.';

  @override
  String get pendingEditWaiting => 'Changes will be sent once you\'re online';

  @override
  String get pendingEditDiscard => 'Discard changes';

  @override
  String get discardPendingEditTitle => 'Discard these changes?';

  @override
  String get discardPendingEditMessage =>
      'The published spot will stay as it is.';

  @override
  String get pendingSpotsTitle => 'Waiting to be published';

  @override
  String get pendingSpotWaiting => 'Will be sent once you\'re online';

  @override
  String get pendingSpotSending => 'Sending…';

  @override
  String get pendingSpotFailed => 'Rejected by the server';

  @override
  String get pendingSpotRetry => 'Send again';

  @override
  String get pendingSpotDiscard => 'Delete from device';

  @override
  String get discardPendingSpotTitle => 'Delete this spot?';

  @override
  String get discardPendingSpotMessage =>
      'It hasn\'t been published yet: it will be lost, along with its photos.';

  @override
  String favoritesSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favorites',
      one: '1 favorite',
      zero: 'No favorites',
    );
    return '$_temp0';
  }

  @override
  String commentsSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comments',
      one: '1 comment',
      zero: 'No comments',
    );
    return '$_temp0';
  }

  @override
  String brushColorName(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'red': 'Red',
      'yellow': 'Yellow',
      'white': 'White',
      'black': 'Black',
      'blue': 'Blue',
      'other': 'Brush color',
    });
    return '$_temp0';
  }

  @override
  String brushSizeName(String size) {
    String _temp0 = intl.Intl.selectLogic(size, {
      'thin': 'Thin brush',
      'medium': 'Medium brush',
      'other': 'Thick brush',
    });
    return '$_temp0';
  }
}
