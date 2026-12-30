import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'SpotShare'**
  String get appTitle;

  /// No description provided for @navFeed.
  ///
  /// In en, this message translates to:
  /// **'Feed'**
  String get navFeed;

  /// No description provided for @navMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get navMap;

  /// No description provided for @navCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get navCreate;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @optionSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get optionSystem;

  /// No description provided for @languageFrench.
  ///
  /// In en, this message translates to:
  /// **'Français'**
  String get languageFrench;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorGeneric;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'No network connection.'**
  String get errorNetwork;

  /// No description provided for @errorPermission.
  ///
  /// In en, this message translates to:
  /// **'You are not allowed to do this.'**
  String get errorPermission;

  /// No description provided for @signInTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get signInTitle;

  /// No description provided for @signInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Discover and share the best spots around you.'**
  String get signInSubtitle;

  /// No description provided for @signUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get signUpTitle;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @displayNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get displayNameLabel;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @signInButton.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signInButton;

  /// No description provided for @signUpButton.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get signUpButton;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @orSeparator.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get orSeparator;

  /// No description provided for @noAccountPrompt.
  ///
  /// In en, this message translates to:
  /// **'No account yet?'**
  String get noAccountPrompt;

  /// No description provided for @haveAccountPrompt.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get haveAccountPrompt;

  /// No description provided for @emailEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email.'**
  String get emailEmpty;

  /// No description provided for @emailInvalid.
  ///
  /// In en, this message translates to:
  /// **'This email address is not valid.'**
  String get emailInvalid;

  /// No description provided for @passwordEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password.'**
  String get passwordEmpty;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'At least {min} characters.'**
  String passwordTooShort(int min);

  /// No description provided for @displayNameEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name.'**
  String get displayNameEmpty;

  /// No description provided for @displayNameTooLong.
  ///
  /// In en, this message translates to:
  /// **'{max} characters maximum.'**
  String displayNameTooLong(int max);

  /// No description provided for @authInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password.'**
  String get authInvalidCredentials;

  /// No description provided for @authEmailInUse.
  ///
  /// In en, this message translates to:
  /// **'An account already exists with this email.'**
  String get authEmailInUse;

  /// No description provided for @authWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'This password is too weak.'**
  String get authWeakPassword;

  /// No description provided for @authUserDisabled.
  ///
  /// In en, this message translates to:
  /// **'This account has been disabled.'**
  String get authUserDisabled;

  /// No description provided for @authTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please try again later.'**
  String get authTooManyRequests;

  /// No description provided for @profileEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get profileEdit;

  /// No description provided for @bioLabel.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get bioLabel;

  /// No description provided for @bioPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'No bio yet.'**
  String get bioPlaceholder;

  /// No description provided for @favoriteCategoriesLabel.
  ///
  /// In en, this message translates to:
  /// **'Favorite categories'**
  String get favoriteCategoriesLabel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile updated.'**
  String get profileSaved;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @mySpots.
  ///
  /// In en, this message translates to:
  /// **'My spots'**
  String get mySpots;

  /// No description provided for @myFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get myFavorites;

  /// No description provided for @mySpotsEmpty.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t shared any spot yet.'**
  String get mySpotsEmpty;

  /// No description provided for @myFavoritesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No favorites yet.'**
  String get myFavoritesEmpty;

  /// No description provided for @profileMissing.
  ///
  /// In en, this message translates to:
  /// **'Your profile could not be loaded.'**
  String get profileMissing;

  /// No description provided for @categoryCafe.
  ///
  /// In en, this message translates to:
  /// **'Specialty coffee'**
  String get categoryCafe;

  /// No description provided for @categoryViewpoint.
  ///
  /// In en, this message translates to:
  /// **'Viewpoint'**
  String get categoryViewpoint;

  /// No description provided for @categoryStreetArt.
  ///
  /// In en, this message translates to:
  /// **'Street art'**
  String get categoryStreetArt;

  /// No description provided for @categoryRestaurant.
  ///
  /// In en, this message translates to:
  /// **'Unusual restaurant'**
  String get categoryRestaurant;

  /// No description provided for @categoryPark.
  ///
  /// In en, this message translates to:
  /// **'Urban park'**
  String get categoryPark;

  /// No description provided for @feedEmpty.
  ///
  /// In en, this message translates to:
  /// **'No spots yet. Be the first to share one!'**
  String get feedEmpty;

  /// No description provided for @seedDemoSpots.
  ///
  /// In en, this message translates to:
  /// **'Load demo spots'**
  String get seedDemoSpots;

  /// No description provided for @spotNotFound.
  ///
  /// In en, this message translates to:
  /// **'This spot no longer exists.'**
  String get spotNotFound;

  /// No description provided for @spotDescription.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get spotDescription;

  /// No description provided for @spotAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get spotAddress;

  /// No description provided for @spotTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get spotTags;

  /// No description provided for @spotNoPhotos.
  ///
  /// In en, this message translates to:
  /// **'No photos'**
  String get spotNoPhotos;

  /// No description provided for @spotSharedBy.
  ///
  /// In en, this message translates to:
  /// **'Shared by {name}'**
  String spotSharedBy(String name);

  /// No description provided for @reviewsTitle.
  ///
  /// In en, this message translates to:
  /// **'Community reviews'**
  String get reviewsTitle;

  /// No description provided for @reviewsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet.'**
  String get reviewsEmpty;

  /// No description provided for @noRatingYet.
  ///
  /// In en, this message translates to:
  /// **'Not rated yet'**
  String get noRatingYet;

  /// No description provided for @ratingCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 review} other{{count} reviews}}'**
  String ratingCount(int count);

  /// No description provided for @ratingSemantics.
  ///
  /// In en, this message translates to:
  /// **'Rated {rating} out of 5'**
  String ratingSemantics(String rating);

  /// No description provided for @photoCounter.
  ///
  /// In en, this message translates to:
  /// **'{current} / {total}'**
  String photoCounter(int current, int total);

  /// No description provided for @photoSemantics.
  ///
  /// In en, this message translates to:
  /// **'Photo {current} of {total}'**
  String photoSemantics(int current, int total);

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @favoriteAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get favoriteAdd;

  /// No description provided for @favoriteRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get favoriteRemove;

  /// No description provided for @rateAction.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get rateAction;

  /// No description provided for @rateSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Rate this spot'**
  String get rateSheetTitle;

  /// No description provided for @starSemantics.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 star} other{{count} stars}}'**
  String starSemantics(int count);

  /// No description provided for @ratingRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a rating.'**
  String get ratingRequired;

  /// No description provided for @reviewCommentHint.
  ///
  /// In en, this message translates to:
  /// **'Share your experience (optional)'**
  String get reviewCommentHint;

  /// No description provided for @publish.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get publish;

  /// No description provided for @reviewSaved.
  ///
  /// In en, this message translates to:
  /// **'Thanks for your review!'**
  String get reviewSaved;

  /// No description provided for @commentsAction.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get commentsAction;

  /// No description provided for @commentsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No comments yet. Start the conversation!'**
  String get commentsEmpty;

  /// No description provided for @commentHint.
  ///
  /// In en, this message translates to:
  /// **'Add a comment…'**
  String get commentHint;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @deleteComment.
  ///
  /// In en, this message translates to:
  /// **'Delete comment'**
  String get deleteComment;

  /// No description provided for @textTooLong.
  ///
  /// In en, this message translates to:
  /// **'{max} characters maximum.'**
  String textTooLong(int max);

  /// No description provided for @openDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get openDetails;

  /// No description provided for @mapRadiusAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get mapRadiusAll;

  /// No description provided for @mapRadiusKm.
  ///
  /// In en, this message translates to:
  /// **'{km} km'**
  String mapRadiusKm(int km);

  /// No description provided for @myLocation.
  ///
  /// In en, this message translates to:
  /// **'My location'**
  String get myLocation;

  /// No description provided for @locationServiceDisabled.
  ///
  /// In en, this message translates to:
  /// **'Location services are turned off.'**
  String get locationServiceDisabled;

  /// No description provided for @locationPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Location permission denied.'**
  String get locationPermissionDenied;

  /// No description provided for @locationDeniedForever.
  ///
  /// In en, this message translates to:
  /// **'Location is blocked for SpotShare. Enable it in the settings.'**
  String get locationDeniedForever;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get openSettings;

  /// No description provided for @distanceMeters.
  ///
  /// In en, this message translates to:
  /// **'{meters} m'**
  String distanceMeters(int meters);

  /// No description provided for @distanceKm.
  ///
  /// In en, this message translates to:
  /// **'{km} km'**
  String distanceKm(String km);

  /// No description provided for @mapNoSpotsInRadius.
  ///
  /// In en, this message translates to:
  /// **'No spots in this area. Try a wider radius.'**
  String get mapNoSpotsInRadius;

  /// No description provided for @mapClusterSemantics.
  ///
  /// In en, this message translates to:
  /// **'{count} spots'**
  String mapClusterSemantics(int count);

  /// No description provided for @mapAttribution.
  ///
  /// In en, this message translates to:
  /// **'© OpenStreetMap contributors'**
  String get mapAttribution;

  /// No description provided for @createSpotTitle.
  ///
  /// In en, this message translates to:
  /// **'New spot'**
  String get createSpotTitle;

  /// No description provided for @editSpotTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit spot'**
  String get editSpotTitle;

  /// No description provided for @editAction.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editAction;

  /// No description provided for @spotTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get spotTitleLabel;

  /// No description provided for @spotDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get spotDescriptionLabel;

  /// No description provided for @spotCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get spotCategoryLabel;

  /// No description provided for @spotPhotosLabel.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get spotPhotosLabel;

  /// No description provided for @spotLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get spotLocationLabel;

  /// No description provided for @spotTagsLabel.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get spotTagsLabel;

  /// No description provided for @tagHint.
  ///
  /// In en, this message translates to:
  /// **'Add a tag and press Enter'**
  String get tagHint;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get takePhoto;

  /// No description provided for @pickFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get pickFromGallery;

  /// No description provided for @removePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get removePhoto;

  /// No description provided for @annotatePhoto.
  ///
  /// In en, this message translates to:
  /// **'Draw on photo'**
  String get annotatePhoto;

  /// No description provided for @titleEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please enter a title.'**
  String get titleEmpty;

  /// No description provided for @textTooShort.
  ///
  /// In en, this message translates to:
  /// **'At least {min} characters.'**
  String textTooShort(int min);

  /// No description provided for @descriptionEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please describe this spot.'**
  String get descriptionEmpty;

  /// No description provided for @categoryRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a category.'**
  String get categoryRequired;

  /// No description provided for @photosRequired.
  ///
  /// In en, this message translates to:
  /// **'Add at least one photo.'**
  String get photosRequired;

  /// No description provided for @photosMax.
  ///
  /// In en, this message translates to:
  /// **'{max} photos maximum.'**
  String photosMax(int max);

  /// No description provided for @locationRequired.
  ///
  /// In en, this message translates to:
  /// **'Set the location of the spot.'**
  String get locationRequired;

  /// No description provided for @useMyLocation.
  ///
  /// In en, this message translates to:
  /// **'Use my location'**
  String get useMyLocation;

  /// No description provided for @searchAddress.
  ///
  /// In en, this message translates to:
  /// **'Search an address'**
  String get searchAddress;

  /// No description provided for @searchAddressHint.
  ///
  /// In en, this message translates to:
  /// **'Address, place…'**
  String get searchAddressHint;

  /// No description provided for @noAddressFound.
  ///
  /// In en, this message translates to:
  /// **'No address found.'**
  String get noAddressFound;

  /// No description provided for @tagDuplicate.
  ///
  /// In en, this message translates to:
  /// **'This tag is already added.'**
  String get tagDuplicate;

  /// No description provided for @tagsTooMany.
  ///
  /// In en, this message translates to:
  /// **'{max} tags maximum.'**
  String tagsTooMany(int max);

  /// No description provided for @publishSpot.
  ///
  /// In en, this message translates to:
  /// **'Publish spot'**
  String get publishSpot;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @spotPublished.
  ///
  /// In en, this message translates to:
  /// **'Spot published!'**
  String get spotPublished;

  /// No description provided for @spotUpdated.
  ///
  /// In en, this message translates to:
  /// **'Spot updated.'**
  String get spotUpdated;

  /// No description provided for @annotationTitle.
  ///
  /// In en, this message translates to:
  /// **'Draw on photo'**
  String get annotationTitle;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @clearDrawing.
  ///
  /// In en, this message translates to:
  /// **'Clear drawing'**
  String get clearDrawing;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @brushColor.
  ///
  /// In en, this message translates to:
  /// **'Brush color'**
  String get brushColor;

  /// No description provided for @brushSize.
  ///
  /// In en, this message translates to:
  /// **'Brush size'**
  String get brushSize;

  /// No description provided for @shareAction.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareAction;

  /// Text sent through the native share sheet
  ///
  /// In en, this message translates to:
  /// **'Check out “{title}” on SpotShare: {link}'**
  String shareSpotMessage(String title, String link);

  /// No description provided for @backToFeed.
  ///
  /// In en, this message translates to:
  /// **'Back to feed'**
  String get backToFeed;

  /// No description provided for @changeAvatar.
  ///
  /// In en, this message translates to:
  /// **'Change profile photo'**
  String get changeAvatar;

  /// No description provided for @removeAvatar.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get removeAvatar;

  /// No description provided for @offlineBanner.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. Showing saved content.'**
  String get offlineBanner;

  /// No description provided for @spotSavedOffline.
  ///
  /// In en, this message translates to:
  /// **'Spot saved. It will be published once you\'re back online.'**
  String get spotSavedOffline;

  /// No description provided for @spotEditSavedOffline.
  ///
  /// In en, this message translates to:
  /// **'Changes saved. They will be published once you\'re back online.'**
  String get spotEditSavedOffline;

  /// No description provided for @pendingEditWaiting.
  ///
  /// In en, this message translates to:
  /// **'Changes will be sent once you\'re online'**
  String get pendingEditWaiting;

  /// No description provided for @pendingEditDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard changes'**
  String get pendingEditDiscard;

  /// No description provided for @discardPendingEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard these changes?'**
  String get discardPendingEditTitle;

  /// No description provided for @discardPendingEditMessage.
  ///
  /// In en, this message translates to:
  /// **'The published spot will stay as it is.'**
  String get discardPendingEditMessage;

  /// No description provided for @pendingSpotsTitle.
  ///
  /// In en, this message translates to:
  /// **'Waiting to be published'**
  String get pendingSpotsTitle;

  /// No description provided for @pendingSpotWaiting.
  ///
  /// In en, this message translates to:
  /// **'Will be sent once you\'re online'**
  String get pendingSpotWaiting;

  /// No description provided for @pendingSpotSending.
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get pendingSpotSending;

  /// No description provided for @pendingSpotFailed.
  ///
  /// In en, this message translates to:
  /// **'Rejected by the server'**
  String get pendingSpotFailed;

  /// No description provided for @pendingSpotRetry.
  ///
  /// In en, this message translates to:
  /// **'Send again'**
  String get pendingSpotRetry;

  /// No description provided for @pendingSpotDiscard.
  ///
  /// In en, this message translates to:
  /// **'Delete from device'**
  String get pendingSpotDiscard;

  /// No description provided for @discardPendingSpotTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this spot?'**
  String get discardPendingSpotTitle;

  /// No description provided for @discardPendingSpotMessage.
  ///
  /// In en, this message translates to:
  /// **'It hasn\'t been published yet: it will be lost, along with its photos.'**
  String get discardPendingSpotMessage;

  /// No description provided for @favoritesSemantics.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No favorites} =1{1 favorite} other{{count} favorites}}'**
  String favoritesSemantics(int count);

  /// No description provided for @commentsSemantics.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No comments} =1{1 comment} other{{count} comments}}'**
  String commentsSemantics(int count);

  /// No description provided for @brushColorName.
  ///
  /// In en, this message translates to:
  /// **'{color, select, red{Red} yellow{Yellow} white{White} black{Black} blue{Blue} other{Brush color}}'**
  String brushColorName(String color);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
