import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'بنود'**
  String get appTitle;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navClients.
  ///
  /// In en, this message translates to:
  /// **'Clients'**
  String get navClients;

  /// No description provided for @navProjects.
  ///
  /// In en, this message translates to:
  /// **'Projects'**
  String get navProjects;

  /// No description provided for @navProviders.
  ///
  /// In en, this message translates to:
  /// **'Providers'**
  String get navProviders;

  /// No description provided for @navMorePersonal.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get navMorePersonal;

  /// No description provided for @navMoreOffice.
  ///
  /// In en, this message translates to:
  /// **'Office'**
  String get navMoreOffice;

  /// No description provided for @navModulesSection.
  ///
  /// In en, this message translates to:
  /// **'Modules'**
  String get navModulesSection;

  /// No description provided for @accountSwitchLongPressHint.
  ///
  /// In en, this message translates to:
  /// **'Long press to choose account'**
  String get accountSwitchLongPressHint;

  /// No description provided for @notificationsInboxTitle.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get notificationsInboxTitle;

  /// No description provided for @notificationsInboxDescription.
  ///
  /// In en, this message translates to:
  /// **'Alerts and updates will appear here when available.'**
  String get notificationsInboxDescription;

  /// No description provided for @notificationsScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsScreenTitle;

  /// No description provided for @notificationsMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get notificationsMarkAllRead;

  /// No description provided for @notificationsMarkAllReadDone.
  ///
  /// In en, this message translates to:
  /// **'All notifications marked as read'**
  String get notificationsMarkAllReadDone;

  /// No description provided for @navDirectory.
  ///
  /// In en, this message translates to:
  /// **'Directory'**
  String get navDirectory;

  /// No description provided for @directoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Directory'**
  String get directoryTitle;

  /// No description provided for @navItems.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get navItems;

  /// No description provided for @projectDetailTabProviders.
  ///
  /// In en, this message translates to:
  /// **'Providers'**
  String get projectDetailTabProviders;

  /// No description provided for @projectDetailTabPhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get projectDetailTabPhotos;

  /// No description provided for @projectDetailProvidersSegmentAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get projectDetailProvidersSegmentAll;

  /// No description provided for @projectDetailProvidersSegmentSuppliers.
  ///
  /// In en, this message translates to:
  /// **'Suppliers'**
  String get projectDetailProvidersSegmentSuppliers;

  /// No description provided for @projectDetailProvidersSegmentCraftsmen.
  ///
  /// In en, this message translates to:
  /// **'Craftsmen'**
  String get projectDetailProvidersSegmentCraftsmen;

  /// No description provided for @projectDetailNewVoucher.
  ///
  /// In en, this message translates to:
  /// **'New voucher'**
  String get projectDetailNewVoucher;

  /// No description provided for @projectDetailUploadPhotos.
  ///
  /// In en, this message translates to:
  /// **'Upload photos'**
  String get projectDetailUploadPhotos;

  /// No description provided for @projectDetailPhotosEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No photos yet'**
  String get projectDetailPhotosEmptyTitle;

  /// No description provided for @projectDetailPhotosEmptyDescription.
  ///
  /// In en, this message translates to:
  /// **'Project photos appear here. Use Upload photos to add from the camera or gallery.'**
  String get projectDetailPhotosEmptyDescription;

  /// No description provided for @projectPhotosStageAll.
  ///
  /// In en, this message translates to:
  /// **'All stages'**
  String get projectPhotosStageAll;

  /// No description provided for @projectPhotosItemAll.
  ///
  /// In en, this message translates to:
  /// **'All items'**
  String get projectPhotosItemAll;

  /// No description provided for @projectPhotosFilterStage.
  ///
  /// In en, this message translates to:
  /// **'Stage'**
  String get projectPhotosFilterStage;

  /// No description provided for @projectPhotoStageBefore.
  ///
  /// In en, this message translates to:
  /// **'Before'**
  String get projectPhotoStageBefore;

  /// No description provided for @projectPhotoStageDuring.
  ///
  /// In en, this message translates to:
  /// **'During'**
  String get projectPhotoStageDuring;

  /// No description provided for @projectPhotoStageAfter.
  ///
  /// In en, this message translates to:
  /// **'After'**
  String get projectPhotoStageAfter;

  /// No description provided for @projectPhotosStageNone.
  ///
  /// In en, this message translates to:
  /// **'No stage'**
  String get projectPhotosStageNone;

  /// No description provided for @projectPhotosStageLabel.
  ///
  /// In en, this message translates to:
  /// **'Stage (optional)'**
  String get projectPhotosStageLabel;

  /// No description provided for @projectPhotosPickItemLabel.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get projectPhotosPickItemLabel;

  /// No description provided for @projectPhotosPickItemHint.
  ///
  /// In en, this message translates to:
  /// **'Choose an item'**
  String get projectPhotosPickItemHint;

  /// No description provided for @projectPhotosSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get projectPhotosSectionTitle;

  /// No description provided for @projectPhotosAttachSourceTitle.
  ///
  /// In en, this message translates to:
  /// **'Attach photos'**
  String get projectPhotosAttachSourceTitle;

  /// No description provided for @projectPhotosAttachUploadPrompt.
  ///
  /// In en, this message translates to:
  /// **'Tap to attach photos'**
  String get projectPhotosAttachUploadPrompt;

  /// No description provided for @projectPhotosAttachCameraSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get projectPhotosAttachCameraSubtitle;

  /// No description provided for @projectPhotosSubmitUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload photos'**
  String get projectPhotosSubmitUpload;

  /// No description provided for @projectPhotoUploadDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard photo upload?'**
  String get projectPhotoUploadDiscardTitle;

  /// No description provided for @projectPhotoUploadDiscardDescription.
  ///
  /// In en, this message translates to:
  /// **'You have photos that haven\'t been uploaded yet. Leave without uploading?'**
  String get projectPhotoUploadDiscardDescription;

  /// No description provided for @projectPhotosStartUpload.
  ///
  /// In en, this message translates to:
  /// **'Choose photos'**
  String get projectPhotosStartUpload;

  /// No description provided for @projectPhotosUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Upload failed. Try again.'**
  String get projectPhotosUploadFailed;

  /// No description provided for @projectPhotosSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String projectPhotosSelectedCount(String count);

  /// No description provided for @projectPhotosShareSoon.
  ///
  /// In en, this message translates to:
  /// **'Share coming soon'**
  String get projectPhotosShareSoon;

  /// No description provided for @projectPhotosDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete selected photos?'**
  String get projectPhotosDeleteConfirm;

  /// No description provided for @projectPhotoReceiptBadge.
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get projectPhotoReceiptBadge;

  /// No description provided for @projectPhotosQuota.
  ///
  /// In en, this message translates to:
  /// **'{used} / {cap} account photos'**
  String projectPhotosQuota(String used, String cap);

  /// No description provided for @projectPhotosNoPermissionTitle.
  ///
  /// In en, this message translates to:
  /// **'No access'**
  String get projectPhotosNoPermissionTitle;

  /// No description provided for @projectPhotosNoPermissionDescription.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to view project photos in this office.'**
  String get projectPhotosNoPermissionDescription;

  /// No description provided for @projectPhotoDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete photo'**
  String get projectPhotoDelete;

  /// No description provided for @subscriptionLimitPhotoLibraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Photo library limit reached'**
  String get subscriptionLimitPhotoLibraryTitle;

  /// No description provided for @subscriptionLimitPhotoLibraryMessage.
  ///
  /// In en, this message translates to:
  /// **'Maximum allowed: {limit}'**
  String subscriptionLimitPhotoLibraryMessage(String limit);

  /// No description provided for @navAdd.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get navAdd;

  /// No description provided for @menuTitle.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get menuTitle;

  /// No description provided for @accountScopePersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get accountScopePersonal;

  /// No description provided for @accountScopeOffice.
  ///
  /// In en, this message translates to:
  /// **'Office'**
  String get accountScopeOffice;

  /// No description provided for @accountSwitchTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose account'**
  String get accountSwitchTitle;

  /// No description provided for @accountSwitchMenu.
  ///
  /// In en, this message translates to:
  /// **'Switch account'**
  String get accountSwitchMenu;

  /// No description provided for @officeOpenDashboard.
  ///
  /// In en, this message translates to:
  /// **'Open dashboard'**
  String get officeOpenDashboard;

  /// No description provided for @officeReadOnlyBanner.
  ///
  /// In en, this message translates to:
  /// **'This office is read-only. You can view data and export statements, but cannot add or edit transactions.'**
  String get officeReadOnlyBanner;

  /// No description provided for @officeReadOnlyActionBlocked.
  ///
  /// In en, this message translates to:
  /// **'This office is read-only — this action is not available.'**
  String get officeReadOnlyActionBlocked;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsThemeSection.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsThemeSection;

  /// No description provided for @settingsLanguageSection.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguageSection;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// No description provided for @settingsLanguageArabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get settingsLanguageArabic;

  /// No description provided for @settingsLanguageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get settingsLanguageEnglish;

  /// No description provided for @settingsPersistenceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not save settings on this device — choices reset after restart.'**
  String get settingsPersistenceUnavailable;

  /// No description provided for @received.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get received;

  /// No description provided for @spent.
  ///
  /// In en, this message translates to:
  /// **'Spent'**
  String get spent;

  /// No description provided for @remaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get remaining;

  /// No description provided for @activeClients.
  ///
  /// In en, this message translates to:
  /// **'Active clients'**
  String get activeClients;

  /// No description provided for @activeProjects.
  ///
  /// In en, this message translates to:
  /// **'Active projects'**
  String get activeProjects;

  /// No description provided for @homeAppName.
  ///
  /// In en, this message translates to:
  /// **'Bnood'**
  String get homeAppName;

  /// No description provided for @homeGreetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get homeGreetingMorning;

  /// No description provided for @homeGreetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get homeGreetingEvening;

  /// No description provided for @userProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get userProfileTitle;

  /// No description provided for @craftsmanLinkedClientsMeta.
  ///
  /// In en, this message translates to:
  /// **'{count,plural, =0{No linked clients} =1{1 linked client} other{{count} linked clients}}'**
  String craftsmanLinkedClientsMeta(int count);

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Finishing funds, simply'**
  String get homeSubtitle;

  /// No description provided for @homeTotalsCaption.
  ///
  /// In en, this message translates to:
  /// **'Active clients only · Since each project started'**
  String get homeTotalsCaption;

  /// No description provided for @homeSupplierSpendSection.
  ///
  /// In en, this message translates to:
  /// **'Supplier material spend'**
  String get homeSupplierSpendSection;

  /// No description provided for @homeSupplierSpendMeta.
  ///
  /// In en, this message translates to:
  /// **'Active clients only'**
  String get homeSupplierSpendMeta;

  /// No description provided for @homeRemainingLabel.
  ///
  /// In en, this message translates to:
  /// **'Remaining in active funds'**
  String get homeRemainingLabel;

  /// No description provided for @homeNoActiveClientsTitle.
  ///
  /// In en, this message translates to:
  /// **'No active clients'**
  String get homeNoActiveClientsTitle;

  /// No description provided for @homeNoActiveClientsDescription.
  ///
  /// In en, this message translates to:
  /// **'Add a client from the Clients tab to start tracking.'**
  String get homeNoActiveClientsDescription;

  /// No description provided for @homeNoActiveProjectsTitle.
  ///
  /// In en, this message translates to:
  /// **'No active projects'**
  String get homeNoActiveProjectsTitle;

  /// No description provided for @homeNoActiveProjectsDescription.
  ///
  /// In en, this message translates to:
  /// **'Add a project from the Projects tab to start tracking.'**
  String get homeNoActiveProjectsDescription;

  /// No description provided for @homeLoadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not load home'**
  String get homeLoadErrorTitle;

  /// No description provided for @clientsLoadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load clients'**
  String get clientsLoadErrorTitle;

  /// No description provided for @projectsLoadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load projects'**
  String get projectsLoadErrorTitle;

  /// No description provided for @clientDetailLoadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load client'**
  String get clientDetailLoadErrorTitle;

  /// No description provided for @providersLoadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load directory'**
  String get providersLoadErrorTitle;

  /// No description provided for @settingsLoadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load settings'**
  String get settingsLoadErrorTitle;

  /// No description provided for @clientMovementsLoadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not load movements'**
  String get clientMovementsLoadErrorTitle;

  /// No description provided for @movementsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search notes'**
  String get movementsSearchHint;

  /// No description provided for @movementsFilterSort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get movementsFilterSort;

  /// No description provided for @movementsFilterItem.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get movementsFilterItem;

  /// No description provided for @movementsFilterType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get movementsFilterType;

  /// No description provided for @movementsFilterDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get movementsFilterDate;

  /// No description provided for @movementsSortNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get movementsSortNewest;

  /// No description provided for @movementsSortOldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest'**
  String get movementsSortOldest;

  /// No description provided for @movementsFilterAllItems.
  ///
  /// In en, this message translates to:
  /// **'All items'**
  String get movementsFilterAllItems;

  /// No description provided for @movementsClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get movementsClearFilters;

  /// No description provided for @movementsClearFilter.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get movementsClearFilter;

  /// No description provided for @movementsDateFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get movementsDateFrom;

  /// No description provided for @movementsDateTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get movementsDateTo;

  /// No description provided for @movementsDateRangeSummary.
  ///
  /// In en, this message translates to:
  /// **'{from} — {to}'**
  String movementsDateRangeSummary(String from, String to);

  /// No description provided for @homeNoSupplierSpendTitle.
  ///
  /// In en, this message translates to:
  /// **'No material spend yet'**
  String get homeNoSupplierSpendTitle;

  /// No description provided for @homeNoSupplierSpendDescription.
  ///
  /// In en, this message translates to:
  /// **'Supplier purchases for active clients will show here after you record material expenses.'**
  String get homeNoSupplierSpendDescription;

  /// No description provided for @homeCraftsmenSection.
  ///
  /// In en, this message translates to:
  /// **'Craftsmen with recent labor'**
  String get homeCraftsmenSection;

  /// No description provided for @homeNoCraftsmenTitle.
  ///
  /// In en, this message translates to:
  /// **'No recent labor payments'**
  String get homeNoCraftsmenTitle;

  /// No description provided for @homeNoCraftsmenDescription.
  ///
  /// In en, this message translates to:
  /// **'Labor spend for active clients will show here after you record craftsman payments.'**
  String get homeNoCraftsmenDescription;

  /// No description provided for @deleteMovementTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this transaction?'**
  String get deleteMovementTitle;

  /// No description provided for @deleteMovementBody.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone. Balances and statements will update.'**
  String get deleteMovementBody;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @statusLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get statusLoading;

  /// No description provided for @addClient.
  ///
  /// In en, this message translates to:
  /// **'Add client'**
  String get addClient;

  /// No description provided for @clientName.
  ///
  /// In en, this message translates to:
  /// **'Client name'**
  String get clientName;

  /// No description provided for @clientNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter client name'**
  String get clientNameRequired;

  /// No description provided for @clientNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Tower North'**
  String get clientNameHint;

  /// No description provided for @pickFromContacts.
  ///
  /// In en, this message translates to:
  /// **'Choose from contacts'**
  String get pickFromContacts;

  /// No description provided for @contactsPermissionDeniedBody.
  ///
  /// In en, this message translates to:
  /// **'Contacts access is needed to fill name and phone from your address book.'**
  String get contactsPermissionDeniedBody;

  /// No description provided for @contactsPermissionRestrictedBody.
  ///
  /// In en, this message translates to:
  /// **'Contacts access is restricted on this device.'**
  String get contactsPermissionRestrictedBody;

  /// No description provided for @contactsPermissionSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Allow contacts access'**
  String get contactsPermissionSettingsTitle;

  /// No description provided for @contactsPermissionSettingsBody.
  ///
  /// In en, this message translates to:
  /// **'Open Settings to allow contacts access, then try import again.'**
  String get contactsPermissionSettingsBody;

  /// No description provided for @contactsPermissionOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get contactsPermissionOpenSettings;

  /// No description provided for @contactPickFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open contacts. You can still enter details manually.'**
  String get contactPickFailed;

  /// No description provided for @contactPickChoosePhone.
  ///
  /// In en, this message translates to:
  /// **'Choose a phone number'**
  String get contactPickChoosePhone;

  /// No description provided for @phoneOptional.
  ///
  /// In en, this message translates to:
  /// **'Phone (optional)'**
  String get phoneOptional;

  /// No description provided for @clientPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'01XXXXXXXXX'**
  String get clientPhoneHint;

  /// No description provided for @whatsapp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get whatsapp;

  /// No description provided for @receive.
  ///
  /// In en, this message translates to:
  /// **'Receive'**
  String get receive;

  /// No description provided for @spend.
  ///
  /// In en, this message translates to:
  /// **'Spend'**
  String get spend;

  /// No description provided for @cash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get cash;

  /// No description provided for @transfer.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get transfer;

  /// No description provided for @materials.
  ///
  /// In en, this message translates to:
  /// **'Materials'**
  String get materials;

  /// No description provided for @labor.
  ///
  /// In en, this message translates to:
  /// **'Labor'**
  String get labor;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @descriptionOptional.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get descriptionOptional;

  /// No description provided for @item.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get item;

  /// No description provided for @supplier.
  ///
  /// In en, this message translates to:
  /// **'Supplier'**
  String get supplier;

  /// No description provided for @craftsman.
  ///
  /// In en, this message translates to:
  /// **'Craftsman'**
  String get craftsman;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @seeAllWithCount.
  ///
  /// In en, this message translates to:
  /// **'See all ({count})'**
  String seeAllWithCount(int count);

  /// No description provided for @movements.
  ///
  /// In en, this message translates to:
  /// **'Movements'**
  String get movements;

  /// No description provided for @whatsappLaunchFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open WhatsApp'**
  String get whatsappLaunchFailed;

  /// No description provided for @whatsappInvalidPhone.
  ///
  /// In en, this message translates to:
  /// **'This phone number can\'t open in WhatsApp'**
  String get whatsappInvalidPhone;

  /// No description provided for @engineerFee.
  ///
  /// In en, this message translates to:
  /// **'Profit percentage (info)'**
  String get engineerFee;

  /// No description provided for @paid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paid;

  /// No description provided for @craftsmen.
  ///
  /// In en, this message translates to:
  /// **'Craftsmen'**
  String get craftsmen;

  /// No description provided for @assignCraftsmen.
  ///
  /// In en, this message translates to:
  /// **'Assign craftsmen'**
  String get assignCraftsmen;

  /// No description provided for @assignSuppliers.
  ///
  /// In en, this message translates to:
  /// **'Assign suppliers'**
  String get assignSuppliers;

  /// No description provided for @clientDetailNoSuppliers.
  ///
  /// In en, this message translates to:
  /// **'No suppliers linked yet'**
  String get clientDetailNoSuppliers;

  /// No description provided for @clientDetailSuppliersEmptyDescription.
  ///
  /// In en, this message translates to:
  /// **'Link suppliers to this client to track materials and agreements.'**
  String get clientDetailSuppliersEmptyDescription;

  /// No description provided for @homeSuppliersSection.
  ///
  /// In en, this message translates to:
  /// **'Suppliers'**
  String get homeSuppliersSection;

  /// No description provided for @homeNoSuppliersTitle.
  ///
  /// In en, this message translates to:
  /// **'No active suppliers'**
  String get homeNoSuppliersTitle;

  /// No description provided for @homeNoSuppliersDescription.
  ///
  /// In en, this message translates to:
  /// **'Add suppliers from the directory or link them to a client.'**
  String get homeNoSuppliersDescription;

  /// No description provided for @clientDetailNoCraftsmen.
  ///
  /// In en, this message translates to:
  /// **'No craftsmen on this project yet'**
  String get clientDetailNoCraftsmen;

  /// No description provided for @clientDetailNoItemSpend.
  ///
  /// In en, this message translates to:
  /// **'No item spend recorded yet'**
  String get clientDetailNoItemSpend;

  /// No description provided for @clientDetailNoMovements.
  ///
  /// In en, this message translates to:
  /// **'No movements yet'**
  String get clientDetailNoMovements;

  /// No description provided for @clientDetailCraftsmenEmptyDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose craftsmen from your directory to link them to this project.'**
  String get clientDetailCraftsmenEmptyDescription;

  /// No description provided for @engineerEstimatedProfitTitle.
  ///
  /// In en, this message translates to:
  /// **'Estimated profit'**
  String get engineerEstimatedProfitTitle;

  /// No description provided for @engineerFeeNoRate.
  ///
  /// In en, this message translates to:
  /// **'No rate set'**
  String get engineerFeeNoRate;

  /// No description provided for @engineerFeePercentCaption.
  ///
  /// In en, this message translates to:
  /// **'{percent} of spend'**
  String engineerFeePercentCaption(String percent);

  /// No description provided for @engineerFeeInternalOnly.
  ///
  /// In en, this message translates to:
  /// **'Internal only'**
  String get engineerFeeInternalOnly;

  /// No description provided for @engineerFeeUndefined.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get engineerFeeUndefined;

  /// No description provided for @engineerFeeSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Profit percentage'**
  String get engineerFeeSheetTitle;

  /// No description provided for @engineerFeePercentFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Profit percentage'**
  String get engineerFeePercentFieldLabel;

  /// No description provided for @engineerFeePercentPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get engineerFeePercentPlaceholder;

  /// No description provided for @engineerFeeSheetCaption.
  ///
  /// In en, this message translates to:
  /// **'Estimated internal profit only. It is not deducted from the fund, does not create client receivables, and does not appear on the client statement or PDF. Leave blank to clear.'**
  String get engineerFeeSheetCaption;

  /// No description provided for @engineerFeePercentInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter 0–100 or leave blank'**
  String get engineerFeePercentInvalid;

  /// No description provided for @clientReceiveMovementDetail.
  ///
  /// In en, this message translates to:
  /// **'Payment from client'**
  String get clientReceiveMovementDetail;

  /// No description provided for @clientDetailUnspecifiedItem.
  ///
  /// In en, this message translates to:
  /// **'Unspecified item'**
  String get clientDetailUnspecifiedItem;

  /// No description provided for @clientDetailNoDescription.
  ///
  /// In en, this message translates to:
  /// **'No description'**
  String get clientDetailNoDescription;

  /// No description provided for @archiveClientTitle.
  ///
  /// In en, this message translates to:
  /// **'Archive client?'**
  String get archiveClientTitle;

  /// No description provided for @archiveClientDescription.
  ///
  /// In en, this message translates to:
  /// **'Archive {name}? This is one-way — archived clients stay read-only.'**
  String archiveClientDescription(String name);

  /// No description provided for @archiveProjectTitle.
  ///
  /// In en, this message translates to:
  /// **'Archive project?'**
  String get archiveProjectTitle;

  /// No description provided for @archiveProjectDescription.
  ///
  /// In en, this message translates to:
  /// **'Archive {name}? The project becomes read-only and drops off active totals.'**
  String archiveProjectDescription(String name);

  /// No description provided for @toastProjectArchived.
  ///
  /// In en, this message translates to:
  /// **'Project archived.'**
  String get toastProjectArchived;

  /// No description provided for @projectDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete project?'**
  String get projectDeleteTitle;

  /// No description provided for @projectDeleteDescription.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}? All vouchers for this project will be permanently deleted.'**
  String projectDeleteDescription(String name);

  /// No description provided for @toastProjectDeleted.
  ///
  /// In en, this message translates to:
  /// **'Project deleted.'**
  String get toastProjectDeleted;

  /// No description provided for @projectDeleteOfficeOnly.
  ///
  /// In en, this message translates to:
  /// **'Project delete needs the mobile archive API route on the server.'**
  String get projectDeleteOfficeOnly;

  /// No description provided for @toastProviderDeleted.
  ///
  /// In en, this message translates to:
  /// **'Removed from directory.'**
  String get toastProviderDeleted;

  /// No description provided for @clientsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name or phone'**
  String get clientsSearchHint;

  /// No description provided for @amountUnavailable.
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get amountUnavailable;

  /// No description provided for @clientDuplicateNameTitle.
  ///
  /// In en, this message translates to:
  /// **'Same client name'**
  String get clientDuplicateNameTitle;

  /// No description provided for @clientDuplicateNameDescription.
  ///
  /// In en, this message translates to:
  /// **'A client with this name already exists. Continue anyway?'**
  String get clientDuplicateNameDescription;

  /// No description provided for @clientDuplicateNameConfirm.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get clientDuplicateNameConfirm;

  /// No description provided for @clientDuplicatePhoneError.
  ///
  /// In en, this message translates to:
  /// **'This phone number is already used for another client.'**
  String get clientDuplicatePhoneError;

  /// No description provided for @clientDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete client?'**
  String get clientDeleteTitle;

  /// No description provided for @clientDeleteDescription.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}? All receipts and expenses for this client will be permanently deleted.'**
  String clientDeleteDescription(String name);

  /// No description provided for @clientDeleteHasActivityTitle.
  ///
  /// In en, this message translates to:
  /// **'Client has activity'**
  String get clientDeleteHasActivityTitle;

  /// No description provided for @clientDeleteHasActivityDescription.
  ///
  /// In en, this message translates to:
  /// **'This client has transactions or links. Archive instead to keep history.'**
  String get clientDeleteHasActivityDescription;

  /// No description provided for @clientDeleteArchiveInstead.
  ///
  /// In en, this message translates to:
  /// **'Archive instead'**
  String get clientDeleteArchiveInstead;

  /// No description provided for @clientArchivedBadge.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get clientArchivedBadge;

  /// No description provided for @clientLedgerNotOnlineTitle.
  ///
  /// In en, this message translates to:
  /// **'Ledger not online yet'**
  String get clientLedgerNotOnlineTitle;

  /// No description provided for @clientLedgerNotOnlineDescription.
  ///
  /// In en, this message translates to:
  /// **'Movements and balances will appear here after the online ledger ships.'**
  String get clientLedgerNotOnlineDescription;

  /// No description provided for @craftsmanAgreedAmount.
  ///
  /// In en, this message translates to:
  /// **'Agreed'**
  String get craftsmanAgreedAmount;

  /// No description provided for @suppliers.
  ///
  /// In en, this message translates to:
  /// **'Suppliers'**
  String get suppliers;

  /// No description provided for @statement.
  ///
  /// In en, this message translates to:
  /// **'Statement'**
  String get statement;

  /// No description provided for @period.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get period;

  /// No description provided for @openingBalance.
  ///
  /// In en, this message translates to:
  /// **'Opening balance'**
  String get openingBalance;

  /// No description provided for @closingBalance.
  ///
  /// In en, this message translates to:
  /// **'Closing balance'**
  String get closingBalance;

  /// No description provided for @sharePdf.
  ///
  /// In en, this message translates to:
  /// **'Share PDF'**
  String get sharePdf;

  /// No description provided for @createNew.
  ///
  /// In en, this message translates to:
  /// **'Create new'**
  String get createNew;

  /// No description provided for @archive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get archive;

  /// No description provided for @clientsFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get clientsFilterAll;

  /// No description provided for @clientsFilterActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get clientsFilterActive;

  /// No description provided for @clientsFilterArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get clientsFilterArchived;

  /// No description provided for @clientsNoArchivedTitle.
  ///
  /// In en, this message translates to:
  /// **'No archived clients'**
  String get clientsNoArchivedTitle;

  /// No description provided for @clientsNoArchivedDescription.
  ///
  /// In en, this message translates to:
  /// **'Archived clients appear here after you archive a project.'**
  String get clientsNoArchivedDescription;

  /// No description provided for @clientsNoClientsTitle.
  ///
  /// In en, this message translates to:
  /// **'No clients yet'**
  String get clientsNoClientsTitle;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @voucherAmountRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount greater than zero'**
  String get voucherAmountRequired;

  /// No description provided for @voucherSelectClient.
  ///
  /// In en, this message translates to:
  /// **'Select a client'**
  String get voucherSelectClient;

  /// No description provided for @voucherSelectItem.
  ///
  /// In en, this message translates to:
  /// **'Select an item'**
  String get voucherSelectItem;

  /// No description provided for @voucherDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard voucher?'**
  String get voucherDiscardTitle;

  /// No description provided for @voucherDiscardDescription.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved changes. Leave without saving?'**
  String get voucherDiscardDescription;

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @voucherProviderLinkedBadge.
  ///
  /// In en, this message translates to:
  /// **'Linked'**
  String get voucherProviderLinkedBadge;

  /// No description provided for @voucherLinkAgreementAmountOptional.
  ///
  /// In en, this message translates to:
  /// **'Agreement amount (optional)'**
  String get voucherLinkAgreementAmountOptional;

  /// No description provided for @voucherSelectCraftsman.
  ///
  /// In en, this message translates to:
  /// **'Select a craftsman'**
  String get voucherSelectCraftsman;

  /// No description provided for @voucherPickerSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get voucherPickerSearchHint;

  /// No description provided for @voucherPickerNoResults.
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get voucherPickerNoResults;

  /// No description provided for @voucherPickerEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get voucherPickerEmptyTitle;

  /// No description provided for @voucherReceiptPhoto.
  ///
  /// In en, this message translates to:
  /// **'Receipt photo'**
  String get voucherReceiptPhoto;

  /// No description provided for @voucherAttachCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get voucherAttachCamera;

  /// No description provided for @voucherAttachGallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get voucherAttachGallery;

  /// No description provided for @voucherAttachCameraSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Take a photo of the receipt'**
  String get voucherAttachCameraSubtitle;

  /// No description provided for @voucherAttachGallerySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose from your photos'**
  String get voucherAttachGallerySubtitle;

  /// No description provided for @voucherAttachUploadPrompt.
  ///
  /// In en, this message translates to:
  /// **'Tap to add a receipt photo'**
  String get voucherAttachUploadPrompt;

  /// No description provided for @voucherAttachSourceTitle.
  ///
  /// In en, this message translates to:
  /// **'Attach receipt'**
  String get voucherAttachSourceTitle;

  /// No description provided for @voucherReceiptCameraDenied.
  ///
  /// In en, this message translates to:
  /// **'Camera access was denied. You can enable it in Settings to photograph receipts.'**
  String get voucherReceiptCameraDenied;

  /// No description provided for @voucherReceiptCameraRestricted.
  ///
  /// In en, this message translates to:
  /// **'Camera access is restricted on this device.'**
  String get voucherReceiptCameraRestricted;

  /// No description provided for @voucherReceiptGalleryDenied.
  ///
  /// In en, this message translates to:
  /// **'Photo access was denied. You can enable it in Settings to attach gallery receipts.'**
  String get voucherReceiptGalleryDenied;

  /// No description provided for @voucherReceiptGalleryRestricted.
  ///
  /// In en, this message translates to:
  /// **'Photo access is restricted on this device.'**
  String get voucherReceiptGalleryRestricted;

  /// No description provided for @voucherReceiptAttachFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not attach the receipt. Try again.'**
  String get voucherReceiptAttachFailed;

  /// No description provided for @voucherReceiptUploadRetry.
  ///
  /// In en, this message translates to:
  /// **'Voucher saved. Tap Save again to retry uploading receipt photos.'**
  String get voucherReceiptUploadRetry;

  /// No description provided for @voucherReceiptDeleteRetry.
  ///
  /// In en, this message translates to:
  /// **'Voucher saved but a receipt could not be removed. Tap Save to try again.'**
  String get voucherReceiptDeleteRetry;

  /// No description provided for @voucherReceiptTooLarge.
  ///
  /// In en, this message translates to:
  /// **'This receipt image is too large. Try a smaller photo or save again after compression.'**
  String get voucherReceiptTooLarge;

  /// No description provided for @voucherReceiptCompressFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not prepare the receipt image for upload. Try another photo or save again.'**
  String get voucherReceiptCompressFailed;

  /// No description provided for @voucherReceiptInvalidMime.
  ///
  /// In en, this message translates to:
  /// **'This file type is not accepted. Use JPEG, PNG, or WebP.'**
  String get voucherReceiptInvalidMime;

  /// No description provided for @voucherAssignCraftsmanFirst.
  ///
  /// In en, this message translates to:
  /// **'Assign craftsmen to the project first'**
  String get voucherAssignCraftsmanFirst;

  /// No description provided for @amountHint.
  ///
  /// In en, this message translates to:
  /// **'0.00'**
  String get amountHint;

  /// No description provided for @voucherReceiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Receive voucher'**
  String get voucherReceiveTitle;

  /// No description provided for @voucherSpendTitle.
  ///
  /// In en, this message translates to:
  /// **'Spend voucher'**
  String get voucherSpendTitle;

  /// No description provided for @voucherSaveReceive.
  ///
  /// In en, this message translates to:
  /// **'Save receive'**
  String get voucherSaveReceive;

  /// No description provided for @voucherSaveSpend.
  ///
  /// In en, this message translates to:
  /// **'Save spend'**
  String get voucherSaveSpend;

  /// No description provided for @voucherReturnTab.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get voucherReturnTab;

  /// No description provided for @voucherReturnBadge.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get voucherReturnBadge;

  /// No description provided for @movementsTypeFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get movementsTypeFilterAll;

  /// No description provided for @voucherSpendReturnOption.
  ///
  /// In en, this message translates to:
  /// **'Supplier/craftsman return'**
  String get voucherSpendReturnOption;

  /// No description provided for @voucherClientRefundOption.
  ///
  /// In en, this message translates to:
  /// **'Refund to client'**
  String get voucherClientRefundOption;

  /// No description provided for @voucherPartialSpendReturn.
  ///
  /// In en, this message translates to:
  /// **'Partial return'**
  String get voucherPartialSpendReturn;

  /// No description provided for @voucherPartialClientRefund.
  ///
  /// In en, this message translates to:
  /// **'Refund to client'**
  String get voucherPartialClientRefund;

  /// No description provided for @voucherRegisterReturn.
  ///
  /// In en, this message translates to:
  /// **'Record return'**
  String get voucherRegisterReturn;

  /// No description provided for @voucherSpendReturnTitle.
  ///
  /// In en, this message translates to:
  /// **'Spend return'**
  String get voucherSpendReturnTitle;

  /// No description provided for @voucherClientRefundTitle.
  ///
  /// In en, this message translates to:
  /// **'Client refund'**
  String get voucherClientRefundTitle;

  /// No description provided for @voucherSaveSpendReturn.
  ///
  /// In en, this message translates to:
  /// **'Save return'**
  String get voucherSaveSpendReturn;

  /// No description provided for @voucherSaveClientRefund.
  ///
  /// In en, this message translates to:
  /// **'Save refund'**
  String get voucherSaveClientRefund;

  /// No description provided for @voucherSpendReturnMovementTitle.
  ///
  /// In en, this message translates to:
  /// **'Spend return'**
  String get voucherSpendReturnMovementTitle;

  /// No description provided for @voucherClientRefundMovementTitle.
  ///
  /// In en, this message translates to:
  /// **'Client refund'**
  String get voucherClientRefundMovementTitle;

  /// No description provided for @voucherReturnMaxAmountHint.
  ///
  /// In en, this message translates to:
  /// **'Maximum return: {amount}'**
  String voucherReturnMaxAmountHint(String amount);

  /// No description provided for @voucherLinkOriginalOptional.
  ///
  /// In en, this message translates to:
  /// **'Link to original voucher (optional)'**
  String get voucherLinkOriginalOptional;

  /// No description provided for @voucherLinkedOriginalLabel.
  ///
  /// In en, this message translates to:
  /// **'Linked voucher'**
  String get voucherLinkedOriginalLabel;

  /// No description provided for @voucherSelectOriginalVoucher.
  ///
  /// In en, this message translates to:
  /// **'Pick original voucher'**
  String get voucherSelectOriginalVoucher;

  /// No description provided for @voucherOriginalPickerSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search item, provider, notes, or amount'**
  String get voucherOriginalPickerSearchHint;

  /// No description provided for @voucherOriginalPickerNoResults.
  ///
  /// In en, this message translates to:
  /// **'No vouchers match your search or filters'**
  String get voucherOriginalPickerNoResults;

  /// No description provided for @voucherAvailableToReturn.
  ///
  /// In en, this message translates to:
  /// **'Available to return'**
  String get voucherAvailableToReturn;

  /// No description provided for @voucherLinkedOriginalSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Original voucher'**
  String get voucherLinkedOriginalSummaryTitle;

  /// No description provided for @voucherReturnProviderLabel.
  ///
  /// In en, this message translates to:
  /// **'Supplier / craftsman'**
  String get voucherReturnProviderLabel;

  /// No description provided for @voucherOriginalAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Voucher amount'**
  String get voucherOriginalAmountLabel;

  /// No description provided for @voucherMaxReturnableLabel.
  ///
  /// In en, this message translates to:
  /// **'Max returnable'**
  String get voucherMaxReturnableLabel;

  /// No description provided for @voucherChangeOriginalVoucher.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get voucherChangeOriginalVoucher;

  /// No description provided for @voucherClearOriginalVoucher.
  ///
  /// In en, this message translates to:
  /// **'Unlink'**
  String get voucherClearOriginalVoucher;

  /// No description provided for @voucherSelectReturnProvider.
  ///
  /// In en, this message translates to:
  /// **'Select supplier or craftsman'**
  String get voucherSelectReturnProvider;

  /// No description provided for @voucherReturnDateBeforeOriginal.
  ///
  /// In en, this message translates to:
  /// **'Return date cannot be before the original voucher date'**
  String get voucherReturnDateBeforeOriginal;

  /// No description provided for @voucherNoOriginalVouchers.
  ///
  /// In en, this message translates to:
  /// **'No matching vouchers to link'**
  String get voucherNoOriginalVouchers;

  /// No description provided for @voucherReturnAmountExceedsMax.
  ///
  /// In en, this message translates to:
  /// **'Amount exceeds the maximum returnable'**
  String get voucherReturnAmountExceedsMax;

  /// No description provided for @voucherRefundExceedsBalance.
  ///
  /// In en, this message translates to:
  /// **'Refund amount exceeds the remaining balance'**
  String get voucherRefundExceedsBalance;

  /// No description provided for @expenseCategory.
  ///
  /// In en, this message translates to:
  /// **'Expense category'**
  String get expenseCategory;

  /// No description provided for @voucherContextGeneric.
  ///
  /// In en, this message translates to:
  /// **'General voucher · choose client and movement type'**
  String get voucherContextGeneric;

  /// No description provided for @voucherContextClient.
  ///
  /// In en, this message translates to:
  /// **'Voucher for {clientName} · you can change the client below'**
  String voucherContextClient(String clientName);

  /// No description provided for @noteOptionalHint.
  ///
  /// In en, this message translates to:
  /// **'Optional…'**
  String get noteOptionalHint;

  /// No description provided for @paymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment method'**
  String get paymentMethod;

  /// No description provided for @directorySuppliersHint.
  ///
  /// In en, this message translates to:
  /// **'Material suppliers · recorded payments only, no payables or credit balances.'**
  String get directorySuppliersHint;

  /// No description provided for @directoryCraftsmenHint.
  ///
  /// In en, this message translates to:
  /// **'Your general craftsman roster · a craftsman can be linked to more than one client.'**
  String get directoryCraftsmenHint;

  /// No description provided for @directorySupplierKindMeta.
  ///
  /// In en, this message translates to:
  /// **'Materials supplier'**
  String get directorySupplierKindMeta;

  /// No description provided for @directoryEmptySuppliersTitle.
  ///
  /// In en, this message translates to:
  /// **'No suppliers yet'**
  String get directoryEmptySuppliersTitle;

  /// No description provided for @directoryEmptySuppliersDescription.
  ///
  /// In en, this message translates to:
  /// **'Add a supplier to your directory, then link them on material spend vouchers.'**
  String get directoryEmptySuppliersDescription;

  /// No description provided for @directoryEmptyCraftsmenTitle.
  ///
  /// In en, this message translates to:
  /// **'No craftsmen yet'**
  String get directoryEmptyCraftsmenTitle;

  /// No description provided for @directoryEmptyCraftsmenDescription.
  ///
  /// In en, this message translates to:
  /// **'Add a craftsman to your directory, then assign them from a client project.'**
  String get directoryEmptyCraftsmenDescription;

  /// No description provided for @directoryAddSupplier.
  ///
  /// In en, this message translates to:
  /// **'Add supplier'**
  String get directoryAddSupplier;

  /// No description provided for @directoryAddCraftsman.
  ///
  /// In en, this message translates to:
  /// **'Add craftsman'**
  String get directoryAddCraftsman;

  /// No description provided for @directoryCraftsmanProjectsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} projects'**
  String directoryCraftsmanProjectsCount(int count);

  /// No description provided for @directoryViewDetails.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get directoryViewDetails;

  /// No description provided for @archiveSupplierTitle.
  ///
  /// In en, this message translates to:
  /// **'Archive supplier?'**
  String get archiveSupplierTitle;

  /// No description provided for @archiveSupplierDescription.
  ///
  /// In en, this message translates to:
  /// **'{name} will be hidden from pickers. Payment history is kept.'**
  String archiveSupplierDescription(String name);

  /// No description provided for @archiveCraftsmanTitle.
  ///
  /// In en, this message translates to:
  /// **'Archive craftsman?'**
  String get archiveCraftsmanTitle;

  /// No description provided for @archiveCraftsmanDescription.
  ///
  /// In en, this message translates to:
  /// **'{name} will be hidden from pickers. Labor history is kept.'**
  String archiveCraftsmanDescription(String name);

  /// No description provided for @supplierNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter supplier name'**
  String get supplierNameRequired;

  /// No description provided for @craftsmanNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter craftsman name'**
  String get craftsmanNameRequired;

  /// No description provided for @craftsmanPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get craftsmanPhoneLabel;

  /// No description provided for @craftsmanPhoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a phone number'**
  String get craftsmanPhoneRequired;

  /// No description provided for @directorySupplierNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Materials supplier'**
  String get directorySupplierNameHint;

  /// No description provided for @directoryCraftsmanNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Plumber'**
  String get directoryCraftsmanNameHint;

  /// No description provided for @supplierTotalPaidLabel.
  ///
  /// In en, this message translates to:
  /// **'Total paid to supplier'**
  String get supplierTotalPaidLabel;

  /// No description provided for @supplierSpendRecordedCaption.
  ///
  /// In en, this message translates to:
  /// **'Recorded payment transactions only'**
  String get supplierSpendRecordedCaption;

  /// No description provided for @supplierDetailTransactionsSection.
  ///
  /// In en, this message translates to:
  /// **'Transaction history'**
  String get supplierDetailTransactionsSection;

  /// No description provided for @supplierDetailNoTransactions.
  ///
  /// In en, this message translates to:
  /// **'No transactions recorded'**
  String get supplierDetailNoTransactions;

  /// No description provided for @supplierDetailNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Supplier not found'**
  String get supplierDetailNotFoundTitle;

  /// No description provided for @supplierProfilePhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get supplierProfilePhoneLabel;

  /// No description provided for @supplierProfileNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get supplierProfileNotesLabel;

  /// No description provided for @directoryCraftsmanKindMeta.
  ///
  /// In en, this message translates to:
  /// **'Craftsman'**
  String get directoryCraftsmanKindMeta;

  /// No description provided for @craftsmanTotalLaborPaidLabel.
  ///
  /// In en, this message translates to:
  /// **'Total labor paid'**
  String get craftsmanTotalLaborPaidLabel;

  /// No description provided for @craftsmanLaborStatCaption.
  ///
  /// In en, this message translates to:
  /// **'Across {count} projects · labor payments only'**
  String craftsmanLaborStatCaption(int count);

  /// No description provided for @craftsmanDetailJobsSection.
  ///
  /// In en, this message translates to:
  /// **'Work by client'**
  String get craftsmanDetailJobsSection;

  /// No description provided for @craftsmanDetailEditAgreement.
  ///
  /// In en, this message translates to:
  /// **'Edit agreement'**
  String get craftsmanDetailEditAgreement;

  /// No description provided for @craftsmanDetailNoAgreedAmount.
  ///
  /// In en, this message translates to:
  /// **'No agreed amount'**
  String get craftsmanDetailNoAgreedAmount;

  /// No description provided for @craftsmanDetailNoJobs.
  ///
  /// In en, this message translates to:
  /// **'No linked client projects'**
  String get craftsmanDetailNoJobs;

  /// No description provided for @craftsmanDetailLaborHistorySection.
  ///
  /// In en, this message translates to:
  /// **'Labor payment history'**
  String get craftsmanDetailLaborHistorySection;

  /// No description provided for @craftsmanDetailNoLaborHistory.
  ///
  /// In en, this message translates to:
  /// **'No labor payments recorded'**
  String get craftsmanDetailNoLaborHistory;

  /// No description provided for @craftsmanDetailNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Craftsman not found'**
  String get craftsmanDetailNotFoundTitle;

  /// No description provided for @craftsmanProfileTradeLabel.
  ///
  /// In en, this message translates to:
  /// **'Trade'**
  String get craftsmanProfileTradeLabel;

  /// No description provided for @craftsmanProfileNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get craftsmanProfileNotesLabel;

  /// No description provided for @crewAssignmentsIntro.
  ///
  /// In en, this message translates to:
  /// **'Pick from your directory. Agreed amount is optional for this project.'**
  String get crewAssignmentsIntro;

  /// No description provided for @crewAssignmentsProjectContext.
  ///
  /// In en, this message translates to:
  /// **'Project {name}'**
  String crewAssignmentsProjectContext(String name);

  /// No description provided for @craftsmanSetAgreedAmount.
  ///
  /// In en, this message translates to:
  /// **'Set amount'**
  String get craftsmanSetAgreedAmount;

  /// No description provided for @craftsmanEditAgreedAmount.
  ///
  /// In en, this message translates to:
  /// **'Edit amount'**
  String get craftsmanEditAgreedAmount;

  /// No description provided for @craftsmanAgreedAmountSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Agreed amount'**
  String get craftsmanAgreedAmountSheetTitle;

  /// No description provided for @craftsmanAgreedForClientLabel.
  ///
  /// In en, this message translates to:
  /// **'Agreed for this client (optional)'**
  String get craftsmanAgreedForClientLabel;

  /// No description provided for @craftsmanAgreementAmountPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get craftsmanAgreementAmountPlaceholder;

  /// No description provided for @craftsmanAgreementAmountCaption.
  ///
  /// In en, this message translates to:
  /// **'Leave empty if nothing was agreed. Enter 0 when the agreed amount is zero.'**
  String get craftsmanAgreementAmountCaption;

  /// No description provided for @craftsmanAgreementAmountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a non-negative amount or leave blank'**
  String get craftsmanAgreementAmountInvalid;

  /// No description provided for @craftsmanAgreementHasPayments.
  ///
  /// In en, this message translates to:
  /// **'Has recorded payments'**
  String get craftsmanAgreementHasPayments;

  /// No description provided for @directoryAddCraftsmanToRoster.
  ///
  /// In en, this message translates to:
  /// **'Add craftsman to directory'**
  String get directoryAddCraftsmanToRoster;

  /// No description provided for @crewAssignmentsSaved.
  ///
  /// In en, this message translates to:
  /// **'Craftsman choices saved for this client'**
  String get crewAssignmentsSaved;

  /// No description provided for @itemsCatalogCaption.
  ///
  /// In en, this message translates to:
  /// **'Add your own items or edit existing ones.'**
  String get itemsCatalogCaption;

  /// No description provided for @overflowMenuTooltip.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get overflowMenuTooltip;

  /// No description provided for @addItem.
  ///
  /// In en, this message translates to:
  /// **'Add item'**
  String get addItem;

  /// No description provided for @itemCreateSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'New item'**
  String get itemCreateSheetTitle;

  /// No description provided for @itemEditSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit item'**
  String get itemEditSheetTitle;

  /// No description provided for @itemNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Item name'**
  String get itemNameLabel;

  /// No description provided for @itemNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter item name'**
  String get itemNameRequired;

  /// No description provided for @itemNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Insulation'**
  String get itemNameHint;

  /// No description provided for @itemsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No items yet'**
  String get itemsEmptyTitle;

  /// No description provided for @itemsEmptyDescription.
  ///
  /// In en, this message translates to:
  /// **'Add an item to categorize project spend.'**
  String get itemsEmptyDescription;

  /// No description provided for @deleteItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete item?'**
  String get deleteItemTitle;

  /// No description provided for @deleteItemDescription.
  ///
  /// In en, this message translates to:
  /// **'{name} will be removed. Linked expenses keep their history.'**
  String deleteItemDescription(String name);

  /// No description provided for @itemInUseError.
  ///
  /// In en, this message translates to:
  /// **'This item is linked to transactions and cannot be deleted or changed.'**
  String get itemInUseError;

  /// No description provided for @itemDuplicateNameError.
  ///
  /// In en, this message translates to:
  /// **'An item with this name already exists.'**
  String get itemDuplicateNameError;

  /// No description provided for @providersSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name or phone'**
  String get providersSearchHint;

  /// No description provided for @providersFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get providersFilterAll;

  /// No description provided for @providersOnlineCaption.
  ///
  /// In en, this message translates to:
  /// **'Suppliers and craftsmen in your directory — payments and agreements stay on transactions.'**
  String get providersOnlineCaption;

  /// No description provided for @providersEmptyAllTitle.
  ///
  /// In en, this message translates to:
  /// **'No suppliers or craftsmen yet'**
  String get providersEmptyAllTitle;

  /// No description provided for @providersEmptySuppliersTitle.
  ///
  /// In en, this message translates to:
  /// **'No suppliers yet'**
  String get providersEmptySuppliersTitle;

  /// No description provided for @providersEmptyCraftsmenTitle.
  ///
  /// In en, this message translates to:
  /// **'No craftsmen yet'**
  String get providersEmptyCraftsmenTitle;

  /// No description provided for @providersEmptyDescription.
  ///
  /// In en, this message translates to:
  /// **'Add a supplier or craftsman to link them on spend vouchers and client projects.'**
  String get providersEmptyDescription;

  /// No description provided for @directoryAddProvider.
  ///
  /// In en, this message translates to:
  /// **'Add to directory'**
  String get directoryAddProvider;

  /// No description provided for @providerCreateSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'New directory entry'**
  String get providerCreateSheetTitle;

  /// No description provided for @providerTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get providerTypeLabel;

  /// No description provided for @providerNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get providerNameLabel;

  /// No description provided for @providerNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Materials supplier'**
  String get providerNameHint;

  /// No description provided for @providerNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a name'**
  String get providerNameRequired;

  /// No description provided for @providerDuplicateNameError.
  ///
  /// In en, this message translates to:
  /// **'This name is already in your directory.'**
  String get providerDuplicateNameError;

  /// No description provided for @providerDuplicatePhoneError.
  ///
  /// In en, this message translates to:
  /// **'This phone number is already used for another directory entry.'**
  String get providerDuplicatePhoneError;

  /// No description provided for @providerDetailNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Directory entry not found'**
  String get providerDetailNotFoundTitle;

  /// No description provided for @providerDetailLinkedClientsTitle.
  ///
  /// In en, this message translates to:
  /// **'Linked clients'**
  String get providerDetailLinkedClientsTitle;

  /// No description provided for @providerDetailNoLinkedClients.
  ///
  /// In en, this message translates to:
  /// **'No linked clients yet'**
  String get providerDetailNoLinkedClients;

  /// No description provided for @linkClients.
  ///
  /// In en, this message translates to:
  /// **'Link clients'**
  String get linkClients;

  /// No description provided for @linkClientsIntro.
  ///
  /// In en, this message translates to:
  /// **'Choose which clients this directory entry is linked to. Agreement amounts stay optional and can be set from each client card later.'**
  String get linkClientsIntro;

  /// No description provided for @linkClientsProviderContext.
  ///
  /// In en, this message translates to:
  /// **'Linking to: {name}'**
  String linkClientsProviderContext(String name);

  /// No description provided for @providerAssignmentsSaved.
  ///
  /// In en, this message translates to:
  /// **'Client links updated'**
  String get providerAssignmentsSaved;

  /// No description provided for @agreementUnlinkClientHasPaymentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlink client with payments?'**
  String get agreementUnlinkClientHasPaymentsTitle;

  /// No description provided for @agreementUnlinkClientHasPaymentsDescription.
  ///
  /// In en, this message translates to:
  /// **'{name} has recorded payments on this agreement. Unlink anyway?'**
  String agreementUnlinkClientHasPaymentsDescription(String name);

  /// No description provided for @agreementUnlinkTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlink craftsman?'**
  String get agreementUnlinkTitle;

  /// No description provided for @agreementUnlinkDescription.
  ///
  /// In en, this message translates to:
  /// **'This removes {name} from the client. You can link them again later.'**
  String agreementUnlinkDescription(String name);

  /// No description provided for @agreementUnlinkSupplierTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlink supplier?'**
  String get agreementUnlinkSupplierTitle;

  /// No description provided for @agreementUnlinkSupplierDescription.
  ///
  /// In en, this message translates to:
  /// **'This removes {name} from the client. You can link this supplier again later.'**
  String agreementUnlinkSupplierDescription(String name);

  /// No description provided for @unlink.
  ///
  /// In en, this message translates to:
  /// **'Unlink'**
  String get unlink;

  /// No description provided for @deleteProviderTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete from directory?'**
  String get deleteProviderTitle;

  /// No description provided for @deleteProviderDescription.
  ///
  /// In en, this message translates to:
  /// **'{name} will be removed from your directory list.'**
  String deleteProviderDescription(String name);

  /// No description provided for @itemPickIconLabel.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get itemPickIconLabel;

  /// No description provided for @itemPickColorLabel.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get itemPickColorLabel;

  /// No description provided for @statementClientHeading.
  ///
  /// In en, this message translates to:
  /// **'Fund / client statement'**
  String get statementClientHeading;

  /// No description provided for @statementPeriodToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get statementPeriodToday;

  /// No description provided for @statementPeriodMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get statementPeriodMonth;

  /// No description provided for @statementPeriodAll.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get statementPeriodAll;

  /// No description provided for @statementTotalReceived.
  ///
  /// In en, this message translates to:
  /// **'Total received'**
  String get statementTotalReceived;

  /// No description provided for @statementPeriodReceived.
  ///
  /// In en, this message translates to:
  /// **'Received in period'**
  String get statementPeriodReceived;

  /// No description provided for @statementTotalSpent.
  ///
  /// In en, this message translates to:
  /// **'Total spent'**
  String get statementTotalSpent;

  /// No description provided for @statementPeriodSpent.
  ///
  /// In en, this message translates to:
  /// **'Spent in period'**
  String get statementPeriodSpent;

  /// No description provided for @statementClosingLabel.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get statementClosingLabel;

  /// No description provided for @statementClosingEndOfPeriod.
  ///
  /// In en, this message translates to:
  /// **'Remaining at period end'**
  String get statementClosingEndOfPeriod;

  /// No description provided for @statementMaterialsLaborSummary.
  ///
  /// In en, this message translates to:
  /// **'Materials total: {materials} | Labor total: {labor}'**
  String statementMaterialsLaborSummary(String materials, String labor);

  /// No description provided for @statementOpeningPeriodNet.
  ///
  /// In en, this message translates to:
  /// **'Opening balance: {opening} · Net movement: {net}'**
  String statementOpeningPeriodNet(String opening, String net);

  /// No description provided for @statementReceiptsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Receipts from client'**
  String get statementReceiptsSectionTitle;

  /// No description provided for @statementReceiptsSectionCaption.
  ///
  /// In en, this message translates to:
  /// **'Payments appear here only and are not repeated under expense items.'**
  String get statementReceiptsSectionCaption;

  /// No description provided for @statementEmptyReceipts.
  ///
  /// In en, this message translates to:
  /// **'No receipts in the selected period.'**
  String get statementEmptyReceipts;

  /// No description provided for @statementEmptyItemsTitle.
  ///
  /// In en, this message translates to:
  /// **'No spending in this period'**
  String get statementEmptyItemsTitle;

  /// No description provided for @statementEmptyItemsDescription.
  ///
  /// In en, this message translates to:
  /// **'Spending you record for this client will appear here, grouped by item. Change the period or record new spending.'**
  String get statementEmptyItemsDescription;

  /// No description provided for @statementItemSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Item: {name}'**
  String statementItemSectionTitle(String name);

  /// No description provided for @statementItemSectionTotal.
  ///
  /// In en, this message translates to:
  /// **'Total: {total}'**
  String statementItemSectionTotal(String total);

  /// No description provided for @statementItemMaterialsLabor.
  ///
  /// In en, this message translates to:
  /// **'Materials: {materials} | Labor: {labor}'**
  String statementItemMaterialsLabor(String materials, String labor);

  /// No description provided for @statementReconcileSpend.
  ///
  /// In en, this message translates to:
  /// **'Expense check: {materials} materials + {labor} labor = {spent}'**
  String statementReconcileSpend(String materials, String labor, String spent);

  /// No description provided for @statementReconcileBalance.
  ///
  /// In en, this message translates to:
  /// **'{openingPrefix}{received} received − {spent} spent = {closing} remaining'**
  String statementReconcileBalance(
    String openingPrefix,
    String received,
    String spent,
    String closing,
  );

  /// No description provided for @statementIssuedOn.
  ///
  /// In en, this message translates to:
  /// **'Issued: {date}'**
  String statementIssuedOn(String date);

  /// No description provided for @statementPeriodDisplay.
  ///
  /// In en, this message translates to:
  /// **'Period: {label}'**
  String statementPeriodDisplay(String label);

  /// No description provided for @statementCurrencyNote.
  ///
  /// In en, this message translates to:
  /// **'Currency: Egyptian pound (EGP)'**
  String get statementCurrencyNote;

  /// No description provided for @statementTableSerial.
  ///
  /// In en, this message translates to:
  /// **'#'**
  String get statementTableSerial;

  /// No description provided for @statementTableAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get statementTableAmount;

  /// No description provided for @statementTableDetail.
  ///
  /// In en, this message translates to:
  /// **'Detail'**
  String get statementTableDetail;

  /// No description provided for @statementPdfExporting.
  ///
  /// In en, this message translates to:
  /// **'Preparing PDF…'**
  String get statementPdfExporting;

  /// No description provided for @statementSupplierHeading.
  ///
  /// In en, this message translates to:
  /// **'Supplier statement'**
  String get statementSupplierHeading;

  /// No description provided for @statementPageFooter.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {pages}'**
  String statementPageFooter(String page, String pages);

  /// No description provided for @statementPeriodCustomize.
  ///
  /// In en, this message translates to:
  /// **'Custom range'**
  String get statementPeriodCustomize;

  /// No description provided for @statementPeriodSinceLastExport.
  ///
  /// In en, this message translates to:
  /// **'Since last export'**
  String get statementPeriodSinceLastExport;

  /// No description provided for @statementSinceLastExportUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No prior export yet — choose another range.'**
  String get statementSinceLastExportUnavailable;

  /// No description provided for @statementPeriodDatesHint.
  ///
  /// In en, this message translates to:
  /// **'Dates use inclusive local calendar days.'**
  String get statementPeriodDatesHint;

  /// No description provided for @statementReconcileSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Balance review'**
  String get statementReconcileSectionTitle;

  /// No description provided for @statementLastExportAt.
  ///
  /// In en, this message translates to:
  /// **'Last successful PDF: {date}'**
  String statementLastExportAt(String date);

  /// No description provided for @statementExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not prepare PDF'**
  String get statementExportFailed;

  /// No description provided for @statementExportShareFailed.
  ///
  /// In en, this message translates to:
  /// **'PDF ready but sharing failed. Try again.'**
  String get statementExportShareFailed;

  /// No description provided for @statementPeriodFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get statementPeriodFrom;

  /// No description provided for @statementPeriodTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get statementPeriodTo;

  /// No description provided for @statementSupplierPaymentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Payments in period'**
  String get statementSupplierPaymentsTitle;

  /// No description provided for @statementSupplierPaymentsCaption.
  ///
  /// In en, this message translates to:
  /// **'Material spend rows linked to this supplier only.'**
  String get statementSupplierPaymentsCaption;

  /// No description provided for @statementEmptyPayments.
  ///
  /// In en, this message translates to:
  /// **'No payments in the selected period.'**
  String get statementEmptyPayments;

  /// No description provided for @authLoginTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get authLoginTitle;

  /// No description provided for @authLoginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track client funds, vouchers, and finishing projects from your account.'**
  String get authLoginSubtitle;

  /// No description provided for @authRegisterTitle.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get authRegisterTitle;

  /// No description provided for @authRegisterSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create an account to keep your workspace and sign in on another phone.'**
  String get authRegisterSubtitle;

  /// No description provided for @authPhone.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get authPhone;

  /// No description provided for @authPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid Egyptian mobile (11 digits starting with 01).'**
  String get authPhoneInvalid;

  /// No description provided for @authPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPassword;

  /// No description provided for @authPasswordConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get authPasswordConfirm;

  /// No description provided for @authCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get authCurrentPassword;

  /// No description provided for @authNewPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get authNewPassword;

  /// No description provided for @authForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get authForgotPassword;

  /// No description provided for @authForgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Password recovery'**
  String get authForgotPasswordTitle;

  /// No description provided for @authForgotPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the mobile number on your account. We will send a confirmation code.'**
  String get authForgotPasswordSubtitle;

  /// No description provided for @authVerificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Verification code'**
  String get authVerificationTitle;

  /// No description provided for @authVerificationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the verification code you received.'**
  String get authVerificationSubtitle;

  /// No description provided for @authVerificationDeliverySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the code sent to {phone}.'**
  String authVerificationDeliverySubtitle(String phone);

  /// No description provided for @authRecoveryVerifySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the recovery code you received.'**
  String get authRecoveryVerifySubtitle;

  /// No description provided for @authRecoveryDeliverySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the password recovery code sent to {phone}.'**
  String authRecoveryDeliverySubtitle(String phone);

  /// No description provided for @authCompleteProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get authCompleteProfileTitle;

  /// No description provided for @authCompleteProfileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the name you use at work, then tap Continue.'**
  String get authCompleteProfileSubtitle;

  /// No description provided for @authDisplayName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get authDisplayName;

  /// No description provided for @authDisplayNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Ahmed Hassan'**
  String get authDisplayNameHint;

  /// No description provided for @authVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get authVerificationCode;

  /// No description provided for @authResendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get authResendCode;

  /// No description provided for @authResendWait.
  ///
  /// In en, this message translates to:
  /// **'Wait {seconds}s, then send again.'**
  String authResendWait(int seconds);

  /// No description provided for @authCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get authCreateAccount;

  /// No description provided for @authLoginAction.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get authLoginAction;

  /// No description provided for @authVerifyAction.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get authVerifyAction;

  /// No description provided for @authContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get authContinue;

  /// No description provided for @authRegisterLink.
  ///
  /// In en, this message translates to:
  /// **'New here? Create an account'**
  String get authRegisterLink;

  /// No description provided for @authLoginLink.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign in'**
  String get authLoginLink;

  /// No description provided for @authResetPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get authResetPasswordTitle;

  /// No description provided for @authResetPasswordAction.
  ///
  /// In en, this message translates to:
  /// **'Update password'**
  String get authResetPasswordAction;

  /// No description provided for @authChangePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get authChangePassword;

  /// No description provided for @authSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get authSignOut;

  /// No description provided for @authSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in to cloud account'**
  String get authSignIn;

  /// No description provided for @authAccountSection.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get authAccountSection;

  /// No description provided for @authRemoteWorkspaceTitle.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get authRemoteWorkspaceTitle;

  /// No description provided for @authRemoteWorkspaceBody.
  ///
  /// In en, this message translates to:
  /// **'You are signed in. Cloud project data is not available yet.'**
  String get authRemoteWorkspaceBody;

  /// No description provided for @authRemoteWorkspaceMovedBody.
  ///
  /// In en, this message translates to:
  /// **'Account management is in Profile and Settings.'**
  String get authRemoteWorkspaceMovedBody;

  /// No description provided for @shellTabNotOnlineTitle.
  ///
  /// In en, this message translates to:
  /// **'Not available online yet'**
  String get shellTabNotOnlineTitle;

  /// No description provided for @shellTabNotOnlineDescription.
  ///
  /// In en, this message translates to:
  /// **'This tab is not ready for online use yet. Use Clients for what is available today.'**
  String get shellTabNotOnlineDescription;

  /// No description provided for @authSignedInAs.
  ///
  /// In en, this message translates to:
  /// **'Signed in as'**
  String get authSignedInAs;

  /// No description provided for @authBootstrapRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get authBootstrapRetry;

  /// No description provided for @authNetworkError.
  ///
  /// In en, this message translates to:
  /// **'Could not connect. Check the network, then try again.'**
  String get authNetworkError;

  /// No description provided for @authInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Mobile number or password is wrong. Check them, then try again.'**
  String get authInvalidCredentials;

  /// No description provided for @authChallengeInvalid.
  ///
  /// In en, this message translates to:
  /// **'That code is wrong or expired. Request a new one, then enter it.'**
  String get authChallengeInvalid;

  /// No description provided for @authThrottled.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Wait a moment, then try again.'**
  String get authThrottled;

  /// No description provided for @authSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your session ended. Sign in again to continue.'**
  String get authSessionExpired;

  /// No description provided for @apiErrorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the server. Check your internet and try again.'**
  String get apiErrorNetwork;

  /// No description provided for @apiErrorSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your session ended. Sign in again to continue.'**
  String get apiErrorSessionExpired;

  /// No description provided for @apiErrorThrottled.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Wait a moment, then try again.'**
  String get apiErrorThrottled;

  /// No description provided for @apiErrorServer.
  ///
  /// In en, this message translates to:
  /// **'The server had a problem. Try again in a moment.'**
  String get apiErrorServer;

  /// No description provided for @apiErrorPayloadTooLarge.
  ///
  /// In en, this message translates to:
  /// **'This file is too large. Choose a smaller one and try again.'**
  String get apiErrorPayloadTooLarge;

  /// No description provided for @apiGenericFailure.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get apiGenericFailure;

  /// No description provided for @egyptMobileInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid Egyptian mobile (11 digits starting with 01).'**
  String get egyptMobileInvalid;

  /// No description provided for @toastClientCreated.
  ///
  /// In en, this message translates to:
  /// **'Client added.'**
  String get toastClientCreated;

  /// No description provided for @toastClientUpdated.
  ///
  /// In en, this message translates to:
  /// **'Client updated.'**
  String get toastClientUpdated;

  /// No description provided for @toastClientArchived.
  ///
  /// In en, this message translates to:
  /// **'Client archived.'**
  String get toastClientArchived;

  /// No description provided for @toastClientDeleted.
  ///
  /// In en, this message translates to:
  /// **'Client deleted.'**
  String get toastClientDeleted;

  /// No description provided for @toastSupplierCreated.
  ///
  /// In en, this message translates to:
  /// **'Supplier added.'**
  String get toastSupplierCreated;

  /// No description provided for @toastCraftsmanCreated.
  ///
  /// In en, this message translates to:
  /// **'Craftsman added.'**
  String get toastCraftsmanCreated;

  /// No description provided for @toastProviderUpdated.
  ///
  /// In en, this message translates to:
  /// **'Details updated.'**
  String get toastProviderUpdated;

  /// No description provided for @toastItemCreated.
  ///
  /// In en, this message translates to:
  /// **'Item added.'**
  String get toastItemCreated;

  /// No description provided for @toastItemUpdated.
  ///
  /// In en, this message translates to:
  /// **'Item updated.'**
  String get toastItemUpdated;

  /// No description provided for @toastItemDeleted.
  ///
  /// In en, this message translates to:
  /// **'Item removed.'**
  String get toastItemDeleted;

  /// No description provided for @toastVoucherCreated.
  ///
  /// In en, this message translates to:
  /// **'Voucher saved.'**
  String get toastVoucherCreated;

  /// No description provided for @toastVoucherUpdated.
  ///
  /// In en, this message translates to:
  /// **'Voucher updated.'**
  String get toastVoucherUpdated;

  /// No description provided for @toastVoucherDeleted.
  ///
  /// In en, this message translates to:
  /// **'Voucher deleted.'**
  String get toastVoucherDeleted;

  /// No description provided for @authFieldRequired.
  ///
  /// In en, this message translates to:
  /// **'Fill in this field to continue.'**
  String get authFieldRequired;

  /// No description provided for @authPasswordMinLength.
  ///
  /// In en, this message translates to:
  /// **'Password is too short. Use at least 8 characters.'**
  String get authPasswordMinLength;

  /// No description provided for @authPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Those passwords differ. Type the same password in both fields.'**
  String get authPasswordMismatch;

  /// No description provided for @authCodeLengthHint.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code.'**
  String get authCodeLengthHint;

  /// No description provided for @authAccountExistsTitle.
  ///
  /// In en, this message translates to:
  /// **'Phone already linked'**
  String get authAccountExistsTitle;

  /// No description provided for @authAccountExistsMessage.
  ///
  /// In en, this message translates to:
  /// **'This phone is already linked to an account. Sign in with that number or use a different phone.'**
  String get authAccountExistsMessage;

  /// No description provided for @authAccountExistsLoginAction.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get authAccountExistsLoginAction;

  /// No description provided for @authAccountExistsAnotherPhoneAction.
  ///
  /// In en, this message translates to:
  /// **'Enter another phone'**
  String get authAccountExistsAnotherPhoneAction;

  /// No description provided for @authFlowExpired.
  ///
  /// In en, this message translates to:
  /// **'This step expired. Start again.'**
  String get authFlowExpired;

  /// No description provided for @authPasswordResetSuccess.
  ///
  /// In en, this message translates to:
  /// **'Password updated. Sign in with the new one.'**
  String get authPasswordResetSuccess;

  /// No description provided for @authPasswordChangedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Password changed. Use the new one next time.'**
  String get authPasswordChangedSuccess;

  /// No description provided for @authDisplayNameTooLong.
  ///
  /// In en, this message translates to:
  /// **'Name is too long. Use at most 120 characters.'**
  String get authDisplayNameTooLong;

  /// No description provided for @profilePersonalSection.
  ///
  /// In en, this message translates to:
  /// **'Personal details'**
  String get profilePersonalSection;

  /// No description provided for @profileSecuritySection.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get profileSecuritySection;

  /// No description provided for @profileDangerSection.
  ///
  /// In en, this message translates to:
  /// **'Account closure'**
  String get profileDangerSection;

  /// No description provided for @profileEditNameTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit name'**
  String get profileEditNameTitle;

  /// No description provided for @profileStatementBrandingSection.
  ///
  /// In en, this message translates to:
  /// **'Your details on statements'**
  String get profileStatementBrandingSection;

  /// No description provided for @profileStatementBrandingSectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Shown to your client at the top of the statement'**
  String get profileStatementBrandingSectionSubtitle;

  /// No description provided for @profileLogo.
  ///
  /// In en, this message translates to:
  /// **'Logo'**
  String get profileLogo;

  /// No description provided for @profileLogoSet.
  ///
  /// In en, this message translates to:
  /// **'Logo added'**
  String get profileLogoSet;

  /// No description provided for @profileLogoNotSet.
  ///
  /// In en, this message translates to:
  /// **'No logo added yet'**
  String get profileLogoNotSet;

  /// No description provided for @profileBrandingActionAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get profileBrandingActionAdd;

  /// No description provided for @profileBrandingActionChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get profileBrandingActionChange;

  /// No description provided for @profileLogoPickTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose logo'**
  String get profileLogoPickTitle;

  /// No description provided for @profileLogoFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Photo library'**
  String get profileLogoFromGallery;

  /// No description provided for @profileLogoFromCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get profileLogoFromCamera;

  /// No description provided for @profileLogoChange.
  ///
  /// In en, this message translates to:
  /// **'Change logo'**
  String get profileLogoChange;

  /// No description provided for @profileLogoRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove logo'**
  String get profileLogoRemove;

  /// No description provided for @profileLogoRemoveConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove logo?'**
  String get profileLogoRemoveConfirmTitle;

  /// No description provided for @profileLogoRemoveConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Statements will show your initials again.'**
  String get profileLogoRemoveConfirmBody;

  /// No description provided for @profileLogoTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Image must be 5 MB or smaller.'**
  String get profileLogoTooLarge;

  /// No description provided for @profileLogoUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Could not read this image. Use JPG, PNG, or WebP.'**
  String get profileLogoUnreadable;

  /// No description provided for @profileLogoUpdated.
  ///
  /// In en, this message translates to:
  /// **'Logo updated.'**
  String get profileLogoUpdated;

  /// No description provided for @profileLogoRemoved.
  ///
  /// In en, this message translates to:
  /// **'Logo removed.'**
  String get profileLogoRemoved;

  /// No description provided for @profileContactPhone.
  ///
  /// In en, this message translates to:
  /// **'Contact phone'**
  String get profileContactPhone;

  /// No description provided for @profileContactPhoneNotOnStatement.
  ///
  /// In en, this message translates to:
  /// **'No number will appear on statements'**
  String get profileContactPhoneNotOnStatement;

  /// No description provided for @profileContactPhoneStatementHint.
  ///
  /// In en, this message translates to:
  /// **'Shown at the top of the statement for your client. Leave empty to hide a number.'**
  String get profileContactPhoneStatementHint;

  /// No description provided for @profileContactPhoneUsesLogin.
  ///
  /// In en, this message translates to:
  /// **'sign-in number'**
  String get profileContactPhoneUsesLogin;

  /// No description provided for @profileEditContactPhoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit contact phone'**
  String get profileEditContactPhoneTitle;

  /// No description provided for @profileContactPhoneUpdated.
  ///
  /// In en, this message translates to:
  /// **'Contact phone updated.'**
  String get profileContactPhoneUpdated;

  /// No description provided for @profileChangePasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Update your sign-in password.'**
  String get profileChangePasswordHint;

  /// No description provided for @profileDeleteAccountHint.
  ///
  /// In en, this message translates to:
  /// **'Permanently close your account and sign out on all devices.'**
  String get profileDeleteAccountHint;

  /// No description provided for @authDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get authDeleteAccount;

  /// No description provided for @authDeleteAccountConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get authDeleteAccountConfirmTitle;

  /// No description provided for @authDeleteAccountConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Enter your current password to confirm. This cannot be undone.'**
  String get authDeleteAccountConfirmBody;

  /// No description provided for @authDeleteAccountSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your account was closed.'**
  String get authDeleteAccountSuccess;

  /// No description provided for @authAccountDeletedMessage.
  ///
  /// In en, this message translates to:
  /// **'This account is already closed.'**
  String get authAccountDeletedMessage;

  /// No description provided for @authLogoutConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get authLogoutConfirmTitle;

  /// No description provided for @authLogoutConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'You will need to sign in again to continue using your cloud data.'**
  String get authLogoutConfirmBody;

  /// No description provided for @paywallBenefitsHeading.
  ///
  /// In en, this message translates to:
  /// **'PREMIUM BENEFITS'**
  String get paywallBenefitsHeading;

  /// No description provided for @paywallBilledYearly.
  ///
  /// In en, this message translates to:
  /// **'Billed yearly at {amount}'**
  String paywallBilledYearly(String amount);

  /// No description provided for @paywallBilledMonthly.
  ///
  /// In en, this message translates to:
  /// **'Billed monthly'**
  String get paywallBilledMonthly;

  /// No description provided for @paywallPerMonthSuffix.
  ///
  /// In en, this message translates to:
  /// **' / month'**
  String get paywallPerMonthSuffix;

  /// No description provided for @paywallPlanYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get paywallPlanYearly;

  /// No description provided for @paywallPlanMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get paywallPlanMonthly;

  /// No description provided for @paywallSubscribeCta.
  ///
  /// In en, this message translates to:
  /// **'Subscribe to Premium'**
  String get paywallSubscribeCta;

  /// No description provided for @paywallContinueFree.
  ///
  /// In en, this message translates to:
  /// **'Continue for free'**
  String get paywallContinueFree;

  /// No description provided for @paywallSavingsPercent.
  ///
  /// In en, this message translates to:
  /// **'Save {percent}%'**
  String paywallSavingsPercent(int percent);

  /// No description provided for @paywallLoadFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not load plans'**
  String get paywallLoadFailedTitle;

  /// No description provided for @paywallLoadFailedBody.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get paywallLoadFailedBody;

  /// No description provided for @paywallRestorePurchase.
  ///
  /// In en, this message translates to:
  /// **'Restore purchase'**
  String get paywallRestorePurchase;

  /// No description provided for @paywallPerMonthUnit.
  ///
  /// In en, this message translates to:
  /// **'EGP/mo'**
  String get paywallPerMonthUnit;

  /// No description provided for @paywallPerYearUnit.
  ///
  /// In en, this message translates to:
  /// **'EGP/yr'**
  String get paywallPerYearUnit;

  /// No description provided for @paywallComparePlans.
  ///
  /// In en, this message translates to:
  /// **'Compare plans'**
  String get paywallComparePlans;

  /// No description provided for @subscriptionLimitDismiss.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get subscriptionLimitDismiss;

  /// No description provided for @subscriptionLimitProjectsTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'ve reached the project limit'**
  String get subscriptionLimitProjectsTitle;

  /// No description provided for @subscriptionLimitProjectsMessage.
  ///
  /// In en, this message translates to:
  /// **'Maximum allowed: {limit}'**
  String subscriptionLimitProjectsMessage(String limit);

  /// No description provided for @subscriptionLimitClientsTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'ve reached the client limit'**
  String get subscriptionLimitClientsTitle;

  /// No description provided for @subscriptionLimitClientsMessage.
  ///
  /// In en, this message translates to:
  /// **'Maximum allowed: {limit}'**
  String subscriptionLimitClientsMessage(String limit);

  /// No description provided for @subscriptionLimitFinancialTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'ve reached the limit for financial transactions'**
  String get subscriptionLimitFinancialTitle;

  /// No description provided for @subscriptionLimitArchiveClientTitle.
  ///
  /// In en, this message translates to:
  /// **'Client archiving isn\'t available'**
  String get subscriptionLimitArchiveClientTitle;

  /// No description provided for @paywallCurrentPlanChip.
  ///
  /// In en, this message translates to:
  /// **'Current plan'**
  String get paywallCurrentPlanChip;

  /// No description provided for @paywallYearlyOnlyHint.
  ///
  /// In en, this message translates to:
  /// **'Available on yearly billing only'**
  String get paywallYearlyOnlyHint;

  /// No description provided for @paywallBilledYearlyAt.
  ///
  /// In en, this message translates to:
  /// **'Billed {amount} yearly'**
  String paywallBilledYearlyAt(String amount);

  /// No description provided for @paywallBilledYearlyIntro.
  ///
  /// In en, this message translates to:
  /// **'Billed'**
  String get paywallBilledYearlyIntro;

  /// No description provided for @paywallBilledYearlySuffix.
  ///
  /// In en, this message translates to:
  /// **'yearly'**
  String get paywallBilledYearlySuffix;

  /// No description provided for @subscriptionPaymentNotConnectedYet.
  ///
  /// In en, this message translates to:
  /// **'In-app payment is not connected yet.'**
  String get subscriptionPaymentNotConnectedYet;

  /// No description provided for @profileSubscriptionSection.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get profileSubscriptionSection;

  /// No description provided for @profileSubscriptionFreeBlurb.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Premium for unlimited active projects and more.'**
  String get profileSubscriptionFreeBlurb;

  /// No description provided for @profileSubscriptionSubscribeCta.
  ///
  /// In en, this message translates to:
  /// **'Subscribe to Premium'**
  String get profileSubscriptionSubscribeCta;

  /// No description provided for @profileSubscriptionRenewsOn.
  ///
  /// In en, this message translates to:
  /// **'Renews on {date}'**
  String profileSubscriptionRenewsOn(String date);

  /// No description provided for @profileSubscriptionDaysRemaining.
  ///
  /// In en, this message translates to:
  /// **'{count} days remaining'**
  String profileSubscriptionDaysRemaining(int count);

  /// No description provided for @gateMaintenanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get gateMaintenanceTitle;

  /// No description provided for @gateMaintenanceFallbackMessage.
  ///
  /// In en, this message translates to:
  /// **'The app is temporarily unavailable. Please try again shortly.'**
  String get gateMaintenanceFallbackMessage;

  /// No description provided for @gateForceUpdateTitle.
  ///
  /// In en, this message translates to:
  /// **'Update required'**
  String get gateForceUpdateTitle;

  /// No description provided for @gateForceUpdateFallbackMessage.
  ///
  /// In en, this message translates to:
  /// **'Please update to the latest version to keep using Bnood.'**
  String get gateForceUpdateFallbackMessage;

  /// No description provided for @gateOptionalUpdateTitle.
  ///
  /// In en, this message translates to:
  /// **'Update available'**
  String get gateOptionalUpdateTitle;

  /// No description provided for @gateOptionalUpdateFallbackMessage.
  ///
  /// In en, this message translates to:
  /// **'A newer version of Bnood is available with improvements and fixes.'**
  String get gateOptionalUpdateFallbackMessage;

  /// No description provided for @gateUpdateAction.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get gateUpdateAction;

  /// No description provided for @gateLaterAction.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get gateLaterAction;

  /// No description provided for @settingsContentSection.
  ///
  /// In en, this message translates to:
  /// **'About & legal'**
  String get settingsContentSection;

  /// No description provided for @settingsContentAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsContentAbout;

  /// No description provided for @settingsContentTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get settingsContentTerms;

  /// No description provided for @settingsContentPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get settingsContentPrivacy;

  /// No description provided for @settingsContentCancellation.
  ///
  /// In en, this message translates to:
  /// **'Cancellation policy'**
  String get settingsContentCancellation;

  /// No description provided for @settingsContactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact us'**
  String get settingsContactUs;

  /// No description provided for @contactUsTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact us'**
  String get contactUsTitle;

  /// No description provided for @contactFormSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Send a message'**
  String get contactFormSectionTitle;

  /// No description provided for @contactNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get contactNameLabel;

  /// No description provided for @contactNamePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Ahmed Ali'**
  String get contactNamePlaceholder;

  /// No description provided for @contactPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get contactPhoneLabel;

  /// No description provided for @contactMessageLabel.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get contactMessageLabel;

  /// No description provided for @contactMessagePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'How can we help?'**
  String get contactMessagePlaceholder;

  /// No description provided for @contactSubmitAction.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get contactSubmitAction;

  /// No description provided for @contactSubmitSuccess.
  ///
  /// In en, this message translates to:
  /// **'We received your message and will reply soon.'**
  String get contactSubmitSuccess;

  /// No description provided for @contactSubmitError.
  ///
  /// In en, this message translates to:
  /// **'Could not send your message. Check your connection and try again.'**
  String get contactSubmitError;

  /// No description provided for @contactChannelsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Direct contact & social'**
  String get contactChannelsSectionTitle;

  /// No description provided for @contactChannelEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get contactChannelEmail;

  /// No description provided for @contactChannelWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get contactChannelWhatsapp;

  /// No description provided for @contactChannelFacebook.
  ///
  /// In en, this message translates to:
  /// **'Facebook'**
  String get contactChannelFacebook;

  /// No description provided for @contactChannelInstagram.
  ///
  /// In en, this message translates to:
  /// **'Instagram'**
  String get contactChannelInstagram;

  /// No description provided for @contactChannelLinkedin.
  ///
  /// In en, this message translates to:
  /// **'LinkedIn'**
  String get contactChannelLinkedin;

  /// No description provided for @authContactUsLink.
  ///
  /// In en, this message translates to:
  /// **'Contact us'**
  String get authContactUsLink;

  /// No description provided for @contentPageLoadingTitle.
  ///
  /// In en, this message translates to:
  /// **'Page'**
  String get contentPageLoadingTitle;

  /// No description provided for @contentPageNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Page not found'**
  String get contentPageNotFoundTitle;

  /// No description provided for @contentPageNotFoundDescription.
  ///
  /// In en, this message translates to:
  /// **'This page is not available right now.'**
  String get contentPageNotFoundDescription;

  /// No description provided for @contentPageErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not load page'**
  String get contentPageErrorTitle;

  /// No description provided for @contentPageErrorDescription.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get contentPageErrorDescription;

  /// No description provided for @authRegisterLegalPrefix.
  ///
  /// In en, this message translates to:
  /// **'By creating an account you agree to our'**
  String get authRegisterLegalPrefix;

  /// No description provided for @authRegisterLegalMiddle.
  ///
  /// In en, this message translates to:
  /// **'and'**
  String get authRegisterLegalMiddle;

  /// No description provided for @notificationSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationSettingsTitle;

  /// No description provided for @notificationSettingsDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose when Bnood sends push alerts to this device.'**
  String get notificationSettingsDescription;

  /// No description provided for @notificationSettingsAlertsSection.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get notificationSettingsAlertsSection;

  /// No description provided for @notificationSettingsMasterToggle.
  ///
  /// In en, this message translates to:
  /// **'All notifications'**
  String get notificationSettingsMasterToggle;

  /// No description provided for @notificationSettingsMasterCaption.
  ///
  /// In en, this message translates to:
  /// **'Turn off every Bnood notification on all your devices.'**
  String get notificationSettingsMasterCaption;

  /// No description provided for @notificationSettingsLowBalanceToggle.
  ///
  /// In en, this message translates to:
  /// **'Low client balance'**
  String get notificationSettingsLowBalanceToggle;

  /// No description provided for @notificationSettingsLowBalanceAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Alert when balance is below'**
  String get notificationSettingsLowBalanceAmountLabel;

  /// No description provided for @notificationSettingsLowBalanceAmountHint.
  ///
  /// In en, this message translates to:
  /// **'We\'ll notify you when any active client\'s balance drops below this amount.'**
  String get notificationSettingsLowBalanceAmountHint;

  /// No description provided for @notificationSettingsAmountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount in EGP.'**
  String get notificationSettingsAmountInvalid;

  /// No description provided for @notificationSettingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Notification settings updated.'**
  String get notificationSettingsSaved;

  /// No description provided for @pushNotificationOpenAction.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get pushNotificationOpenAction;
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
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
