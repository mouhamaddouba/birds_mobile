// Static seed data for the in-memory mock backend (see mock_backend.dart).
//
// Everything here is plain data: lookups (colors, markings, ...), health
// types, information hub (categories + articles) and general settings.
// The mutable, relational part (birds, breeding, health records, dosage
// tasks) is built by `MockBackend` from the helpers in this file.

/// Builds a localized `{en, ar}` map.
Map<String, String> loc(String ar, String en) => {'en': en, 'ar': ar};

/// Formats a date like Laravel does: `2025-07-29T15:16:16.000000Z`.
String mockIso(DateTime d) {
  final u = d.isUtc ? d : DateTime.utc(d.year, d.month, d.day, d.hour, d.minute, d.second);
  String two(int v) => v.toString().padLeft(2, '0');
  return '${u.year.toString().padLeft(4, '0')}-${two(u.month)}-${two(u.day)}'
      'T${two(u.hour)}:${two(u.minute)}:${two(u.second)}.000000Z';
}

/// Formats a date as `YYYY-MM-DD`.
String mockYmd(DateTime d) {
  String two(int v) => v.toString().padLeft(2, '0');
  return '${d.year.toString().padLeft(4, '0')}-${two(d.month)}-${two(d.day)}';
}

const String kSeedCreatedAt = '2025-06-18T06:05:00.000000Z';
const String kSeedUpdatedAt = '2025-10-13T09:25:24.000000Z';

/// A lookup row (color, color modifier, marking, pattern).
class MockLookup {
  final int id;
  final String ar;
  final String en;

  const MockLookup(this.id, this.ar, this.en);

  Map<String, dynamic> toJson({bool withDates = true}) => {
        'id': id,
        'name': loc(ar, en),
        'is_active': true,
        if (withDates) 'created_at': kSeedCreatedAt,
        if (withDates) 'updated_at': kSeedUpdatedAt,
      };
}

abstract class MockSeed {
  ///region Lookups (pigeon genetics vocabulary, matching the app's lookups)

  static const colors = <MockLookup>[
    MockLookup(1, 'أزرق', 'Blue'),
    MockLookup(2, 'أحمر رمادي', 'Ash Red'),
    MockLookup(3, 'بني', 'Brown'),
    MockLookup(4, 'أسود', 'Black'),
    MockLookup(5, 'لوزي', 'Almond'),
    MockLookup(6, 'أندلسي', 'Andalusian'),
    MockLookup(7, 'أحمر متنحٍّ', 'Recessive Red'),
    MockLookup(8, 'أصفر متنحٍّ', 'Recessive Yellow'),
    MockLookup(9, 'أبيض', 'White'),
    MockLookup(10, 'فضي', 'Silver'),
    MockLookup(11, 'ميلي', 'Mealy'),
    MockLookup(12, 'دَن (رمادي داكن)', 'Dun'),
  ];

  static const colorModifiers = <MockLookup>[
    MockLookup(1, 'غريزل', 'Grizzle'),
    MockLookup(2, 'منتشر (سبريد)', 'Spread'),
    MockLookup(3, 'مخفف', 'Dilute'),
    MockLookup(4, 'مختزل', 'Reduced'),
    MockLookup(5, 'أوبال', 'Opal'),
    MockLookup(6, 'إنديغو', 'Indigo'),
    MockLookup(7, 'مدخّن', 'Smoky'),
    MockLookup(8, 'مبقّع', 'Pied'),
  ];

  static const markings = <MockLookup>[
    MockLookup(1, 'علامة الدرع', 'Shield Marking'),
    MockLookup(2, 'رأس أبيض', 'Baldhead'),
    MockLookup(3, 'ريش طيران أبيض', 'White Flights'),
    MockLookup(4, 'مبرقش', 'Mottled'),
    MockLookup(5, 'نمري', 'Tiger'),
    MockLookup(6, 'سرج', 'Saddle'),
    MockLookup(7, 'ذيل أبيض', 'White Tail'),
    MockLookup(8, 'صدرية', 'Bib'),
  ];

  static const patterns = <MockLookup>[
    MockLookup(1, 'خط عادي', 'Bar'),
    MockLookup(2, 'بدون خطوط', 'Barless'),
    MockLookup(3, 'مرقط / مربعات', 'Checker'),
    MockLookup(4, 'مرقط داكن', 'Dark Checker (T-Pattern)'),
    MockLookup(5, 'مخملي', 'Velvet'),
  ];

  ///endregion Lookups

  ///region Health types

  static Map<String, dynamic> _type(int id, String ar, String en, String descAr, String descEn) => {
        'id': id,
        'name': loc(ar, en),
        'description': loc(descAr, descEn),
        'created_at': '2025-06-16T11:31:56.000000Z',
        'updated_at': '2025-06-18T06:53:55.000000Z',
      };

  static final vaccineTypes = <Map<String, dynamic>>[
    _type(1, 'باراميكسو (PMV-1)', 'Paramyxovirus (PMV-1)', 'مرض فيروسي شديد العدوى يسبب رجفان الرأس والتواء الرقبة وإسهالاً مائياً، والتحصين السنوي هو خط الدفاع الأول.',
        'A highly contagious viral disease causing head tremors, twisted neck and watery droppings. Yearly vaccination is the first line of defence.'),
    _type(2, 'جدري الحمام', 'Pigeon Pox', 'مرض جلدي فيروسي يسبب بثوراً على الجفون والمنقار والأرجل، وينتقل بالبعوض أو التلامس.',
        'A viral skin disease that causes lesions around the eyes, beak and feet; spread by mosquitoes or direct contact.'),
    _type(3, 'السالمونيلا (الباراتيفويد)', 'Salmonella (Paratyphoid)', 'مرض بكتيري يصيب الأمعاء والمفاصل والأعضاء الداخلية وقد يسبب شلل الجناح.',
        'A bacterial disease affecting the gut, joints and internal organs; may cause a dropped wing.'),
    _type(4, 'أدينو + روتا', 'Adenovirus/Rotavirus', 'عدوى حادة عند الصغار تسبب خمولاً وفقدان شهية وإسهالاً.', 'Young bird sickness causing lethargy, loss of appetite and diarrhoea.'),
    _type(5, 'الإنفلونزا والزكام', 'Respiratory Complex', 'لقاح مساعد لتقليل حدة الأمراض التنفسية في الغية.', 'Supportive vaccine that reduces the severity of respiratory infections in the loft.'),
  ];

  static final diseaseTypes = <Map<String, dynamic>>[
    _type(1, 'الترايكوموناس (القرحة)', 'Canker (Trichomoniasis)', 'طفيلي يسبب بقعاً صفراء في الحلق وصعوبة في البلع، وينتشر عبر الماء والتلقيم.',
        'A parasite causing yellow plaques in the throat and difficulty swallowing; spreads through water and feeding of squabs.'),
    _type(2, 'الكوكسيديا', 'Coccidiosis', 'طفيلي معوي يسبب إسهالاً أخضر وفقدان وزن وانتفاش الريش.', 'An intestinal parasite causing green diarrhoea, weight loss and fluffed feathers.'),
    _type(3, 'جدري الحمام', 'Pigeon Pox', 'يسبب بثوراً على الجلد والمنقار والجفون، وينتقل عبر البعوض أو التلامس.', 'Skin and mucosal lesions, spread by mosquitoes or direct contact.'),
    _type(4, 'الأورنيثوز (الزكام التنفسي)', 'Ornithosis (One-Eye Cold)', 'التهاب تنفسي يسبب إفرازات من العين والأنف وصوت خرخرة.', 'A respiratory infection causing eye and nasal discharge and rattling breath.'),
    _type(5, 'الباراتيفويد', 'Paratyphoid', 'عدوى بالسالمونيلا تصيب المفاصل والأمعاء وتؤثر على الخصوبة.', 'Salmonella infection affecting joints and gut and reducing fertility.'),
    _type(6, 'الديدان المعوية', 'Intestinal Worms', 'ديدان أسطوانية وشريطية تضعف الطائر وتقلل أداءه.', 'Round and tape worms that weaken the bird and reduce its performance.'),
    _type(7, 'مرض الصغار', 'Young Bird Sickness', 'متلازمة تصيب الصغار بعد الفطام: قيء وإسهال وخمول.', 'A syndrome in weaned youngsters: vomiting, diarrhoea and lethargy.'),
  ];

  static final preventionTypes = <Map<String, dynamic>>[
    _type(1, 'فيتامينات وأملاح', 'Vitamins & Electrolytes', 'دعم المناعة والتعافي بعد الطيران أو خلال موسم التزاوج.', 'Immune support and recovery after flights or during breeding.'),
    _type(2, 'طارد الديدان', 'Deworming', 'جرعة دورية للتخلص من الديدان المعوية قبل التزاوج وبعد القلش.', 'Routine dose against intestinal worms before pairing and after the molt.'),
    _type(3, 'وقاية من الترايكوموناس', 'Canker Prevention', 'علاج وقائي قصير قبل التزاوج وقبل موسم الصغار.', 'A short preventive course before pairing and before the young bird season.'),
    _type(4, 'بروبيوتيك', 'Probiotics', 'إعادة توازن البكتيريا النافعة بعد المضادات الحيوية.', 'Restores healthy gut flora after antibiotics.'),
    _type(5, 'بخاخ ضد القمل والطفيليات', 'Anti-Parasite Spray', 'رش الطيور والأعشاش ضد القمل والعث.', 'Spray birds and nests against lice and mites.'),
    _type(6, 'تعقيم الغية', 'Loft Disinfection', 'تنظيف وتعقيم الأرضيات والمشارب والمعالف.', 'Cleaning and disinfecting floors, drinkers and feeders.'),
  ];

  ///endregion Health types

  ///region Settings

  static Map<String, dynamic> generalSettings() => {
        'consultationEmail': 'consult@birdmatch.app',
        'techEmail': 'support@birdmatch.app',
        'techPhone': '+90 555 010 2030',
        'about': 'بيرد ماتش هو رفيقك اليومي في إدارة الغية: سجّل طيورك وحلقاتها وألوانها، '
            'وتابع أزواج التزاوج والبيض والحاضنات، واحتفظ بسجل صحي كامل للتحصينات والأمراض والوقاية، '
            'مع شجرة نسب تفاعلية لثلاثة أجيال ومكتبة مقالات يكتبها مربون محترفون.\n\n'
            'BirdMatch is your daily loft companion: keep track of every bird, pair, egg and foster, '
            'log vaccines, diseases and preventions, explore interactive pedigrees and learn from expert articles.',
        'privacyPolicy': 'نحترم خصوصيتك. نجمع فقط البيانات اللازمة لتشغيل التطبيق: اسمك وبريدك الإلكتروني '
            'وبيانات الطيور التي تضيفها بنفسك. لا نبيع بياناتك ولا نشاركها مع أي طرف ثالث لأغراض تسويقية. '
            'يمكنك طلب حذف حسابك وكل بياناتك في أي وقت عبر صفحة تواصل معنا.\n\n'
            'We respect your privacy. We only collect what the app needs to work: your name, e-mail and the '
            'bird records you add yourself. We never sell your data, and you can ask us to delete your account '
            'and all of its data at any time from the Contact Us page.',
      };

  ///endregion Settings

  ///region Information hub

  static final categories = <Map<String, dynamic>>[
    _category(1, 'care', 'العناية اليومية', 'Daily Care', 'روتين الغية والنظافة والراحة', 'Loft routine, hygiene and comfort'),
    _category(2, 'breeding', 'التزاوج والتربية', 'Breeding', 'تجهيز الأزواج والبيض والحاضنات والصغار', 'Pairs, eggs, fosters and squabs'),
    _category(3, 'health', 'الصحة والأمراض', 'Health', 'الأعراض والعلاج وبرامج التحصين', 'Symptoms, treatment and vaccination plans'),
    _category(4, 'nutrition', 'التغذية', 'Nutrition', 'خلطات الحبوب والمكملات والماء', 'Grain mixes, supplements and water'),
    _category(5, 'genetics', 'الوراثة والنسب', 'Genetics & Pedigree', 'الألوان والنسب واختيار الأزواج', 'Colours, pedigrees and pair selection'),
  ];

  static Map<String, dynamic> _category(int id, String slug, String ar, String en, String descAr, String descEn) => {
        'id': id,
        'name': loc(ar, en),
        'slug': slug,
        'description': loc(descAr, descEn),
        'articles_count': '0',
        'published_articles_count': '0',
        'created_at': '2025-06-20T08:00:00.000000Z',
        'updated_at': '2025-06-20T08:00:00.000000Z',
      };

  static const _img = 'https://images.unsplash.com';

  /// Raw articles (category is attached by id at serialization time).
  static final articles = <Map<String, dynamic>>[
    {
      'id': 1,
      'slug': 'daily-loft-care',
      'category_id': 1,
      'image_url': '$_img/photo-1555169062-013468b47731?w=1200&q=80',
      'author': 'م. سامر الحلبي',
      'created_at': '2026-11-02T09:00:00.000000Z',
      'title': loc('دليل العناية اليومية بالغية', 'The Daily Loft Care Guide'),
      'excerpt': loc('روتين بسيط من عشر دقائق صباحاً يحمي طيورك من معظم الأمراض.', 'A simple ten-minute morning routine that protects your birds from most diseases.'),
      'content': loc(
        '<h2>لماذا الروتين اليومي؟</h2><p>معظم مشاكل الغية تبدأ صغيرة: ماء متسخ، أرضية رطبة، أو طائر منتفش لم يلاحظه أحد. الروتين اليومي يكشفها مبكراً.</p>'
            '<h3>الصباح</h3><ul><li>بدّل ماء الشرب واغسل المشارب.</li><li>راقب الطيور أثناء الأكل: الطائر الذي لا يتقدم للأكل يحتاج فحصاً.</li><li>تفقد الزرق: الشكل الطبيعي متماسك مع غطاء أبيض.</li></ul>'
            '<h3>المساء</h3><ul><li>اكشط الأرضية أو بدّل الفرشة الجافة.</li><li>تأكد من التهوية الجيدة دون تيارات هواء مباشرة.</li></ul>'
            '<p><strong>نصيحة:</strong> سجّل أي ملاحظة في سجل الطائر داخل التطبيق، فتراكم الملاحظات الصغيرة يكشف النمط مبكراً.</p>',
        '<h2>Why a daily routine?</h2><p>Most loft problems start small: dirty water, a damp floor or a fluffed-up bird nobody noticed. A routine catches them early.</p>'
            '<h3>Morning</h3><ul><li>Refresh drinking water and wash the drinkers.</li><li>Watch the birds while they eat: a bird that stays back needs a closer look.</li><li>Check droppings: healthy ones are firm with a white cap.</li></ul>'
            '<h3>Evening</h3><ul><li>Scrape the floor or replace dry litter.</li><li>Keep ventilation good but avoid direct draughts.</li></ul>'
            '<p><strong>Tip:</strong> log every observation in the bird record inside the app; small notes add up to an early warning.</p>',
      ),
    },
    {
      'id': 2,
      'slug': 'preparing-breeding-season',
      'category_id': 2,
      'image_url': '$_img/photo-1522926193341-e9ffd686c60f?w=1200&q=80',
      'author': 'أبو خالد',
      'created_at': '2026-10-15T09:00:00.000000Z',
      'title': loc('تجهيز موسم التزاوج خطوة بخطوة', 'Preparing the Breeding Season Step by Step'),
      'excerpt': loc('من اختيار الأزواج إلى أول بيضة: جدول زمني عملي لستة أسابيع.', 'From choosing pairs to the first egg: a practical six-week timeline.'),
      'content': loc(
        '<h2>قبل ستة أسابيع</h2><p>أعطِ جرعة طارد الديدان ووقاية الترايكوموناس، وأكمل تحصين الباراميكسو قبل التزاوج بأربعة أسابيع على الأقل.</p>'
            '<h2>قبل أسبوعين</h2><p>جهّز الصناديق والأعشاش ونظّفها جيداً، وزد ساعات الإضاءة تدريجياً.</p>'
            '<h2>يوم التزاوج</h2><p>تبدأ الأنثى عادة بوضع البيضة الأولى بعد ٨ إلى ١٠ أيام، والثانية بعد يومين تقريباً، ويفقس البيض بعد نحو ١٧ إلى ١٨ يوماً.</p>'
            '<blockquote>التطبيق يحسب هذه التواريخ تلقائياً عند إدخال تاريخ التزاوج.</blockquote>',
        '<h2>Six weeks before</h2><p>Deworm, give a canker preventive course and finish PMV vaccination at least four weeks before pairing.</p>'
            '<h2>Two weeks before</h2><p>Prepare and clean boxes and nest bowls, and increase daylight hours gradually.</p>'
            '<h2>Pairing day</h2><p>The hen usually lays the first egg 8–10 days later and the second about two days after that. Eggs hatch after roughly 17–18 days.</p>'
            '<blockquote>The app calculates these dates for you as soon as you enter the pairing date.</blockquote>',
      ),
    },
    {
      'id': 3,
      'slug': 'using-foster-pairs',
      'category_id': 2,
      'image_url': '$_img/photo-1591198936750-16d8e15edb9e?w=1200&q=80',
      'author': 'م. سامر الحلبي',
      'created_at': '2026-09-20T09:00:00.000000Z',
      'title': loc('استخدام الحاضنات لزيادة إنتاج أفضل الأزواج', 'Using Foster Pairs to Get More from Your Best Pairs'),
      'excerpt': loc('متى تنقل البيض إلى زوج حاضن، وكيف تختار الحاضن المناسب؟', 'When to move eggs to a foster pair and how to choose the right one.'),
      'content': loc(
        '<p>الحاضن هو زوج يحتضن بيض زوج آخر. الشرط الأهم أن يكون فارق تاريخ وضع البيض بين الزوجين يومين أو ثلاثة على الأكثر، حتى يكون الحاضن جاهزاً لإنتاج حليب الحوصلة عند الفقس.</p>'
            '<ul><li>سجّل تواريخ بيض كل حاضن أولاً بأول.</li><li>استخدم شاشة جدول الحاضنات لمعرفة الحاضن المتاح.</li><li>بعد الاستخدام اضغط «تفريغ الطائر» ليعود متاحاً.</li></ul>',
        '<p>A foster pair incubates eggs laid by another pair. The key rule: the laying dates must be within two or three days of each other, so the fosters produce crop milk right when the eggs hatch.</p>'
            '<ul><li>Record every foster\'s egg dates as they happen.</li><li>Use the Foster Schedule screen to see which foster is available.</li><li>After use, tap “Release” so the foster becomes available again.</li></ul>',
      ),
    },
    {
      'id': 4,
      'slug': 'canker-trichomoniasis',
      'category_id': 3,
      'image_url': '$_img/photo-1444464666168-49d633b86797?w=1200&q=80',
      'author': 'د. ليلى منصور (طبيبة بيطرية)',
      'created_at': '2026-12-01T09:00:00.000000Z',
      'title': loc('الترايكوموناس (القرحة): الأعراض والعلاج والوقاية', 'Canker: Symptoms, Treatment and Prevention'),
      'excerpt': loc('أكثر الأمراض انتشاراً في الغيات، وكيف تكتشفه قبل أن يصيب الصغار.', 'The most common loft disease and how to catch it before it reaches the squabs.'),
      'content': loc(
        '<h2>الأعراض</h2><ul><li>بقع صفراء جبنية في الحلق أو الفم.</li><li>صعوبة في البلع وفقدان وزن.</li><li>رائحة كريهة من الفم.</li></ul>'
            '<h2>العلاج</h2><p>يعالج عادة بأدوية من مجموعة النيترو إيميدازول تحت إشراف طبيب بيطري، مع تعقيم المشارب يومياً.</p>'
            '<h2>الوقاية</h2><p>كورس وقائي قصير قبل التزاوج، وماء نظيف دائماً، وعدم إدخال طيور جديدة دون حجر صحي لمدة أسبوعين.</p>'
            '<p><em>هذه المعلومات للتوعية ولا تغني عن استشارة الطبيب البيطري.</em></p>',
        '<h2>Symptoms</h2><ul><li>Yellow cheesy plaques in the throat or mouth.</li><li>Difficulty swallowing and weight loss.</li><li>A foul smell from the beak.</li></ul>'
            '<h2>Treatment</h2><p>Usually treated with a nitroimidazole medication under veterinary supervision, with drinkers disinfected daily.</p>'
            '<h2>Prevention</h2><p>A short preventive course before pairing, always-clean water and a two-week quarantine for any new bird.</p>'
            '<p><em>This article is for awareness and does not replace advice from a vet.</em></p>',
      ),
    },
    {
      'id': 5,
      'slug': 'pmv-vaccination-plan',
      'category_id': 3,
      'image_url': '$_img/photo-1606567595334-d39972c85dbe?w=1200&q=80',
      'author': 'د. ليلى منصور (طبيبة بيطرية)',
      'created_at': '2026-11-18T09:00:00.000000Z',
      'title': loc('برنامج تحصين الباراميكسو على مدار السنة', 'A Year-Round PMV Vaccination Plan'),
      'excerpt': loc('متى تحصّن الكبار والصغار، وما الذي تسجله بعد كل جرعة.', 'When to vaccinate adults and youngsters, and what to log after each dose.'),
      'content': loc(
        '<p>يحصّن الحمام البالغ مرة واحدة سنوياً على الأقل، ويفضل قبل موسم التزاوج بأربعة أسابيع. أما الصغار فيحصّنون بعد الفطام بعمر خمسة إلى ستة أسابيع.</p>'
            '<p>بعد كل جرعة سجّل التاريخ ونوع اللقاح في سجل التحصينات، وسيذكرك التطبيق بموعد الجرعة القادمة من لوحة الصحة.</p>',
        '<p>Adult pigeons should be vaccinated at least once a year, ideally four weeks before pairing. Youngsters are vaccinated after weaning, at five to six weeks of age.</p>'
            '<p>After each dose, log the date and vaccine in the vaccination record; the Health dashboard will remind you when the next dose is due.</p>',
      ),
    },
    {
      'id': 6,
      'slug': 'balanced-feeding',
      'category_id': 4,
      'image_url': '$_img/photo-1520808663317-647b476a81b9?w=1200&q=80',
      'author': 'أبو خالد',
      'created_at': '2026-08-30T09:00:00.000000Z',
      'title': loc('التغذية المتوازنة للحمام في كل موسم', 'Balanced Feeding for Every Season'),
      'excerpt': loc('خلطة الراحة تختلف عن خلطة التزاوج، وهذا هو السبب.', 'The rest-season mix is not the breeding mix — here is why.'),
      'content': loc(
        '<table><tr><th>الموسم</th><th>البروتين</th><th>ملاحظات</th></tr>'
            '<tr><td>الراحة</td><td>١٢–١٣٪</td><td>شعير وقمح مع قليل من البقوليات</td></tr>'
            '<tr><td>التزاوج والتربية</td><td>١٦–١٨٪</td><td>زيادة البازلاء والعدس مع الحصى والأملاح</td></tr>'
            '<tr><td>القلش</td><td>١٥–١٦٪</td><td>بذور زيتية وفيتامينات</td></tr></table>'
            '<p>الحصى المعدني (الغريت) والماء النظيف متاحان دائماً.</p>',
        '<table><tr><th>Season</th><th>Protein</th><th>Notes</th></tr>'
            '<tr><td>Rest</td><td>12–13%</td><td>Barley and wheat with a few legumes</td></tr>'
            '<tr><td>Breeding</td><td>16–18%</td><td>More peas and lentils, plus grit and minerals</td></tr>'
            '<tr><td>Molt</td><td>15–16%</td><td>Oil seeds and vitamins</td></tr></table>'
            '<p>Mineral grit and clean water should always be available.</p>',
      ),
    },
    {
      'id': 7,
      'slug': 'the-molt',
      'category_id': 1,
      'image_url': '$_img/photo-1559715541-5daf8a0296d0?w=1200&q=80',
      'author': 'م. سامر الحلبي',
      'created_at': '2026-07-12T09:00:00.000000Z',
      'title': loc('فترة القلش: كيف تساعد طائرك على ريش جديد قوي', 'The Molt: Helping Your Bird Grow Strong New Feathers'),
      'excerpt': loc('القلش ليس مرضاً، لكنه أكثر فترة يحتاج فيها الطائر إلى دعمك.', 'The molt is not a disease, but it is when your bird needs you most.'),
      'content': loc(
        '<p>يستبدل الحمام ريش الطيران تدريجياً من الداخل إلى الخارج خلال الصيف والخريف. خلال هذه الفترة:</p>'
            '<ul><li>وفّر حمامات ماء مرتين أسبوعياً.</li><li>زد البذور الزيتية والفيتامينات.</li><li>تجنب الإجهاد ونقل الطيور.</li></ul>',
        '<p>Pigeons replace their flight feathers gradually, from the inside out, through summer and autumn. During this time:</p>'
            '<ul><li>Offer bath water twice a week.</li><li>Add oil seeds and vitamins.</li><li>Avoid stress and moving birds around.</li></ul>',
      ),
    },
    {
      'id': 8,
      'slug': 'reading-pedigrees',
      'category_id': 5,
      'image_url': '$_img/photo-1580136579312-94651dfd596d?w=1200&q=80',
      'author': 'أبو خالد',
      'created_at': '2026-12-10T09:00:00.000000Z',
      'title': loc('قراءة شجرة النسب واختيار أفضل الأزواج', 'Reading Pedigrees and Choosing the Best Pairs'),
      'excerpt': loc('ثلاثة أجيال تكفي لتعرف من أين جاءت الصفات التي تحبها.', 'Three generations are enough to see where the traits you love come from.'),
      'content': loc(
        '<p>ابدأ من الطائر نفسه ثم انظر إلى الأب والأم والأجداد. ابحث عن تكرار الصفة المطلوبة (اللون، البنية، الأداء) في أكثر من فرع.</p>'
            '<p>تجنب تزويج الأقارب من الدرجة الأولى إلا لهدف تثبيت صفة محددة ولمدة جيل واحد فقط.</p>'
            '<p>في التطبيق: افتح شجرة النسب وغيّر عدد الأجيال لمقارنة الفروع بسرعة.</p>',
        '<p>Start with the bird itself, then look at the sire, the dam and the grandparents. Look for the trait you want (colour, build, performance) repeating across more than one branch.</p>'
            '<p>Avoid pairing first-degree relatives unless you are fixing a specific trait, and then only for one generation.</p>'
            '<p>In the app: open the pedigree tree and change the number of generations to compare branches quickly.</p>',
      ),
    },
  ];

  ///endregion Information hub

  /// Plausible Unsplash bird photos (not verified from this sandbox; the app's
  /// image widget falls back to an error placeholder if one fails to load).
  static const birdPhotos = <String>[
    '$_img/photo-1555169062-013468b47731?w=800&q=80',
    '$_img/photo-1591198936750-16d8e15edb9e?w=800&q=80',
    '$_img/photo-1444464666168-49d633b86797?w=800&q=80',
    '$_img/photo-1606567595334-d39972c85dbe?w=800&q=80',
    '$_img/photo-1520808663317-647b476a81b9?w=800&q=80',
    '$_img/photo-1522926193341-e9ffd686c60f?w=800&q=80',
  ];
}
