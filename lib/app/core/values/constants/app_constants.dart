import 'package:bird_matching_app/app/core/env/env_configs.dart';

abstract class AppConstants {
  static const defaultAbout = """📦 <b>تطبيق عصافير – بوابتك الذكية لعالم الطيور!</b>  
<br/>
مرحبًا بك في تطبيق عصافير، الحل المثالي لعشاق الطيور ومربيها، لإدارة وتتبع الطيور بكل سهولة واحترافية.  
<br/>
<br/>
<b>مميزات التطبيق</b>:  
<br/>
✅ <b>تتبع الطيور بدقة</b>: سجل وتابع بيانات طيورك من حيث النوع، اللون، والعلامات في الوقت الحقيقي.  
<br/>
✅ <b>إدارة سجلات الطيور</b>: أضف وعدّل معلومات الطيور بسهولة، بما في ذلك سنة التفقيس، رقم الحلقة، والحالة الصحية.  
<br/>
✅ <b>تصنيف الألوان والعلامات</b>: اطلع على تفاصيل ألوان الطيور وعلاماتها المميزة بطريقة منظمة ومريحة.  
<br/>
✅ <b>تنبيهات فورية</b>: احصل على إشعارات حول تحديثات حالة الطيور أو التغييرات في سجلاتها.  
<br/>
✅ <b>خدمة عملاء متاحة دائمًا</b>: فريقنا جاهز لدعمك والإجابة على استفساراتك على مدار الساعة.  
<br/>
✅ <b>واجهة سهلة وجذابة</b>: استمتع بتجربة مستخدم سلسة مصممة خصيصًا لمحبي الطيور.""";

  static const defaultPrivacy = """
<b>سياسة تطبيق عصافير</b>  
<br/>
مرحبًا بك في تطبيق عصافير! باستخدامك للتطبيق، فإنك توافق على جمع معلوماتك الشخصية مثل الاسم ورقم الهاتف لضمان تقديم خدمات إدارة وتتبع الطيور بشكل فعال، مع ضمان خصوصيتك وأمان بياناتك باستخدام تقنيات الحماية المتقدمة. يُستخدم التطبيق فقط لأغراض إدارة الطيور وتسجيل بياناتها، ويُمنع أي استخدام غير قانوني. يوفر التطبيق خيارات لإدارة سجلات الطيور بسهولة، مع إمكانية تصحيح البيانات وفقًا لسياسة التطبيق. جميع حقوق الملكية الفكرية المتعلقة بالتطبيق محفوظة لشركة عصافير، ويُمنع نسخ أو إعادة توزيع أي محتوى بدون إذن مسبق. يمكن التواصل مع فريق الدعم الفني على مدار الساعة لحل المشكلات أو الشكاوى. تحتفظ الشركة بحق تعديل السياسات وإخطار المستخدمين بالتحديثات.""";

  static const defaultContactUsEmail = 'TestBirdsApp@gmail.com';
  static const defaultContactUsTechEmail = 'TestBirdsApp@gmail.com';
  static const defaultContactUsPhoneNumber = '+90 551 036 53 24';

  static const maxChunksCount = 5;

  static const spaceText01 = ' ';
  static const spaceText02 = '   ';
  static const spaceText03 = '     ';
  static const requiredTextStar = ' * ';

  static const opacityAnimationDelayInMilliseconds = 500;
  static const videoToolsHideTimeoutInMilliseconds = 5000;

  static const scrollControllerDelay01 = 300;

  static const drawerDelay = 300;

  static const splashDelay = 3;

  static const videoSeekingSeconds = 10;

  static const buildDelay = 200;

  static const buildDelayDuration = Duration(
    microseconds: buildDelay,
  );

  static const resendCodeExpirationSeconds = 120;

  static const tagPrefixSeparator = '-';

  static const countryCode = '+963';

  static const syrianPounds = 'ل.س';

  static const appVisibilityDetector = 'appVisibilityDetector';

  static const issueTitleMaxLength = 125;
  static const issueDescriptionMaxLength = 2000;

  static const arrowRight = '\u{1433}'; // '>' '\u{276F}' '\u{1433}'

  static const logoFileName = 'AppLogo';

  static const appToken = 'app';
  static const appFilesToken = 'files';
  static const dbToken = 'db';
  static const usersToken = 'users';
  static const storageToken = 'storage';
  static const securedStorageToken = 'secured-storage';
  static const thumbnailToken = 'thumbnail';
  static const tempToken = 'temp';
  static const encToken = 'enc';
  static const learning = 'learning';
  static const categories = 'categories';
  static const subjects = 'subjects';
  static const protectedToken = 'protected';
  static const eduVideosToken = 'eduvideos';
  static const dashToken = '-';

  static const imagesToken = 'images';
  static const videosToken = 'videos';
  static const audiosToken = 'audios';
  static const filesToken = 'files';

  static const email = 'Email';
  static const phoneNumber = 'PhoneNumber';
  static const website = 'Website';
  static const whatsapp = 'whatsapp';
  static const telegram = 'telegram';

  static const pdfsToken = 'pdfs';
  static final deviceIdFileToken = '.di-${EnvConfigs.currentFlavor}';
  static const decryptedToken = 'decrypted';
  static const backSlashToken = '/';

  static const thumbnailMaxWidth = 400;
  static const thumbnailMaxHeight = 400;
  static const thumbnailQuality = 50;
  static const thumbnailSize = 500 * 1024; //50kb

  static const appLoadingOpacity = 0.6;

  static const url = 12;

  static const updateTimelineDurationSeconds = 5;

  static const defaultMaxLevelSections = 3;

  static const alpha = 70;

  /// SIZE
  // Very small elements e.g. small icons, notification badge
  static const sizeSmallXPhone = 12;
  static const sizeSmallXTablet = 18;

  // Small Elements. Standard size of icons
  static const sizeSmallPhone = 24;
  static const sizeSmallTablet = 36;

  // Medium sized elements, like bigger icons.
  static const sizeMediumPhone = 36;
  static const sizeMediumTablet = 48;

  // Standard height of buttons, like primary button or FAB
  static const sizeLargePhone = 56;
  static const sizeLargeTablet = 72;

  // Rarely used if focus needs to be on very big icons
  static const sizeLargeXPhone = 120;
  static const sizeLargeXTablet = 136;

  // Very Large size used for sidebar width
  static const sizeLargeXXPhone = 360;
  static const sizeLargeXXTablet = 416;

  /// PADDING
  // Padding for united elements e.g. two text-widgets forming one etc.
  static const paddingTinyPhone = 4;
  static const paddingTinyTablet = 6;

  // Padding for grouped components e.g. two buttons, label with text-input etc.
  static const paddingSmallPhone = 8;
  static const paddingSmallTablet = 12;

  // Standard padding for e.g. margin, between components etc.
  static const paddingMediumPhone = 16;
  static const paddingMediumTablet = 24;

  // Large padding for special use only.
  static const paddingLargePhone = 32;
  static const paddingLargeTablet = 48;

  // Very Large padding for special use only.
  static const paddingLargeXPhone = 56;
  static const paddingLargeXTablet = 72;

  /// SHAPE
  static const shapeSmallPhone = 6;
  static const shapeMediumPhone = 12;
  static const shapeLargePhone = 24;

  ///GLOBAL TEMPLATE
  static const globalTemplateName = 'Adding Facts and Figures';
  static const titleGlobalTemplate = '#X#GlobalTemplateX#X';
  static const templateIdGlobalTemplate = '96ac2632-ee84-4775-b550-85eee2e46f4d';

  //static const versionIdGlobalTemplate = '978a94ba-87f7-4ace-8a27-3d4f21c2ebb1';

  //dateTimeFormat
  static const dateFormat01 = 'dd.MM.yyyy';
  static const dateFormat02 = 'yyyy MMM dd';
  static const dateFormat03 = 'dd MMMM';
  static const dateFormat04 = 'EEE - dd MMM';
  static const dateFormat05 = 'yyyy-MM-dd';
  static const dateFormat06 = 'dd/MM/yyyy';
  static const timeFormat01 = 'HH:mm:ss';
  static const timeFormat02 = 'hh:mm a';
  static const timeFormat03 = 'HH:mm';
  static const timeFormat04 = 'h a';
  static const dateTimeFormat01 = '$dateFormat01 - $timeFormat01';
  static const dateTimeFormat02 = '$dateFormat02  $timeFormat02';
  static const dateTimeFormat03 = 'd/MMM yyyy - $timeFormat03';
  static const dateTimeFormat04 = 'yyyy-MM-ddTHH:mm:ss';
  static const dateTimeFormat05 = '$timeFormat02 - $dateFormat01';
  static const dateTimeFormat06 = '$dateFormat06  $timeFormat02';

  static const defaultPageSize = 2;

  static const maxExceptionMessageLength = 400;

  static const done = 'Done';
  static const none = 'None';

  static const darkMode = 'dark';
  static const lightMode = 'light';

  static const springAnimationDurationInMillisecondsForRefreshIndicator = 500;
  static const animSpeedFactorForRefreshIndicator = 2.0;

  static const border1_5 = 1.5;

  static const opacity_00 = 0.0;
  static const opacity_01 = 0.1;
  static const opacity_02 = 0.2;
  static const opacity_03 = 0.3;
  static const opacity_05 = 0.5;
  static const opacity_06 = 0.6;
  static const opacity_07 = 0.7;
  static const opacity_08 = 0.8;
  static const opacity_09 = 0.9;

  static const maxLines1 = 01;
}
