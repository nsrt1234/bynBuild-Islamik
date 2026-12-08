import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const IslamiyaFirstGradeApp());
}

class PageSummary {
  final int pageNumber;
  final String unitLabel;
  final String sectionType; // 'القرآن الكريم'، 'الحديث الشريف'، 'العقيدة والعبادات'، 'السيرة والتهذيب'
  final String title;
  final String mainText;
  final List<KeyTerm> terms;
  final List<String> summaryPoints;
  final List<QaItem> questions;

  const PageSummary({
    required this.pageNumber,
    required this.unitLabel,
    required this.sectionType,
    required this.title,
    required this.mainText,
    required this.terms,
    required this.summaryPoints,
    required this.questions,
  });
}

class KeyTerm {
  final String word;
  final String meaning;

  const KeyTerm(this.word, this.meaning);
}

class QaItem {
  final String question;
  final String answer;

  const QaItem(this.question, this.answer);
}

class IslamiyaPagesData {
  static const List<PageSummary> pages = [
    // صفحات القرآن الكريم وأحكام التلاوة
    PageSummary(
      pageNumber: 5,
      unitLabel: 'الوحدة الأولى',
      sectionType: 'القرآن الكريم',
      title: 'أحكام التلاوة: القلقلة وحروفها وأنواعها',
      mainText:
          'قال تعالى: ﴿وَالْفَجْرِ * وَلَيَالٍ عَشْرٍ * وَالشَّفْعِ وَالْوَتْرِ﴾ — حروف القلقلة خمسة مجموعة في عبارة: (قُطْبُ جَدٍّ).',
      terms: [
        KeyTerm('القلقلة', 'اضطراب أو اهتزاز مخرج الحرف الساكن عند النطق به حتى يُسمع له نبرة قوية واضحة.'),
        KeyTerm('حروف القلقلة', 'القاف (ق)، الطاء (ط)، الباء (ب)، الجيم (ج)، الدال (د).'),
        KeyTerm('القلقلة الصغرى', 'إذا جاء حرف القلقلة ساكناً في وسط الكلمة أو أثناء الوصل (مثل: يَقْطَعُون).'),
        KeyTerm('القلقلة الكبرى', 'إذا جاء حرف القلقلة في آخر الكلمة ووقفنا عليه بالسكون (مثل: الْفَلَقْ).'),
      ],
      summaryPoints: [
        'القلقلة صفة تختص بحروف (قطب جد) الخمسة إذا جاءت ساكنة.',
        'تُبيّن نبرة القلقلة وضوح الحرف الساكن وتمنع إدغامه أو إخفاء صوته أثناء التلاوة.',
        'القلقلة الصغرى أخف نبرة من القلقلة الكبرى لأنها في وسط الكلام أو الكلمة.',
      ],
      questions: [
        QaItem(
          'س: ما حروف القلقلة وما أنواعها؟',
          'حروفها خمسة مجموعة في (قطب جد): ق، ط، ب، ج، د. ونوعاها: القلقلة الصغرى (في وسط الكلمة أو الوصل) والقلقلة الكبرى (عند الوقف على آخر الكلمة).',
        ),
      ],
    ),
    PageSummary(
      pageNumber: 8,
      unitLabel: 'الوحدة الأولى',
      sectionType: 'القرآن الكريم',
      title: 'سورة الفجر — الآيات (1 – 14) الحفظ والمعاني',
      mainText:
          'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ ﴿وَالْفَجْرِ * وَلَيَالٍ عَشْرٍ * وَالشَّفْعِ وَالْوَتْرِ * وَاللَّيْلِ إِذَا يَسْرِ * هَلْ فِي ذَٰلِكَ قَسَمٌ لِّذِي حِجْرٍ * أَلَمْ تَرَ كَيْفَ فَعَلَ رَبُّكَ بِعَادٍ * إِرَمَ ذَاتِ الْعِمَادِ * الَّتِي لَمْ يُخْلَقْ مِثْلُهَا فِي الْبِلَادِ * وَثَمُودَ الَّذِينَ جَابُوا الصَّخْرَ بِالْوَادِ * وَفِرْعَوْنَ ذِي الْأَوْتَادِ * الَّذِينَ طَغَوْا فِي الْبِلَادِ * فَأَكْثَرُوا فِيهَا الْفَسَادَ * فَصَبَّ عَلَيْهِمْ رَبُّكَ سَوْطَ عَذَابٍ * إِنَّ رَبَّكَ لَبِالْمِرْصَادِ﴾',
      terms: [
        KeyTerm('لذي حجر', 'لصاحب عقل ولبّ يمنعه من ارتكاب القبائح.'),
        KeyTerm('إرم ذات العماد', 'قبيلة أو مدينة عاد التي اشتهرت بالبناء المرتفع والعماد القوية.'),
        KeyTerm('جابوا الصخر بالواد', 'قطعوا الصخور ونحتوا منها مساكن في الجبال والوديان.'),
        KeyTerm('لَبِالْمِرْصَادِ', 'يراقب أعمال العباد ويُحصيها ليُجازيهم عليها.'),
      ],
      summaryPoints: [
        'يُقسم الله تعالى بأوقات ومظاهر عظيمة تدل على قدرته، ثم يسأل ذوي العقول: أفي ذلك قسم مقنع لمن له عقل؟',
        'تستعرض الآيات عاقبة الطغاة (عاد وثمود وفرعون) الذين طغوا وأكثروا الفساد فصبّ الله عليهم عذاباً شديداً.',
        'الله تعالى بالمرصاد لكل ظالم ومفسد ولا يفلت أحد من حسابه.',
      ],
      questions: [
        QaItem(
          'س: ماذا حلّ بعاد وثمود وفرعون حين طغوا وأكثروا الفساد؟',
          'صبّ الله عليهم عذاباً شديداً وأهلكهم بقدرته، لأن الله بالمرصاد يرقب أعمال الظالمين.',
        ),
      ],
    ),

    // صفحات الأحاديث النبوية الشريفة الصحيحة للمنهج
    PageSummary(
      pageNumber: 15,
      unitLabel: 'الوحدة الأولى',
      sectionType: 'الحديث الشريف',
      title: 'الحديث الشريف: فضل قراءة القرآن الكريم',
      mainText:
          'قال رسول الله (صلى الله عليه وآله وسلم): «اقْرَؤُوا الْقُرْآنَ فَإِنَّهُ يَأْتِي يَوْمَ الْقِيَامَةِ شَفِيعًا لِأَصْحَابِهِ».',
      terms: [
        KeyTerm('شفيعاً لأصحابه', 'يدافع ويتشفع يوم القيامة لمن يقرأ القرآن ويعمل به ويلتزم أحكامه.'),
        KeyTerm('أصحابه', 'الملازمون لتلاوته وتدبّره والعمل بما فيه من هداية وأخلاق.'),
      ],
      summaryPoints: [
        'القرآن الكريم كتاب هداية ونور، وقراءته عبادة عظيمة تقرّب المسلم من الله تعالى.',
        'يأتي القرآن يوم القيامة شفيعاً لصاحبه الذي يحافظ على تلاوته والعمل بأوامره.',
        'القرآن يطهّر النفس، يُهذّب الأخلاق، ويكون دستوراً ينظم حياة المسلم.',
      ],
      questions: [
        QaItem(
          'س: كيف يكون القرآن الكريم شفيعاً لصاحبه يوم القيامة؟',
          'بأن يقرأه المسلم ويتدبّر معانيه ويعمل بأحكامه ويبتعد عما نهى عنه، فيشفع له عند الله يوم القيامة.',
        ),
      ],
    ),
    PageSummary(
      pageNumber: 25,
      unitLabel: 'الوحدة الثانية',
      sectionType: 'الحديث الشريف',
      title: 'الحديث الشريف: من سنّ في الإسلام سنّة حسنة',
      mainText:
          'قال رسول الله (صلى الله عليه وآله وسلم): «مَنْ سَنَّ فِي الْإِسْلَامِ سُنَّةً حَسَنَةً فَلَهُ أَجْرُهَا وَأَجْرُ مَنْ عَمِلَ بِهَا بَعْدَهُ مِنْ غَيْرِ أَنْ يَنْقُصَ مِنْ أُجُورِهِمْ شَيْءٌ، وَمَنْ سَنَّ فِي الْإِسْلَامِ سُنَّةً سَيِّئَةً كَانَ عَلَيْهِ وِزْرُهَا وَوِزْرُ مَنْ عَمِلَ بِهَا مِنْ بَعْدِهِ مِنْ غَيْرِ أَنْ يَنْقُصَ مِنْ أَوْزَارِهِمْ شَيْءٌ».',
      terms: [
        KeyTerm('سنّ سنّة حسنة', 'ابتدأ أو دعا إلى عمل خير وهدى وصلاح فاقتدى به الناس من بعده.'),
        KeyTerm('سنّ سنّة سيئة', 'دعا إلى باطل أو ضرر أو فساد فتبعه غيره في عمله السيئ.'),
        KeyTerm('وزرها', 'إثمها وعقابها.'),
      ],
      summaryPoints: [
        'يحث الحديث على المبادرة إلى أعمال الخير ونشر العلم والمنفعة؛ فالداعي إلى الخير له أجر عمله وأجر من عمل به من دون أن ينقص من أجور العاملين شيء.',
        'يحذّر الحديث من الدعوة إلى الشر والبدع الضارة والمنكرات؛ لأن صاحبها يتحمّل إثمه وإثم من اتبعه.',
        'يُحمّل الإسلام أصحاب التأثير والقادة والمفكرين مسؤولية كبيرة أمام الله والناس.',
      ],
      questions: [
        QaItem(
          'س: ما جزاء من سنّ سنّة حسنة، وما عاقبة من سنّ سنّة سيئة؟',
          'من سنّ سنّة حسنة له أجرها وأجر من عمل بها بعده من غير نقص في أجورهم، ومن سنّ سنّة سيئة فعليه وزرها ووزر من عمل بها بعده من غير نقص في أوزارهم.',
        ),
      ],
    ),
    PageSummary(
      pageNumber: 31,
      unitLabel: 'الوحدة الثانية',
      sectionType: 'الحديث الشريف',
      title: 'الحديث الشريف: عدم تحقير المعروف وطلاقة الوجه',
      mainText:
          'قال رسول الله (صلى الله عليه وآله وسلم): «لَا تَحْقِرَنَّ مِنَ الْمَعْرُوفِ شَيْئًا وَلَوْ أَنْ تَلْقَى أَخَاكَ بِوَجْهٍ طَلِيقٍ».',
      terms: [
        KeyTerm('لا تحقرنّ من المعروف شيئاً', 'لا تستصغر أو تحتقر أي عمل خير مهما بدا بسيطاً أو قليلاً.'),
        KeyTerm('وجه طليق', 'وجه بشوش مبتسم منبسط بالترحيب والمودة عند لقاء الناس.'),
      ],
      summaryPoints: [
        'لا يوجد عمل خير صغير في ميزان الله؛ فابتسامتك وكلمة طيبة وإماطة أذى أعمال تُثقل ميزان الحسنات.',
        'مقابلة الناس بوجه بشوش تنشر المحبة والمودة وتزيل الجفاء بين أفراد المجتمع.',
        'العبادة في الإسلام لا تقتصر على الشعائر فقط بل تشمل حسن الخلق والمعاملة الطيبة.',
      ],
      questions: [
        QaItem(
          'س: لماذا نهانا النبي (صلى الله عليه وآله وسلم) عن تحقير أي معروف؟',
          'لأن الأعمال الصالحة تتراكم وتُجازى عند الله، وقد يكون عمل بسيط كالابتسامة أو الكلمة الطيبة سبباً في رضا الله ومحبة الناس.',
        ),
      ],
    ),
    PageSummary(
      pageNumber: 43,
      unitLabel: 'الوحدة الثالثة',
      sectionType: 'الحديث الشريف',
      title: 'الحديث الشريف: أداء الأمانة وعدم خيانة من خانك',
      mainText:
          'قال رسول الله (صلى الله عليه وآله وسلم): «أَدِّ الْأَمَانَةَ إِلَى مَنِ ائْتَمَنَكَ، وَلَا تَخُنْ مَنْ خَانَكَ».',
      terms: [
        KeyTerm('أدّ الأمانة', 'ردّ الحقوق والودائع والأسرار والمسؤوليات إلى أصحابها كاملة.'),
        KeyTerm('ولا تخن من خانك', 'لا تقابل الخيانة أو الغدر بخيانة مثلها بل التزم بالأمانة والخلق الرفيع.'),
      ],
      summaryPoints: [
        'الأمانة تشمل حفظ الأموال والأسرار وأداء الواجبات والمسؤوليات بإخلاص.',
        'يُعلّمنا الحديث سموّ الأخلاق؛ فلا نردّ الخيانة بالخيانة بل نبقى أمناء حفظاً لديننا ومروءتنا.',
        'خيانة الأمانة صفة ذميمة تجلب الخزي والندامة في الدنيا والآخرة.',
      ],
      questions: [
        QaItem(
          'س: ماذا يرشدنا إليه قوله (صلى الله عليه وآله وسلم): «ولا تخن من خانك»؟',
          'يرشدنا إلى عدم مقابلة الغدر أو الخيانة بمثلهما، بل الثبات على الأمانة والصدق لأن المسلم يُمثّل خلق الإسلام لا ردّ الفعل السيئ.',
        ),
      ],
    ),

    // صفحات العقيدة والعبادات والسيرة والتهذيب
    PageSummary(
      pageNumber: 28,
      unitLabel: 'الوحدة الثانية',
      sectionType: 'العقيدة والعبادات',
      title: 'العبادة وأنواعها وثمارها في حياة المسلم',
      mainText:
          'قال تعالى: ﴿يَا أَيُّهَا النَّاسُ اعْبُدُوا رَبَّكُمُ الَّذِي خَلَقَكُمْ وَالَّذِينَ مِن قَبْلِكُمْ لَعَلَّكُمْ تَتَّقُونَ﴾.',
      terms: [
        KeyTerm('العبادة', 'اسم جامع لكل ما يحبه الله ويرضاه من الأقوال والأعمال الظاهرة والباطنة.'),
        KeyTerm('التقوى', 'مراقبة الله في السر والعلن وامتثال أوامره واجتناب نواهيه.'),
      ],
      summaryPoints: [
        'العبادة تشمل العبادات القولية (كالذكر والدعاء والقرآن) والبدنية (كالصلاة والصوم) والمالية (كالزكاة والصدقة) والأخلاقية.',
        'من ثمار العبادة: صلاح النفس وتهذيبها، السعادة والرضا والطمأنينة، والجزاء الحسن يوم القيامة.',
        'لا تُقبل العبادة الظاهرة إذا اقترنت بإيذاء الناس أو الظلم والمنكر.',
      ],
      questions: [
        QaItem(
          'س: عرّف العبادة واذكر نوعين من أنواعها.',
          'العبادة: اسم جامع لكل ما يحبه الله ويرضاه من الأقوال والأعمال الظاهرة والباطنة. ومن أنواعها: عبادات قولية (كالدعاء والذكر) وعبادات فعلية/بدنية (كالصلاة والصوم).',
        ),
      ],
    ),
    PageSummary(
      pageNumber: 36,
      unitLabel: 'الوحدة الثالثة',
      sectionType: 'السيرة والتهذيب',
      title: 'أخلاق النبي محمد (صلى الله عليه وآله وسلم)',
      mainText:
          'قال تعالى: ﴿وَإِنَّكَ لَعَلَىٰ خُلُقٍ عَظِيمٍ﴾.',
      terms: [
        KeyTerm('الصدق والأمانة', 'كان النبي (ص) أصدق الناس وأعظمهم أمانة حتى لُقّب بالصادق الأمين.'),
        KeyTerm('الرحمة والتواضع', 'كان رحيماً بالضعفاء واليتامى والفقراء، متواضعاً يخدم أهله ويجالس الناس.'),
      ],
      summaryPoints: [
        'اتّصف النبي محمد (صلى الله عليه وآله وسلم) بالصدق والأمانة والشجاعة والعدل والرحمة والتواضع.',
        'لم يكن يهاب أحداً في قول الحق والوقوف بوجه الظلم.',
        'الاقتداء بأخلاق النبي (ص) هو طريق صلاح الفرد والمجتمع.',
      ],
      questions: [
        QaItem(
          'س: اذكر أربعاً من صفات النبي محمد (صلى الله عليه وآله وسلم) الأخلاقية.',
          'الصدق، الأمانة، الشجاعة، والرحمة والتواضع.',
        ),
      ],
    ),
    PageSummary(
      pageNumber: 46,
      unitLabel: 'الوحدة الرابعة',
      sectionType: 'القرآن الكريم',
      title: 'سورة البروج — الآيات (1 – 7) وأصحاب الأخدود',
      mainText:
          'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ ﴿وَالسَّمَاءِ ذَاتِ الْبُرُوجِ * وَالْيَوْمِ الْمَوْعُودِ * وَشَاهِدٍ وَمَشْهُودٍ * قُتِلَ أَصْحَابُ الْأُخْدُودِ * النَّارِ ذَاتِ الْوَقُودِ * إِذْ هُمْ عَلَيْهَا قُعُودٌ * وَهُمْ عَلَىٰ مَا يَفْعَلُونَ بِالْمُؤْمِنِينَ شُهُودٌ﴾.',
      terms: [
        KeyTerm('البروج', 'منازل الشمس والقمر والكواكب العظام في السماء.'),
        KeyTerm('الأخدود', 'الشق العظيم في الأرض الذي أُوقدت فيه النار لتعذيب المؤمنين.'),
        KeyTerm('ذات الوقود', 'المشتعلة بالوقود الكثير المستمر.'),
      ],
      summaryPoints: [
        'يُقسم الله تعالى بالسماء ذات البروج وباليوم الموعود (يوم القيامة) وبالشاهد والمشهود.',
        'تُبيّن الآيات جريمة أصحاب الأخدود الذين عذّبوا المؤمنين بالنار لفتنتهم عن دينهم.',
        'الثبات على العقيدة والإيمان أعظم من الدنيا وما فيها، وعاقبة الظالمين وخيمة.',
      ],
      questions: [
        QaItem(
          'س: ما المقصود بـ«الأخدود» في سورة البروج؟',
          'هو الشق أو الخندق العظيم الذي حفره الكفار في الأرض وأوقدوا فيه النار لإحراق المؤمنين الذين ثبتوا على إيمانهم.',
        ),
      ],
    ),
  ];
}

class IslamiyaFirstGradeApp extends StatelessWidget {
  const IslamiyaFirstGradeApp({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryGreen = Color(0xFF0E7A46);
    const darkGreen = Color(0xFF084C2B);
    const softGreenBg = Color(0xFFF3FAF6);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ملخص صفحة صفحة - الإسلامية الأول المتوسط',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryGreen,
          primary: primaryGreen,
          secondary: darkGreen,
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: softGreenBg,
        appBarTheme: const AppBarTheme(
          backgroundColor: primaryGreen,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
      ),
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: const PageByPageHomeScreen(),
    );
  }
}

class PageByPageHomeScreen extends StatefulWidget {
  const PageByPageHomeScreen({super.key});

  @override
  State<PageByPageHomeScreen> createState() => _PageByPageHomeScreenState();
}

class _PageByPageHomeScreenState extends State<PageByPageHomeScreen> {
  static const List<String> _sections = [
    'الكل',
    'القرآن الكريم',
    'الحديث الشريف',
    'العقيدة والعبادات',
    'السيرة والتهذيب',
  ];

  String _selectedSection = 'الكل';
  String _searchQuery = '';
  Set<int> _readPageNumbers = {};
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadReadPages();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadReadPages() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList('islamiya_pages_done_v2') ?? [];
    if (!mounted) return;
    setState(() {
      _readPageNumbers = raw.map((e) => int.tryParse(e) ?? -1).where((n) => n > 0).toSet();
    });
  }

  Future<void> _togglePageDone(int pageNumber) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if (_readPageNumbers.contains(pageNumber)) {
        _readPageNumbers.remove(pageNumber);
      } else {
        _readPageNumbers.add(pageNumber);
      }
    });
    await prefs.setStringList(
      'islamiya_pages_done_v2',
      _readPageNumbers.map((e) => e.toString()).toList(),
    );
  }

  List<PageSummary> get _filteredPages {
    return IslamiyaPagesData.pages.where((p) {
      if (_selectedSection != 'الكل' && p.sectionType != _selectedSection) {
        return false;
      }
      if (_searchQuery.trim().isNotEmpty) {
        final q = _searchQuery.trim();
        final matchPage = 'صفحة ${p.pageNumber}'.contains(q) || '${p.pageNumber}' == q;
        final matchTitle = p.title.contains(q);
        final matchText = p.mainText.contains(q);
        final matchPoints = p.summaryPoints.any((s) => s.contains(q));
        final matchTerms = p.terms.any((t) => t.word.contains(q) || t.meaning.contains(q));
        return matchPage || matchTitle || matchText || matchPoints || matchTerms;
      }
      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final pages = _filteredPages;
    final totalCount = IslamiyaPagesData.pages.length;
    final doneCount = _readPageNumbers.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ملخص الإسلامية صفحة صفحة • الأول المتوسط',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
        ),
        actions: [
          IconButton(
            tooltip: 'مراجعة الأحاديث الشريفة المقررة',
            icon: const Icon(Icons.format_quote_rounded, color: Colors.white),
            onPressed: () {
              setState(() => _selectedSection = 'الحديث الشريف');
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            decoration: const BoxDecoration(
              color: Color(0xFF0E7A46),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(22)),
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'ملخص منظم صفحة بصفحة مع الأحاديث الصحيحة',
                        style: TextStyle(
                          color: Color(0xFF084C2B),
                          fontWeight: FontWeight.w900,
                          fontSize: 12.5,
                        ),
                      ),
                      Text(
                        '$doneCount/$totalCount صفحات',
                        style: const TextStyle(
                          color: Color(0xFF0E7A46),
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _searchCtrl,
                  onChanged: (v) => setState(() => _searchQuery = v),
                  style: const TextStyle(color: Color(0xFF084C2B)),
                  decoration: InputDecoration(
                    hintText: 'ابحث برقم الصفحة، السورة، الحديث، أو المعنى...',
                    hintStyle: const TextStyle(color: Colors.black54, fontSize: 13),
                    prefixIcon: const Icon(Icons.search, color: Color(0xFF0E7A46)),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear, color: Color(0xFF0E7A46)),
                            onPressed: () {
                              _searchCtrl.clear();
                              setState(() => _searchQuery = '');
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 50,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              itemCount: _sections.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, idx) {
                final sec = _sections[idx];
                final active = _selectedSection == sec;
                return ChoiceChip(
                  label: Text(sec),
                  selected: active,
                  selectedColor: const Color(0xFF0E7A46),
                  backgroundColor: Colors.white,
                  side: BorderSide(
                    color: active ? const Color(0xFF0E7A46) : const Color(0xFFB7E4C7),
                  ),
                  labelStyle: TextStyle(
                    color: active ? Colors.white : const Color(0xFF084C2B),
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                  onSelected: (_) => setState(() => _selectedSection = sec),
                );
              },
            ),
          ),
          Expanded(
            child: pages.isEmpty
                ? const Center(
                    child: Text(
                      'لا توجد صفحات مطابقة للبحث.',
                      style: TextStyle(color: Color(0xFF084C2B), fontWeight: FontWeight.bold),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(14, 4, 14, 18),
                    itemCount: pages.length,
                    itemBuilder: (context, index) {
                      final page = pages[index];
                      final isDone = _readPageNumbers.contains(page.pageNumber);

                      return Card(
                        color: Colors.white,
                        elevation: 1.5,
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                          side: BorderSide(
                            color: isDone
                                ? const Color(0xFF0E7A46)
                                : const Color(0xFFD1EFE0),
                            width: isDone ? 1.6 : 1,
                          ),
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(18),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => SinglePageSummaryScreen(
                                  pages: IslamiyaPagesData.pages,
                                  initialIndex: IslamiyaPagesData.pages.indexOf(page),
                                  readPageNumbers: _readPageNumbers,
                                  onTogglePageDone: _togglePageDone,
                                ),
                              ),
                            ).then((_) => setState(() {}));
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Row(
                              children: [
                                Container(
                                  width: 56,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    color: isDone
                                        ? const Color(0xFF0E7A46)
                                        : const Color(0xFFE6F6EE),
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'صفحة',
                                        style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                          color: isDone ? Colors.white70 : const Color(0xFF0E7A46),
                                        ),
                                      ),
                                      Text(
                                        '${page.pageNumber}',
                                        style: TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.w900,
                                          color: isDone ? Colors.white : const Color(0xFF084C2B),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${page.unitLabel} • ${page.sectionType}',
                                        style: const TextStyle(
                                          color: Color(0xFF0E7A46),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 11.5,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        page.title,
                                        style: const TextStyle(
                                          color: Color(0xFF073B22),
                                          fontWeight: FontWeight.w900,
                                          fontSize: 14,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        page.summaryPoints.first,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Colors.black54,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  size: 16,
                                  color: Color(0xFF0E7A46),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class SinglePageSummaryScreen extends StatefulWidget {
  final List<PageSummary> pages;
  final int initialIndex;
  final Set<int> readPageNumbers;
  final Future<void> Function(int pageNumber) onTogglePageDone;

  const SinglePageSummaryScreen({
    super.key,
    required this.pages,
    required this.initialIndex,
    required this.readPageNumbers,
    required this.onTogglePageDone,
  });

  @override
  State<SinglePageSummaryScreen> createState() => _SinglePageSummaryScreenState();
}

class _SinglePageSummaryScreenState extends State<SinglePageSummaryScreen> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    final page = widget.pages[_currentIndex];
    final isDone = widget.readPageNumbers.contains(page.pageNumber);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'صفحة ${page.pageNumber} • ${page.sectionType}',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        actions: [
          IconButton(
            tooltip: isDone ? 'تمت قراءة الصفحة' : 'تحديد الصفحة كمقروءة',
            icon: Icon(
              isDone ? Icons.check_circle : Icons.radio_button_unchecked,
              color: Colors.white,
            ),
            onPressed: () async {
              await widget.onTogglePageDone(page.pageNumber);
              setState(() {});
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFB7E4C7)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${page.unitLabel} — صفحة رقم ${page.pageNumber}',
                  style: const TextStyle(
                    color: Color(0xFF0E7A46),
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  page.title,
                  style: const TextStyle(
                    color: Color(0xFF073B22),
                    fontWeight: FontWeight.w900,
                    fontSize: 17,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F7EF),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFF0E7A46), width: 1.3),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'النص المقرر في الصفحة',
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF084C2B),
                    fontSize: 13.5,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  page.mainText,
                  textAlign: TextAlign.justify,
                  style: const TextStyle(
                    color: Color(0xFF052E1A),
                    fontSize: 15,
                    height: 1.7,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _WhiteGreenBox(
            title: 'معاني الكلمات والمفردات',
            icon: Icons.menu_book_rounded,
            child: Column(
              children: page.terms.map((t) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5FBF8),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFD8F3E5)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0E7A46),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          t.word,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          t.meaning,
                          style: const TextStyle(
                            color: Color(0xFF084C2B),
                            fontSize: 13,
                            height: 1.45,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 14),
          _WhiteGreenBox(
            title: 'ملخص نقاط الصفحة',
            icon: Icons.summarize_rounded,
            child: Column(
              children: page.summaryPoints.map((pt) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 6),
                        child: Icon(Icons.circle, size: 7, color: Color(0xFF0E7A46)),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          pt,
                          style: const TextStyle(
                            color: Color(0xFF073B22),
                            fontSize: 13.5,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 14),
          _WhiteGreenBox(
            title: 'سؤال وجواب للصفحة',
            icon: Icons.help_outline_rounded,
            child: Column(
              children: page.questions.map((qa) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      qa.question,
                      style: const TextStyle(
                        color: Color(0xFF0E7A46),
                        fontWeight: FontWeight.w900,
                        fontSize: 13.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'الجواب: ${qa.answer}',
                      style: const TextStyle(
                        color: Color(0xFF073B22),
                        fontSize: 13.2,
                        height: 1.5,
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _currentIndex > 0
                      ? () => setState(() => _currentIndex--)
                      : null,
                  icon: const Icon(Icons.arrow_right_alt_rounded),
                  label: const Text('الصفحة السابقة'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.icon(
                  onPressed: _currentIndex + 1 < widget.pages.length
                      ? () => setState(() => _currentIndex++)
                      : null,
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: const Text('الصفحة التالية'),
                  style: FilledButton.styleFrom(backgroundColor: const Color(0xFF0E7A46)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WhiteGreenBox extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;

  const _WhiteGreenBox({
    required this.title,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFD1EFE0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(icon, color: const Color(0xFF0E7A46), size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF084C2B),
                  fontWeight: FontWeight.w900,
                  fontSize: 14.5,
                ),
              ),
            ],
          ),
          const Divider(height: 16, color: Color(0xFFE2F5EB)),
          child,
        ],
      ),
    );
  }
}
