import '../models/word_item.dart';

class CurriculumData {
  // =================== الصف الأول الابتدائي - لغة عربية ===================
  static const List<WordItem> arabicGrade1 = [
    // الوحدة 1: عائلتي وبيتي
    WordItem(
      id: 'ar_fam_1',
      word: 'أَبِي',
      plainWord: 'ابي',
      translation: 'My Father',
      hint: 'السند والقدوة في بيتنا',
      emoji: '👨‍🦰',
      missingIndex: 1, // ب
      options: ['ب', 'ت', 'ث', 'ن'],
      category: 'عائلتي وبيتي',
      language: 'ar',
      unit: 'المحور الأول: أسرتي',
    ),
    WordItem(
      id: 'ar_fam_2',
      word: 'أُمِّي',
      plainWord: 'امي',
      translation: 'My Mother',
      hint: 'منبع الحنان والرعاية',
      emoji: '👩',
      missingIndex: 1, // م
      options: ['م', 'ل', 'ك', 'ع'],
      category: 'عائلتي وبيتي',
      language: 'ar',
      unit: 'المحور الأول: أسرتي',
    ),
    WordItem(
      id: 'ar_fam_3',
      word: 'أَخِي',
      plainWord: 'اخي',
      translation: 'My Brother',
      hint: 'صديقي وشقيقي في المنزل',
      emoji: '👦',
      missingIndex: 1, // خ
      options: ['خ', 'ج', 'ح', 'غ'],
      category: 'عائلتي وبيتي',
      language: 'ar',
      unit: 'المحور الأول: أسرتي',
    ),
    WordItem(
      id: 'ar_fam_4',
      word: 'أُخْتِي',
      plainWord: 'اختي',
      translation: 'My Sister',
      hint: 'شقيقتي وصديقتي المرحة',
      emoji: '👧',
      missingIndex: 2, // ت
      options: ['ت', 'ب', 'ي', 'ث'],
      category: 'عائلتي وبيتي',
      language: 'ar',
      unit: 'المحور الأول: أسرتي',
    ),
    WordItem(
      id: 'ar_fam_5',
      word: 'بَيْت',
      plainWord: 'بيت',
      translation: 'Home / House',
      hint: 'المكان الدافئ الذي نعيش فيه',
      emoji: '🏡',
      missingIndex: 1, // ي
      options: ['ي', 'ت', 'ب', 'س'],
      category: 'عائلتي وبيتي',
      language: 'ar',
      unit: 'المحور الأول: أسرتي',
    ),

    // الوحدة 2: الحيوانات والطيور
    WordItem(
      id: 'ar_ani_1',
      word: 'أَسَد',
      plainWord: 'اسد',
      translation: 'Lion',
      hint: 'ملك الغابة القوي',
      emoji: '🦁',
      missingIndex: 1, // س
      options: ['س', 'ش', 'ص', 'ض'],
      category: 'حيوانات الغابة',
      language: 'ar',
      unit: 'عالم الحيوان',
    ),
    WordItem(
      id: 'ar_ani_2',
      word: 'بَطَّة',
      plainWord: 'بطة',
      translation: 'Duck',
      hint: 'طائر لطيف يسبح في الماء ويقول واق واق',
      emoji: '🦆',
      missingIndex: 1, // ط
      options: ['ط', 'ظ', 'ت', 'د'],
      category: 'الطيور والمزرعة',
      language: 'ar',
      unit: 'عالم الحيوان',
    ),
    WordItem(
      id: 'ar_ani_3',
      word: 'فِيل',
      plainWord: 'فيل',
      translation: 'Elephant',
      hint: 'حيوان ضخم جداً له خرطوم طويل',
      emoji: '🐘',
      missingIndex: 1, // ي
      options: ['ي', 'و', 'ا', 'ل'],
      category: 'حيوانات الغابة',
      language: 'ar',
      unit: 'عالم الحيوان',
    ),
    WordItem(
      id: 'ar_ani_4',
      word: 'نَمِر',
      plainWord: 'نمر',
      translation: 'Tiger',
      hint: 'حيوان سريع ومخطط وجميل',
      emoji: '🐯',
      missingIndex: 1, // م
      options: ['م', 'ن', 'ب', 'ت'],
      category: 'حيوانات الغابة',
      language: 'ar',
      unit: 'عالم الحيوان',
    ),
    WordItem(
      id: 'ar_ani_5',
      word: 'سَمَكَة',
      plainWord: 'سمكة',
      translation: 'Fish',
      hint: 'كائن ملون يعيش ويعوم تحت البحر',
      emoji: '🐟',
      missingIndex: 1, // م
      options: ['م', 'ك', 'ه', 'و'],
      category: 'عالم البحار',
      language: 'ar',
      unit: 'عالم الحيوان',
    ),
    WordItem(
      id: 'ar_ani_6',
      word: 'حِصَان',
      plainWord: 'حصان',
      translation: 'Horse',
      hint: 'حيوان رشيق يجري بسرعة فائقة',
      emoji: '🐎',
      missingIndex: 1, // ص
      options: ['ص', 'س', 'ض', 'ط'],
      category: 'الطيور والمزرعة',
      language: 'ar',
      unit: 'عالم الحيوان',
    ),

    // الوحدة 3: الطبيعة والفواكه
    WordItem(
      id: 'ar_nat_1',
      word: 'شَمْس',
      plainWord: 'شمس',
      translation: 'Sun',
      hint: 'تنير الكون وتعطينا الدفء صباحاً',
      emoji: '☀️',
      missingIndex: 1, // م
      options: ['م', 'س', 'ش', 'ل'],
      category: 'الطبيعة',
      language: 'ar',
      unit: 'العالم من حولي',
    ),
    WordItem(
      id: 'ar_nat_2',
      word: 'قَمَر',
      plainWord: 'قمر',
      translation: 'Moon',
      hint: 'يضيء السماء ليلاً بنوره الفضي',
      emoji: '🌙',
      missingIndex: 1, // م
      options: ['م', 'ق', 'ر', 'ع'],
      category: 'الطبيعة',
      language: 'ar',
      unit: 'العالم من حولي',
    ),
    WordItem(
      id: 'ar_nat_3',
      word: 'مَوْز',
      plainWord: 'موز',
      translation: 'Banana',
      hint: 'فاكهة صفراء لذيذة يحبها القرد',
      emoji: '🍌',
      missingIndex: 1, // و
      options: ['و', 'ي', 'ا', 'ز'],
      category: 'الفواكه والأطعمة',
      language: 'ar',
      unit: 'العالم من حولي',
    ),
    WordItem(
      id: 'ar_nat_4',
      word: 'تُفَّاح',
      plainWord: 'تفاح',
      translation: 'Apple',
      hint: 'فاكهة صحية ولذيذة باللون الأحمر أو الأخضر',
      emoji: '🍎',
      missingIndex: 1, // ف
      options: ['ف', 'ق', 'ت', 'ح'],
      category: 'الفواكه والأطعمة',
      language: 'ar',
      unit: 'العالم من حولي',
    ),
    WordItem(
      id: 'ar_nat_5',
      word: 'قَلَم',
      plainWord: 'قلم',
      translation: 'Pen',
      hint: 'نكتب به في الكراسة ونتعلم في المدرسة',
      emoji: '✏️',
      missingIndex: 1, // ل
      options: ['ل', 'م', 'ق', 'د'],
      category: 'المدرسة والأدوات',
      language: 'ar',
      unit: 'أدواتي المدرسية',
    ),
  ];

  // =================== الصف الأول الابتدائي - لغة إنجليزية (Connect 1) ===================
  static const List<WordItem> englishGrade1 = [
    // Unit 1: Hello!
    WordItem(
      id: 'en_u1_1',
      word: 'Bag',
      plainWord: 'bag',
      translation: 'حقيبة مدرسية',
      hint: 'نحمل فيها كتبنا المدرسية',
      emoji: '🎒',
      missingIndex: 1, // a
      options: ['a', 'e', 'i', 'o'],
      category: 'School Bag',
      language: 'en',
      unit: 'Unit 1: Hello!',
    ),
    WordItem(
      id: 'en_u1_2',
      word: 'Book',
      plainWord: 'book',
      translation: 'كتاب',
      hint: 'نفتحه ونقرأ فيه ونتعلم منه',
      emoji: '📖',
      missingIndex: 1, // o
      options: ['o', 'u', 'e', 'a'],
      category: 'School Bag',
      language: 'en',
      unit: 'Unit 1: Hello!',
    ),
    WordItem(
      id: 'en_u1_3',
      word: 'Bee',
      plainWord: 'bee',
      translation: 'نحلة نشيطة',
      hint: 'The Busy Bee! تطير وتصنع العسل',
      emoji: '🐝',
      missingIndex: 1, // e
      options: ['e', 'a', 'o', 'i'],
      category: 'Insects',
      language: 'en',
      unit: 'Unit 1: Hello!',
    ),
    WordItem(
      id: 'en_u1_4',
      word: 'Blue',
      plainWord: 'blue',
      translation: 'اللون الأزرق',
      hint: 'لون البحر والسماء الصافية',
      emoji: '💙',
      missingIndex: 2, // u
      options: ['u', 'a', 'e', 'i'],
      category: 'Colors',
      language: 'en',
      unit: 'Unit 1: Hello!',
    ),

    // Unit 2: This is me! (Body Parts)
    WordItem(
      id: 'en_u2_1',
      word: 'Nose',
      plainWord: 'nose',
      translation: 'أنف',
      hint: 'نشم به الروائح الجميلة',
      emoji: '👃',
      missingIndex: 1, // o
      options: ['o', 'u', 'e', 'a'],
      category: 'My Body',
      language: 'en',
      unit: 'Unit 2: This is me!',
    ),
    WordItem(
      id: 'en_u2_2',
      word: 'Eye',
      plainWord: 'eye',
      translation: 'عين',
      hint: 'نرى بها كل الأشياء الجميلة من حولنا',
      emoji: '👁️',
      missingIndex: 1, // y
      options: ['y', 'e', 'i', 'w'],
      category: 'My Body',
      language: 'en',
      unit: 'Unit 2: This is me!',
    ),
    WordItem(
      id: 'en_u2_3',
      word: 'Ear',
      plainWord: 'ear',
      translation: 'أذن',
      hint: 'نسمع بها الأصوات والموسيقى',
      emoji: '👂',
      missingIndex: 1, // a
      options: ['a', 'e', 'o', 'u'],
      category: 'My Body',
      language: 'en',
      unit: 'Unit 2: This is me!',
    ),
    WordItem(
      id: 'en_u2_4',
      word: 'Hand',
      plainWord: 'hand',
      translation: 'يد',
      hint: 'نصفق بها ونغسلها بالماء والصابون',
      emoji: '✋',
      missingIndex: 1, // a
      options: ['a', 'e', 'o', 'u'],
      category: 'My Body',
      language: 'en',
      unit: 'Unit 2: This is me!',
    ),
    WordItem(
      id: 'en_u2_5',
      word: 'Mouth',
      plainWord: 'mouth',
      translation: 'فم',
      hint: 'نتكلم به ونأكل به الطعام اللذيذ',
      emoji: '👄',
      missingIndex: 2, // u
      options: ['u', 'w', 'a', 'o'],
      category: 'My Body',
      language: 'en',
      unit: 'Unit 2: This is me!',
    ),

    // Unit 3: My school bag
    WordItem(
      id: 'en_u3_1',
      word: 'Pen',
      plainWord: 'pen',
      translation: 'قلم جاف',
      hint: 'نكتب به في المدرسة',
      emoji: '🖊️',
      missingIndex: 1, // e
      options: ['e', 'a', 'i', 'o'],
      category: 'Classroom',
      language: 'en',
      unit: 'Unit 3: School Bag',
    ),
    WordItem(
      id: 'en_u3_2',
      word: 'Pencil',
      plainWord: 'pencil',
      translation: 'قلم رصاص',
      hint: 'نرسم به ونمحو الخطأ بالممحاة',
      emoji: '✏️',
      missingIndex: 3, // c
      options: ['c', 's', 'k', 't'],
      category: 'Classroom',
      language: 'en',
      unit: 'Unit 3: School Bag',
    ),
    WordItem(
      id: 'en_u3_3',
      word: 'Ruler',
      plainWord: 'ruler',
      translation: 'مسطرة',
      hint: 'نسطر بها خطوطاً مستقيمة',
      emoji: '📏',
      missingIndex: 1, // u
      options: ['u', 'o', 'e', 'a'],
      category: 'Classroom',
      language: 'en',
      unit: 'Unit 3: School Bag',
    ),

    // Unit 4: It\'s my birthday!
    WordItem(
      id: 'en_u4_1',
      word: 'Cake',
      plainWord: 'cake',
      translation: 'كعكة / تورتة',
      hint: 'كعكة عيد الميلاد اللذيذة',
      emoji: '🎂',
      missingIndex: 1, // a
      options: ['a', 'e', 'o', 'i'],
      category: 'Birthday',
      language: 'en',
      unit: 'Unit 4: Birthday!',
    ),
    WordItem(
      id: 'en_u4_2',
      word: 'Candle',
      plainWord: 'candle',
      translation: 'شمعة',
      hint: 'شمعة مضيئة فوق الكعكة ننفخها ونحتفل',
      emoji: '🕯️',
      missingIndex: 2, // n
      options: ['n', 'm', 'l', 'd'],
      category: 'Birthday',
      language: 'en',
      unit: 'Unit 4: Birthday!',
    ),
    WordItem(
      id: 'en_u4_3',
      word: 'Card',
      plainWord: 'card',
      translation: 'بطاقة معايدة',
      hint: 'نكتب فيها تهنئة لصديقنا',
      emoji: '💌',
      missingIndex: 1, // a
      options: ['a', 'o', 'e', 'u'],
      category: 'Birthday',
      language: 'en',
      unit: 'Unit 4: Birthday!',
    ),

    // Unit 5: With my family
    WordItem(
      id: 'en_u5_1',
      word: 'Father',
      plainWord: 'father',
      translation: 'أب',
      hint: 'Daddy / أبي الحبيب',
      emoji: '👨',
      missingIndex: 2, // t
      options: ['t', 'd', 'p', 'b'],
      category: 'Family',
      language: 'en',
      unit: 'Unit 5: My Family',
    ),
    WordItem(
      id: 'en_u5_2',
      word: 'Mother',
      plainWord: 'mother',
      translation: 'أم',
      hint: 'Mommy / أمي الحبيبة',
      emoji: '👩',
      missingIndex: 1, // o
      options: ['o', 'u', 'a', 'e'],
      category: 'Family',
      language: 'en',
      unit: 'Unit 5: My Family',
    ),
    WordItem(
      id: 'en_u5_3',
      word: 'Sister',
      plainWord: 'sister',
      translation: 'أخت',
      hint: 'أختي اللطيفة',
      emoji: '👧',
      missingIndex: 2, // s
      options: ['s', 'c', 'z', 't'],
      category: 'Family',
      language: 'en',
      unit: 'Unit 5: My Family',
    ),
  ];

  static List<WordItem> getWordsForLanguage(String language) {
    return language == 'ar' ? arabicGrade1 : englishGrade1;
  }

  static List<String> getUnitsForLanguage(String language) {
    final words = getWordsForLanguage(language);
    return words.map((w) => w.unit).toSet().toList();
  }

  static List<WordItem> getWordsByUnit(String language, String unit) {
    final words = getWordsForLanguage(language);
    return words.where((w) => w.unit == unit).toList();
  }
}
