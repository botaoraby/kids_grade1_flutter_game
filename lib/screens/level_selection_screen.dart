import 'package:flutter/material.dart';
import '../data/curriculum_data.dart';
import '../theme/app_theme.dart';
import 'game_missing_letters.dart';
import 'game_flashcards.dart';
import 'game_spelling_bee.dart';

class LevelSelectionScreen extends StatefulWidget {
  final String language; // 'ar' or 'en'
  final String subjectTitle;

  const LevelSelectionScreen({
    super.key,
    required this.language,
    required this.subjectTitle,
  });

  @override
  State<LevelSelectionScreen> createState() => _LevelSelectionScreenState();
}

class _LevelSelectionScreenState extends State<LevelSelectionScreen> {
  String? _selectedUnit;

  @override
  Widget build(BuildContext context) {
    final units = CurriculumData.getUnitsForLanguage(widget.language);
    final allWords = widget.language == 'ar'
        ? CurriculumData.arabicGrade1
        : CurriculumData.englishGrade1;

    final filteredWords = _selectedUnit == null
        ? allWords
        : CurriculumData.getWordsByUnit(widget.language, _selectedUnit!);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.subjectTitle),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // اختيار الوحدة الدراسية
              const Text(
                'اختر الوحدة أو العب المنهج كاملاً:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.textDark),
              ),
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ChoiceChip(
                      label: const Text('الكل 🌟'),
                      selected: _selectedUnit == null,
                      onSelected: (val) {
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

              const SizedBox(height: 24),
              const Text(
                'اختر نمط اللعبة الذكية: 🎮',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.textDark),
              ),
              const SizedBox(height: 14),

              Expanded(
                child: ListView(
                  children: [
                    _buildGameCard(
                      title: 'أكمل الحرف الناقص',
                      subtitle: 'خمّن الحرف المفقود وأكمل الكلمة 🧩',
                      icon: '🧩',
                      color: AppTheme.primaryBlue,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => GameMissingLettersScreen(
                              words: filteredWords,
                              title: 'أكمل الكلمات',
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    _buildGameCard(
                      title: 'بطاقات الحفظ التفاعلية',
                      subtitle: 'اقلب البطاقة، اسمع النطق، واحفظ الكلمة 🎴',
                      icon: '🎴',
                      color: AppTheme.purpleFun,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => GameFlashcardsScreen(
                              words: filteredWords,
                              title: 'حفظ الكلمات',
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    _buildGameCard(
                      title: 'التسميع وترتيب الحروف',
                      subtitle: 'اسمع صوت الكلمة ورتّب حروفها كالنحلة الذكية 🐝',
                      icon: '🐝',
                      color: AppTheme.mintGreen,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => GameSpellingBeeScreen(
                              words: filteredWords,
                              title: 'التسميع الذكي',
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
