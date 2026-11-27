import '../models/word_item.dart';

class ExamQuestion {
  final String id;
  final String grade;
  final String term;
  final String examType; // 'monthly' | 'midterm' | 'final'
  final String governorate; // مثال: 'القاهرة'، 'الجيزة'، 'الإسكندرية'، 'الدقهلية'
  final String questionText;
  final List<String> choices;
  final int correctIndex;
  final String explanation;

  const ExamQuestion({
    required this.id,
    required this.grade,
    required this.term,
    required this.examType,
    required this.governorate,
    required this.questionText,
    required this.choices,
    required this.correctIndex,
    required this.explanation,
  });
}

// الهيكل: الصف -> الترم -> المادة -> قائمة الكلمات
final Map<String, Map<String, Map<String, List<WordItem>>>> egyptCurriculum = {
  'الصف الأول الابتدائي': {
    'الترم الأول': {
      'English (Connect 1)': const [
        WordItem(
          id: 'g1_t1_en_1',
          word: 'HELLO',
          plainWord: 'HELLO',
          translation: 'مرحباً',
          hint: 'Greeting when you meet someone',
          emoji: '👋',
          missingIndex: 1,
          options: ['E', 'A', 'I', 'O'],
          category: 'Greetings',
          language: 'en',
          unit: 'Term 1',
        ),
        WordItem(
          id: 'g1_t1_en_2',
          word: 'PENCIL',
          plainWord: 'PENCIL',
          translation: 'قلم رصاص',
          hint: 'Used for writing and drawing',
          emoji: '✏️',
          missingIndex: 2,
          options: ['N', 'M', 'R', 'L'],
          category: 'School Tools',
          language: 'en',
          unit: 'Term 1',
        ),
        WordItem(
          id: 'g1_t1_en_3',
          word: 'APPLE',
          plainWord: 'APPLE',
          translation: 'تفاحة',
          hint: 'Red or green healthy fruit',
          emoji: '🍎',
          missingIndex: 0,
          options: ['A', 'E', 'O', 'U'],
          category: 'Food',
          language: 'en',
          unit: 'Term 1',
        ),
        WordItem(
          id: 'g1_t1_en_4',
          word: 'FATHER',
          plainWord: 'FATHER',
          translation: 'أب',
          hint: 'Male parent in the family',
          emoji: '👨',
          missingIndex: 2,
          options: ['T', 'D', 'R', 'S'],
          category: 'Family',
          language: 'en',
          unit: 'Term 1',
        ),
      ],
    },
    'الترم الثاني': {
      'English (Connect 1)': const [
        WordItem(
          id: 'g1_t2_en_1',
          word: 'SISTER',
          plainWord: 'SISTER',
          translation: 'أخت',
          hint: 'Female sibling in the family',
          emoji: '👧',
          missingIndex: 1,
          options: ['I', 'E', 'A', 'O'],
          category: 'Family',
          language: 'en',
          unit: 'Term 2',
        ),
        WordItem(
          id: 'g1_t2_en_2',
          word: 'YELLOW',
          plainWord: 'YELLOW',
          translation: 'أصفر',
          hint: 'Bright color like the sun',
          emoji: '🟡',
          missingIndex: 3,
          options: ['L', 'R', 'N', 'T'],
          category: 'Colors',
          language: 'en',
          unit: 'Term 2',
        ),
        WordItem(
          id: 'g1_t2_en_3',
          word: 'WATER',
          plainWord: 'WATER',
          translation: 'ماء',
          hint: 'We drink it every day',
          emoji: '💧',
          missingIndex: 1,
          options: ['A', 'E', 'O', 'I'],
          category: 'Nature',
          language: 'en',
          unit: 'Term 2',
        ),
        WordItem(
          id: 'g1_t2_en_4',
          word: 'RABBIT',
          plainWord: 'RABBIT',
          translation: 'أرنب',
          hint: 'Fast animal with long ears',
          emoji: '🐇',
          missingIndex: 2,
          options: ['B', 'P', 'D', 'T'],
          category: 'Animals',
          language: 'en',
          unit: 'Term 2',
        ),
      ],
    },
  },
  'الصف الثاني الابتدائي': {
    'الترم الأول': {
      'English (Connect 2)': const [
        WordItem(
          id: 'g2_t1_en_1',
          word: 'FAMILY',
          plainWord: 'FAMILY',
          translation: 'عائلة',
          hint: 'People who love and live together',
          emoji: '👨‍👩‍👧‍👦',
          missingIndex: 2,
          options: ['M', 'N', 'L', 'A'],
          category: 'Family',
          language: 'en',
          unit: 'Term 1',
        ),
        WordItem(
          id: 'g2_t1_en_2',
          word: 'GRANDPA',
          plainWord: 'GRANDPA',
          translation: 'جد',
          hint: 'Your father or mother\'s father',
          emoji: '👴',
          missingIndex: 4,
          options: ['P', 'B', 'D', 'T'],
          category: 'Family',
          language: 'en',
          unit: 'Term 1',
        ),
      ],
      'اللغة العربية': const [
        WordItem(
          id: 'g2_t1_ar_1',
          word: 'مَدْرَسَة',
          plainWord: 'مدرسة',
          translation: 'School',
          hint: 'مكان نتعلم فيه ونلتقي بأصدقائنا',
          emoji: '🏫',
          missingIndex: 2,
          options: ['ر', 'د', 'ز', 'ل'],
          category: 'المدرسة',
          language: 'ar',
          unit: 'الترم الأول',
        ),
      ],
    },
    'الترم الثاني': {
      'English (Connect 2)': const [
        WordItem(
          id: 'g2_t2_en_1',
          word: 'GLASSES',
          plainWord: 'GLASSES',
          translation: 'نظارة',
          hint: 'Worn on eyes to see clearly',
          emoji: '👓',
          missingIndex: 3,
          options: ['S', 'Z', 'C', 'X'],
          category: 'Objects',
          language: 'en',
          unit: 'Term 2',
        ),
      ],
      'اللغة العربية': const [
        WordItem(
          id: 'g2_t2_ar_1',
          word: 'نَظَافَة',
          plainWord: 'نظافة',
          translation: 'Cleanliness',
          hint: 'الاهتمام بنظافة الجسم والبيئة',
          emoji: '🧼',
          missingIndex: 2,
          options: ['ا', 'و', 'ي', 'ه'],
          category: 'الصحة',
          language: 'ar',
          unit: 'الترم الثاني',
        ),
      ],
    },
  },
  'الصف الرابع الابتدائي': {
    'الترم الأول': {
      'English (Connect 4)': const [
        WordItem(
          id: 'g4_t1_en_1',
          word: 'DIGESTIVE',
          plainWord: 'DIGESTIVE',
          translation: 'الجهاز الهضمي',
          hint: 'System that digests food in the body',
          emoji: '🥗',
          missingIndex: 3,
          options: ['E', 'A', 'I', 'O'],
          category: 'Science',
          language: 'en',
          unit: 'Term 1',
        ),
        WordItem(
          id: 'g4_t1_en_2',
          word: 'RESPIRATORY',
          plainWord: 'RESPIRATORY',
          translation: 'الجهاز التنفسي',
          hint: 'System that helps us breathe air',
          emoji: '🫁',
          missingIndex: 4,
          options: ['I', 'E', 'A', 'U'],
          category: 'Science',
          language: 'en',
          unit: 'Term 1',
        ),
        WordItem(
          id: 'g4_t1_en_3',
          word: 'WATERMELON',
          plainWord: 'WATERMELON',
          translation: 'بطيخ',
          hint: 'Big green fruit with sweet red inside',
          emoji: '🍉',
          missingIndex: 5,
          options: ['M', 'N', 'W', 'L'],
          category: 'Food',
          language: 'en',
          unit: 'Term 1',
        ),
        WordItem(
          id: 'g4_t1_en_4',
          word: 'ECOSYSTEM',
          plainWord: 'ECOSYSTEM',
          translation: 'نظام بيئي',
          hint: 'Living things and environment together',
          emoji: '🌿',
          missingIndex: 3,
          options: ['S', 'C', 'Z', 'T'],
          category: 'Nature',
          language: 'en',
          unit: 'Term 1',
        ),
      ],
    },
    'الترم الثاني': {
      'English (Connect 4)': const [
        WordItem(
          id: 'g4_t2_en_1',
          word: 'ELECTRICITY',
          plainWord: 'ELECTRICITY',
          translation: 'كهرباء',
          hint: 'Energy that lights lamps and runs devices',
          emoji: '⚡',
          missingIndex: 6,
          options: ['I', 'E', 'A', 'O'],
          category: 'Energy',
          language: 'en',
          unit: 'Term 2',
        ),
        WordItem(
          id: 'g4_t2_en_2',
          word: 'AGRICULTURE',
          plainWord: 'AGRICULTURE',
          translation: 'زراعة',
          hint: 'Farming and growing crops on land',
          emoji: '🌾',
          missingIndex: 4,
          options: ['I', 'E', 'A', 'U'],
          category: 'Farming',
          language: 'en',
          unit: 'Term 2',
        ),
        WordItem(
          id: 'g4_t2_en_3',
          word: 'TOURISM',
          plainWord: 'TOURISM',
          translation: 'سياحة',
          hint: 'Traveling to visit interesting places',
          emoji: '🧳',
          missingIndex: 3,
          options: ['R', 'N', 'M', 'L'],
          category: 'Travel',
          language: 'en',
          unit: 'Term 2',
        ),
        WordItem(
          id: 'g4_t2_en_4',
          word: 'ENVIRONMENT',
          plainWord: 'ENVIRONMENT',
          translation: 'البيئة',
          hint: 'Everything around us in nature',
          emoji: '🌍',
          missingIndex: 5,
          options: ['N', 'M', 'R', 'T'],
          category: 'Nature',
          language: 'en',
          unit: 'Term 2',
        ),
      ],
    },
  },
};

const List<ExamQuestion> egyptGovernorateExams = [
  // اختبارات شهرية
  ExamQuestion(
    id: 'ex_m_1',
    grade: 'الصف الأول الابتدائي',
    term: 'الترم الأول',
    examType: 'monthly',
    governorate: 'القاهرة',
    questionText: 'What is "قلم رصاص" in English?',
    choices: ['Pencil', 'Apple', 'Father', 'Book'],
    correctIndex: 0,
    explanation: 'Pencil تعني قلم رصاص.',
  ),
  ExamQuestion(
    id: 'ex_m_2',
    grade: 'الصف الرابع الابتدائي',
    term: 'الترم الأول',
    examType: 'monthly',
    governorate: 'الجيزة',
    questionText: 'Which system helps us breathe air?',
    choices: ['Digestive', 'Respiratory', 'Tourism', 'Transport'],
    correctIndex: 1,
    explanation: 'Respiratory system هو الجهاز التنفسي المسؤول عن التنفس.',
  ),
  // اختبارات نصف العام
  ExamQuestion(
    id: 'ex_mid_1',
    grade: 'الصف الأول الابتدائي',
    term: 'الترم الأول',
    examType: 'midterm',
    governorate: 'الإسكندرية',
    questionText: 'Choose the correct greeting: "_____, how are you?"',
    choices: ['Hello', 'Water', 'Yellow', 'Rabbit'],
    correctIndex: 0,
    explanation: 'Hello تُستخدم للتحية والترحيب.',
  ),
  ExamQuestion(
    id: 'ex_mid_2',
    grade: 'الصف الرابع الابتدائي',
    term: 'الترم الأول',
    examType: 'midterm',
    governorate: 'الدقهلية',
    questionText: 'An _____ includes living and non-living things together.',
    choices: ['ecosystem', 'airport', 'glasses', 'pencil'],
    correctIndex: 0,
    explanation: 'Ecosystem تعني نظام بيئي.',
  ),
  // اختبارات آخر العام
  ExamQuestion(
    id: 'ex_fin_1',
    grade: 'الصف الأول الابتدائي',
    term: 'الترم الثاني',
    examType: 'final',
    governorate: 'القاهرة',
    questionText: 'What color is the sun in English?',
    choices: ['Yellow', 'Water', 'Sister', 'Apple'],
    correctIndex: 0,
    explanation: 'Yellow تعني أصفر.',
  ),
  ExamQuestion(
    id: 'ex_fin_2',
    grade: 'الصف الرابع الابتدائي',
    term: 'الترم الثاني',
    examType: 'final',
    governorate: 'الإسكندرية',
    questionText: '_____ is farming and growing crops on land.',
    choices: ['Tourism', 'Agriculture', 'Glasses', 'Morning'],
    correctIndex: 1,
    explanation: 'Agriculture تعني الزراعة.',
  ),
];

class CurriculumData {
  static List<String> get grades => egyptCurriculum.keys.toList();

  static List<String> get terms => const ['الترم الأول', 'الترم الثاني'];

  static List<String> get governorates => const [
        'الكل',
        'القاهرة',
        'الجيزة',
        'الإسكندرية',
        'الدقهلية',
      ];

  static List<String> subjectsFor({
    required String grade,
    required String term,
  }) {
    return egyptCurriculum[grade]?[term]?.keys.toList() ?? const [];
  }

  static List<WordItem> wordsFor({
    required String grade,
    required String term,
    required String subject,
  }) {
    return egyptCurriculum[grade]?[term]?[subject] ?? const [];
  }

  static List<ExamQuestion> getExams({
    required String grade,
    required String term,
    required String examType, // 'monthly' | 'midterm' | 'final'
    String governorate = 'الكل',
  }) {
    return egyptGovernorateExams.where((q) {
      final matchesGrade = q.grade == grade;
      final matchesTerm = q.term == term;
      final matchesType = q.examType == examType;
      final matchesGov = governorate == 'الكل' || q.governorate == governorate;
      return matchesGrade && matchesTerm && matchesType && matchesGov;
    }).toList();
  }

  static List<WordItem> get arabicGrade1 => wordsFor(
        grade: 'الصف الثاني الابتدائي',
        term: 'الترم الأول',
        subject: 'اللغة العربية',
      );

  static List<WordItem> get englishGrade1 => wordsFor(
        grade: 'الصف الأول الابتدائي',
        term: 'الترم الأول',
        subject: 'English (Connect 1)',
      );

  static List<String> getUnitsForLanguage(String lang) {
    return lang == 'ar'
        ? ['الترم الأول', 'الترم الثاني']
        : ['Term 1', 'Term 2'];
  }

  static List<WordItem> getWordsByUnit(
    String language,
    String unit, {
    String grade = 'الصف الأول الابتدائي',
  }) {
    final isEnglish = language.toLowerCase().startsWith('en');
    final normalizedTerm = (unit == 'الترم الثاني' || unit == 'Term 2')
        ? 'الترم الثاني'
        : 'الترم الأول';

    final availableSubjects = subjectsFor(grade: grade, term: normalizedTerm);
    final subject = isEnglish
        ? availableSubjects.firstWhere(
            (s) => s.toLowerCase().contains('english'),
            orElse: () => grade == 'الصف الرابع الابتدائي'
                ? 'English (Connect 4)'
                : 'English (Connect 1)',
          )
        : availableSubjects.firstWhere(
            (s) => !s.toLowerCase().contains('english'),
            orElse: () => 'اللغة العربية',
          );

    return wordsFor(
      grade: grade,
      term: normalizedTerm,
      subject: subject,
    );
  }
}