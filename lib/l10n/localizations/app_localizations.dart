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
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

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
  /// **'No found'**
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
    case 'ar': return AppLocalizationsAr();
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
