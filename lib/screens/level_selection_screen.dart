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

  bool get _isEnglish => widget.language.toLowerCase().startsWith('en');

  String _tr({required String ar, required String en}) => _isEnglish ? en : ar;

  @override
  Widget build(BuildContext context) {
    final units = CurriculumData.getUnitsForLanguage(widget.language);
    final allWords = _isEnglish
        ? CurriculumData.englishGrade1
        : CurriculumData.arabicGrade1;

    final filteredWords = _selectedUnit == null
        ? allWords
        : CurriculumData.getWordsByUnit(widget.language, _selectedUnit!);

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
                const SizedBox(height: 24),
                Text(
                  _tr(
                    ar: 'اختر نمط اللعبة الذكية: 🎮',
                    en: 'Choose a game mode: 🎮',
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