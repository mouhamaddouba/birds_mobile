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
/// import 'localizations/app_localizations.dart';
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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('ar'), Locale('en')];

  /// No description provided for @hatchYear.
  ///
  /// In en, this message translates to:
  /// **'Hatch Year'**
  String get hatchYear;

  /// No description provided for @ringNumber.
  ///
  /// In en, this message translates to:
  /// **'Ring Number'**
  String get ringNumber;

  /// No description provided for @sex.
  ///
  /// In en, this message translates to:
  /// **'Sex'**
  String get sex;

  /// No description provided for @color.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get color;

  /// No description provided for @colorModifier.
  ///
  /// In en, this message translates to:
  /// **'Color Modifier'**
  String get colorModifier;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @sire.
  ///
  /// In en, this message translates to:
  /// **'Sire'**
  String get sire;

  /// No description provided for @dam.
  ///
  /// In en, this message translates to:
  /// **'Dam'**
  String get dam;

  /// No description provided for @remarks.
  ///
  /// In en, this message translates to:
  /// **'Remarks'**
  String get remarks;

  /// No description provided for @markings.
  ///
  /// In en, this message translates to:
  /// **'Markings'**
  String get markings;

  /// No description provided for @birdImages.
  ///
  /// In en, this message translates to:
  /// **'Bird Images'**
  String get birdImages;

  /// No description provided for @typeHere.
  ///
  /// In en, this message translates to:
  /// **'Type here'**
  String get typeHere;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @hen.
  ///
  /// In en, this message translates to:
  /// **'Hen'**
  String get hen;

  /// No description provided for @cock.
  ///
  /// In en, this message translates to:
  /// **'Cock'**
  String get cock;

  /// No description provided for @lineageOptional.
  ///
  /// In en, this message translates to:
  /// **'Lineage (optional)'**
  String get lineageOptional;

  /// No description provided for @hexRingNumber.
  ///
  /// In en, this message translates to:
  /// **'Hex ring number'**
  String get hexRingNumber;

  /// No description provided for @hexAge.
  ///
  /// In en, this message translates to:
  /// **'Hex age'**
  String get hexAge;

  /// No description provided for @cockRingNumber.
  ///
  /// In en, this message translates to:
  /// **'Cock ring number'**
  String get cockRingNumber;

  /// No description provided for @cookAge.
  ///
  /// In en, this message translates to:
  /// **'Cook age'**
  String get cookAge;

  /// No description provided for @healthy.
  ///
  /// In en, this message translates to:
  /// **'Healthy'**
  String get healthy;

  /// No description provided for @sick.
  ///
  /// In en, this message translates to:
  /// **'Sick'**
  String get sick;

  /// No description provided for @dead.
  ///
  /// In en, this message translates to:
  /// **'Dead'**
  String get dead;

  /// No description provided for @sold.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get sold;

  /// No description provided for @theTrademark.
  ///
  /// In en, this message translates to:
  /// **'The trademark'**
  String get theTrademark;

  /// No description provided for @chooseAColor.
  ///
  /// In en, this message translates to:
  /// **'Choose a color'**
  String get chooseAColor;

  /// No description provided for @theBirds.
  ///
  /// In en, this message translates to:
  /// **'The birds'**
  String get theBirds;

  /// No description provided for @noMoreData.
  ///
  /// In en, this message translates to:
  /// **'No more data'**
  String get noMoreData;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @noDataFound.
  ///
  /// In en, this message translates to:
  /// **'No data found'**
  String get noDataFound;

  /// No description provided for @articles.
  ///
  /// In en, this message translates to:
  /// **'Articles'**
  String get articles;

  /// No description provided for @articleDetails.
  ///
  /// In en, this message translates to:
  /// **'Article details'**
  String get articleDetails;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @isFoster.
  ///
  /// In en, this message translates to:
  /// **'Is foster'**
  String get isFoster;

  /// No description provided for @noFound.
  ///
  /// In en, this message translates to:
  /// **'Not found'**
  String get noFound;

  /// No description provided for @foster.
  ///
  /// In en, this message translates to:
  /// **'Foster'**
  String get foster;

  /// No description provided for @addBird.
  ///
  /// In en, this message translates to:
  /// **'Add bird'**
  String get addBird;

  /// No description provided for @birdInfo.
  ///
  /// In en, this message translates to:
  /// **'Bird info'**
  String get birdInfo;

  /// No description provided for @images.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get images;

  /// No description provided for @image.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get image;

  /// No description provided for @addBirdImages.
  ///
  /// In en, this message translates to:
  /// **'Add bird images'**
  String get addBirdImages;

  /// No description provided for @maximumImagesAllowed.
  ///
  /// In en, this message translates to:
  /// **'Maximum 5 images allowed'**
  String get maximumImagesAllowed;

  /// No description provided for @chooseMarking.
  ///
  /// In en, this message translates to:
  /// **'Choose marking'**
  String get chooseMarking;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @areYouSureYouWantToDelete.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete?'**
  String get areYouSureYouWantToDelete;

  /// No description provided for @vaccines.
  ///
  /// In en, this message translates to:
  /// **'Vaccines'**
  String get vaccines;

  /// No description provided for @vaccineInfo.
  ///
  /// In en, this message translates to:
  /// **'Vaccine info'**
  String get vaccineInfo;

  /// No description provided for @healthManagement.
  ///
  /// In en, this message translates to:
  /// **'Health Management'**
  String get healthManagement;

  /// No description provided for @activeDiseases.
  ///
  /// In en, this message translates to:
  /// **'Active Diseases'**
  String get activeDiseases;

  /// No description provided for @totalPrevention.
  ///
  /// In en, this message translates to:
  /// **'Total prevention'**
  String get totalPrevention;

  /// No description provided for @totalVaccinations.
  ///
  /// In en, this message translates to:
  /// **'Total Vaccinations'**
  String get totalVaccinations;

  /// No description provided for @totalBirds.
  ///
  /// In en, this message translates to:
  /// **'Total Birds'**
  String get totalBirds;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActions;

  /// No description provided for @addDiseaseRecord.
  ///
  /// In en, this message translates to:
  /// **'Add Disease Record'**
  String get addDiseaseRecord;

  /// No description provided for @addPreventionRecord.
  ///
  /// In en, this message translates to:
  /// **'Add prevention Record'**
  String get addPreventionRecord;

  /// No description provided for @addVaccinationRecord.
  ///
  /// In en, this message translates to:
  /// **'Add Vaccination Record'**
  String get addVaccinationRecord;

  /// No description provided for @dueDate.
  ///
  /// In en, this message translates to:
  /// **'Due Date'**
  String get dueDate;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @administeredAt.
  ///
  /// In en, this message translates to:
  /// **'Administered at'**
  String get administeredAt;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get startDate;

  /// No description provided for @nextDueDate.
  ///
  /// In en, this message translates to:
  /// **'Next Due Date'**
  String get nextDueDate;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @typeOfVaccine.
  ///
  /// In en, this message translates to:
  /// **'Type of vaccine'**
  String get typeOfVaccine;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @upcomingVaccines.
  ///
  /// In en, this message translates to:
  /// **'Upcoming vaccines'**
  String get upcomingVaccines;

  /// No description provided for @upcomingPreventiveCare.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Preventive Care'**
  String get upcomingPreventiveCare;

  /// No description provided for @preventionInfo.
  ///
  /// In en, this message translates to:
  /// **'Prevention info'**
  String get preventionInfo;

  /// No description provided for @preventions.
  ///
  /// In en, this message translates to:
  /// **'Preventions'**
  String get preventions;

  /// No description provided for @diseaseInfo.
  ///
  /// In en, this message translates to:
  /// **'Disease info'**
  String get diseaseInfo;

  /// No description provided for @diagnosedAt.
  ///
  /// In en, this message translates to:
  /// **'Diagnosed At'**
  String get diagnosedAt;

  /// No description provided for @nextCheckupAt.
  ///
  /// In en, this message translates to:
  /// **'Next Checkup At'**
  String get nextCheckupAt;

  /// No description provided for @diseases.
  ///
  /// In en, this message translates to:
  /// **'Diseases'**
  String get diseases;

  /// No description provided for @vaccineType.
  ///
  /// In en, this message translates to:
  /// **'Vaccine type'**
  String get vaccineType;

  /// No description provided for @preventionType.
  ///
  /// In en, this message translates to:
  /// **'Prevention type'**
  String get preventionType;

  /// No description provided for @diseaseType.
  ///
  /// In en, this message translates to:
  /// **'Disease type'**
  String get diseaseType;

  /// No description provided for @dosage.
  ///
  /// In en, this message translates to:
  /// **'Dosage'**
  String get dosage;

  /// No description provided for @symptoms.
  ///
  /// In en, this message translates to:
  /// **'Symptoms'**
  String get symptoms;

  /// No description provided for @treatment.
  ///
  /// In en, this message translates to:
  /// **'Treatment'**
  String get treatment;

  /// No description provided for @fosterBirds.
  ///
  /// In en, this message translates to:
  /// **'Foster birds'**
  String get fosterBirds;

  /// No description provided for @birdsManagement.
  ///
  /// In en, this message translates to:
  /// **'Birds management'**
  String get birdsManagement;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @theBird.
  ///
  /// In en, this message translates to:
  /// **'The bird'**
  String get theBird;

  /// No description provided for @cageNumber.
  ///
  /// In en, this message translates to:
  /// **'Cage number'**
  String get cageNumber;

  /// No description provided for @henRingNumber.
  ///
  /// In en, this message translates to:
  /// **'Hen ring number'**
  String get henRingNumber;

  /// No description provided for @maleRingNumber.
  ///
  /// In en, this message translates to:
  /// **'Male ring number'**
  String get maleRingNumber;

  /// No description provided for @deleteConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this product?'**
  String get deleteConfirmation;

  /// No description provided for @joinBirdsFlock.
  ///
  /// In en, this message translates to:
  /// **'Join the birds flock'**
  String get joinBirdsFlock;

  /// No description provided for @startAdventure.
  ///
  /// In en, this message translates to:
  /// **'Start your adventure now and create your account to fly in an exciting world!'**
  String get startAdventure;

  /// No description provided for @editAccount.
  ///
  /// In en, this message translates to:
  /// **'Edit Account'**
  String get editAccount;

  /// No description provided for @editPassword.
  ///
  /// In en, this message translates to:
  /// **'Edit Password'**
  String get editPassword;

  /// No description provided for @appPolicy.
  ///
  /// In en, this message translates to:
  /// **'App Policy'**
  String get appPolicy;

  /// No description provided for @aboutApp.
  ///
  /// In en, this message translates to:
  /// **'About App'**
  String get aboutApp;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @logoutConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get logoutConfirmation;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @changePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change Photo'**
  String get changePhoto;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @accountUpdate.
  ///
  /// In en, this message translates to:
  /// **'Account Update'**
  String get accountUpdate;

  /// No description provided for @appAbout.
  ///
  /// In en, this message translates to:
  /// **'About App'**
  String get appAbout;

  /// No description provided for @contactInfo.
  ///
  /// In en, this message translates to:
  /// **'Contact Information'**
  String get contactInfo;

  /// No description provided for @consultationService.
  ///
  /// In en, this message translates to:
  /// **'Consultation Service:'**
  String get consultationService;

  /// No description provided for @technicalService.
  ///
  /// In en, this message translates to:
  /// **'Technical Service:'**
  String get technicalService;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number:'**
  String get phoneNumber;

  /// No description provided for @sendDirectMessage.
  ///
  /// In en, this message translates to:
  /// **'Send Direct Message'**
  String get sendDirectMessage;

  /// No description provided for @writeYourMessage.
  ///
  /// In en, this message translates to:
  /// **'Write your message here'**
  String get writeYourMessage;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @appContact.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get appContact;

  /// No description provided for @appPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get appPrivacy;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot your password? No problem!'**
  String get forgotPassword;

  /// No description provided for @recoverySteps.
  ///
  /// In en, this message translates to:
  /// **'Start the recovery steps now and relaunch your amazing experience!'**
  String get recoverySteps;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPassword;

  /// No description provided for @welcomeToBirdsApp.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Birds App'**
  String get welcomeToBirdsApp;

  /// No description provided for @loginJourney.
  ///
  /// In en, this message translates to:
  /// **'Join us on a fun journey and log in now for a unique experience!'**
  String get loginJourney;

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get dontHaveAccount;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// No description provided for @splash.
  ///
  /// In en, this message translates to:
  /// **'Splash'**
  String get splash;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @theColors.
  ///
  /// In en, this message translates to:
  /// **'The colors'**
  String get theColors;

  /// No description provided for @theMarkings.
  ///
  /// In en, this message translates to:
  /// **'The markings'**
  String get theMarkings;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @nameRequired.
  ///
  /// In en, this message translates to:
  /// **'Name required'**
  String get nameRequired;

  /// No description provided for @birdOfTheDay.
  ///
  /// In en, this message translates to:
  /// **'Bird of the Day'**
  String get birdOfTheDay;

  /// No description provided for @birdOTD.
  ///
  /// In en, this message translates to:
  /// **'Bird OTD'**
  String get birdOTD;

  /// No description provided for @thePatterns.
  ///
  /// In en, this message translates to:
  /// **'The patterns'**
  String get thePatterns;

  /// No description provided for @patterns.
  ///
  /// In en, this message translates to:
  /// **'Patterns'**
  String get patterns;

  /// No description provided for @choosePattern.
  ///
  /// In en, this message translates to:
  /// **'Choose pattern'**
  String get choosePattern;

  /// No description provided for @eggDates.
  ///
  /// In en, this message translates to:
  /// **'Egg Dates'**
  String get eggDates;

  /// No description provided for @frequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get frequency;

  /// No description provided for @endDate.
  ///
  /// In en, this message translates to:
  /// **'End Date'**
  String get endDate;

  /// No description provided for @select.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get select;

  /// No description provided for @dosageTasks.
  ///
  /// In en, this message translates to:
  /// **'Dosage Tasks'**
  String get dosageTasks;

  /// No description provided for @healthTrackingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Comprehensive health tracking and monitoring for your birds'**
  String get healthTrackingSubtitle;

  /// No description provided for @searchAndFilter.
  ///
  /// In en, this message translates to:
  /// **'Search and Filter'**
  String get searchAndFilter;

  /// No description provided for @allYears.
  ///
  /// In en, this message translates to:
  /// **'All Years'**
  String get allYears;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear Filters'**
  String get clearFilters;

  /// No description provided for @breedingReady.
  ///
  /// In en, this message translates to:
  /// **'Breeding Ready'**
  String get breedingReady;

  /// No description provided for @healthMonitored.
  ///
  /// In en, this message translates to:
  /// **'Health Monitored'**
  String get healthMonitored;

  /// No description provided for @breedingStatusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get breedingStatusInProgress;

  /// No description provided for @breedingStatusSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Successful'**
  String get breedingStatusSuccessful;

  /// No description provided for @breedingStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get breedingStatusFailed;

  /// No description provided for @breedingStatusFertilityProblems.
  ///
  /// In en, this message translates to:
  /// **'Fertility Problems'**
  String get breedingStatusFertilityProblems;

  /// No description provided for @breedingStatusHenNotLaying.
  ///
  /// In en, this message translates to:
  /// **'Hen Not Laying'**
  String get breedingStatusHenNotLaying;

  /// No description provided for @breedingStatusCockNotFilling.
  ///
  /// In en, this message translates to:
  /// **'Cock Not Fertilizing'**
  String get breedingStatusCockNotFilling;

  /// No description provided for @breedingStatusAbandoned.
  ///
  /// In en, this message translates to:
  /// **'Abandoned'**
  String get breedingStatusAbandoned;

  /// No description provided for @breedingStatusSwapped.
  ///
  /// In en, this message translates to:
  /// **'Swapped'**
  String get breedingStatusSwapped;

  /// No description provided for @breedingStatusFostered.
  ///
  /// In en, this message translates to:
  /// **'Fostered'**
  String get breedingStatusFostered;

  /// No description provided for @frequencyDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get frequencyDaily;

  /// No description provided for @frequencyBiDaily.
  ///
  /// In en, this message translates to:
  /// **'Twice Daily'**
  String get frequencyBiDaily;

  /// No description provided for @frequencyWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get frequencyWeekly;

  /// No description provided for @frequencyBiWeekly.
  ///
  /// In en, this message translates to:
  /// **'Bi-weekly'**
  String get frequencyBiWeekly;

  /// No description provided for @frequencyMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get frequencyMonthly;

  /// No description provided for @frequencyBiMonthly.
  ///
  /// In en, this message translates to:
  /// **'Bi-monthly'**
  String get frequencyBiMonthly;

  /// No description provided for @frequencyHalfYear.
  ///
  /// In en, this message translates to:
  /// **'Half Year'**
  String get frequencyHalfYear;

  /// No description provided for @frequencyYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get frequencyYearly;

  /// No description provided for @selectFrequency.
  ///
  /// In en, this message translates to:
  /// **'Select Frequency'**
  String get selectFrequency;

  /// No description provided for @noUpcomingVaccines.
  ///
  /// In en, this message translates to:
  /// **'No upcoming vaccines'**
  String get noUpcomingVaccines;

  /// No description provided for @noUpcomingPreventions.
  ///
  /// In en, this message translates to:
  /// **'No upcoming preventions'**
  String get noUpcomingPreventions;

  /// No description provided for @noActiveDiseases.
  ///
  /// In en, this message translates to:
  /// **'No active diseases or cures'**
  String get noActiveDiseases;

  /// No description provided for @nextDosageDate.
  ///
  /// In en, this message translates to:
  /// **'Next Dosage Date'**
  String get nextDosageDate;

  /// No description provided for @birdImagesUploadHelper.
  ///
  /// In en, this message translates to:
  /// **'Upload 1 to 10 images, the first image will be the primary one.'**
  String get birdImagesUploadHelper;

  /// No description provided for @setAsPrimary.
  ///
  /// In en, this message translates to:
  /// **'Set as Primary'**
  String get setAsPrimary;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en'].contains(locale.languageCode);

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

  throw FlutterError('AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
