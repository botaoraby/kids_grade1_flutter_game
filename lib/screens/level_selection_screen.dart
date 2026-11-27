import 'package:flutter/material.dart';
import '../data/curriculum_data.dart';
import '../services/auth_service.dart';
import '../theme/app_theme.dart';
import 'exam_screen.dart';
import 'game_flashcards.dart';
import 'game_missing_letters.dart';
import 'game_spelling_bee.dart';

class LevelSelectionScreen extends StatefulWidget {
  final String language; // 'ar' or 'en'
  final String subjectTitle;
  final String? grade;

  const LevelSelectionScreen({
    super.key,
    required this.language,
    required this.subjectTitle,
    this.grade,
  });

  @override
  State<LevelSelectionScreen> createState() => _LevelSelectionScreenState();
}

class _LevelSelectionScreenState extends State<LevelSelectionScreen> {
  String? _selectedUnit;
  late String _selectedGrade;

  bool get _isEnglish => widget.language.toLowerCase().startsWith('en');

  String _tr({required String ar, required String en}) => _isEnglish ? en : ar;

  @override
  void initState() {
    super.initState();
    final availableGrades = CurriculumData.grades;
    final defaultGrade = availableGrades.contains('الصف الأول الابتدائي')
        ? 'الصف الأول الابتدائي'
        : (availableGrades.isNotEmpty
            ? availableGrades.first
            : 'الصف الثاني الابتدائي');
    _selectedGrade = widget.grade ?? defaultGrade;
    _loadSavedGradeIfNeeded();
  }

  Future<void> _loadSavedGradeIfNeeded() async {
    if (widget.grade != null) return;
    try {
      final saved = await AuthService().getSavedGrade();
      if (!mounted || saved == null || saved.isEmpty) return;
      if (CurriculumData.grades.contains(saved)) {
        setState(() => _selectedGrade = saved);
      }
    } catch (_) {
      // Keep default grade if AuthService has no saved grade yet
    }
  }

  String get _currentTerm {
    return (_selectedUnit == 'الترم الثاني' || _selectedUnit == 'Term 2')
        ? 'الترم الثاني'
        : 'الترم الأول';
  }

  @override
  Widget build(BuildContext context) {
    final units = CurriculumData.getUnitsForLanguage(widget.language);
    final allWords = CurriculumData.getWordsByUnit(
      widget.language,
      'الترم الأول',
      grade: _selectedGrade,
    );

    final filteredWords = _selectedUnit == null
        ? allWords
        : CurriculumData.getWordsByUnit(
            widget.language,
            _selectedUnit!,
            grade: _selectedGrade,
          );

    return Directionality(
      textDirection: _isEnglish ? TextDirection.ltr : TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.subjectTitle),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // اختيار الصف الدراسي
                DropdownButtonFormField<String>(
                  value: CurriculumData.grades.contains(_selectedGrade)
                      ? _selectedGrade
                      : CurriculumData.grades.first,
                  decoration: InputDecoration(
                    labelText: _tr(
                      ar: 'السنة الدراسية',
                      en: 'Grade Level',
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                  ),
                  items: CurriculumData.grades
                      .map(
                        (grade) => DropdownMenuItem<String>(
                          value: grade,
                          child: Text(grade),
                        ),
                      )
                      .toList(),
                  onChanged: (val) {
                    if (val == null) return;
                    setState(() {
                      _selectedGrade = val;
                      _selectedUnit = null;
                    });
                  },
                ),
                const SizedBox(height: 16),

                // اختيار الوحدة أو الترم
                Text(
                  _tr(
                    ar: 'اختر الوحدة أو العب المنهج كاملاً:',
                    en: 'Choose a term/unit or play the full curriculum:',
                  ),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textDark,
                  ),
                ),
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      ChoiceChip(
                        label: Text(_tr(ar: 'الكل 🌟', en: 'All 🌟')),
                        selected: _selectedUnit == null,
                        onSelected: (_) {
                          setState(() => _selectedUnit = null);
                        },
                        selectedColor: AppTheme.brightYellow,
                      ),
                      const SizedBox(width: 8),
                      ...units.map((unit) {
                        final isSelected = _selectedUnit == unit;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: ChoiceChip(
                            label: Text(unit),
                            selected: isSelected,
                            onSelected: (val) {
                              setState(() => _selectedUnit = val ? unit : null);
                            },
                            selectedColor: AppTheme.brightYellow,
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                Text(
                  _tr(
                    ar: 'اختر نمط اللعبة أو الاختبار: 🎮',
                    en: 'Choose a game mode or exam: 🎮',
                  ),
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textDark,
                  ),
                ),
                const SizedBox(height: 14),
                Expanded(
                  child: ListView(
                    children: [
                      _buildGameCard(
                        title: _tr(
                          ar: 'أكمل الحرف الناقص',
                          en: 'Missing Letters',
                        ),
                        subtitle: _tr(
                          ar: 'خمّن الحرف المفقود وأكمل الكلمة 🧩',
                          en: 'Guess the missing letter and complete the word 🧩',
                        ),
                        icon: '🧩',
                        color: AppTheme.primaryBlue,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => GameMissingLettersScreen(
                                words: filteredWords,
                                title: _tr(
                                  ar: 'أكمل الكلمات',
                                  en: 'Missing Letters',
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      _buildGameCard(
                        title: _tr(
                          ar: 'بطاقات الحفظ التفاعلية',
                          en: 'Interactive Flashcards',
                        ),
                        subtitle: _tr(
                          ar: 'اقلب البطاقة، اسمع النطق، واحفظ الكلمة 🎴',
                          en: 'Flip the card, listen to pronunciation, and learn 🎴',
                        ),
                        icon: '🎴',
                        color: AppTheme.purpleFun,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => GameFlashcardsScreen(
                                words: filteredWords,
                                title: _tr(
                                  ar: 'حفظ الكلمات',
                                  en: 'Flashcards',
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      _buildGameCard(
                        title: _tr(
                          ar: 'التسميع وترتيب الحروف',
                          en: 'Spelling Bee & Letter Order',
                        ),
                        subtitle: _tr(
                          ar: 'اسمع صوت الكلمة ورتّب حروفها كالنحلة الذكية 🐝',
                          en: 'Listen to the word and arrange its letters 🐝',
                        ),
                        icon: '🐝',
                        color: AppTheme.mintGreen,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => GameSpellingBeeScreen(
                                words: filteredWords,
                                title: _tr(
                                  ar: 'التسميع الذكي',
                                  en: 'Spelling Bee',
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      _buildGameCard(
                        title: _tr(
                          ar: 'الاختبارات والمحافظات',
                          en: 'Exams & Governorates',
                        ),
                        subtitle: _tr(
                          ar: 'اختبارات شهرية ونصف العام وآخر العام من المحافظات 📝',
                          en: 'Monthly, midterm & final exams by governorate 📝',
                        ),
                        icon: '📝',
                        color: Colors.deepOrange,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ExamScreen(
                                grade: _selectedGrade,
                                term: _currentTerm,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGameCard({
    required String title,
    required String subtitle,
    required String icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
          child: Row(
            children: [
              Container(
                width: 65,
                height: 65,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(icon, style: const TextStyle(fontSize: 34)),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey.shade400, size: 22),
            ],
          ),
        ),
      ),
    );
  }
}