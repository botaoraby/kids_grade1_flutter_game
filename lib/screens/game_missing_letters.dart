import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/word_item.dart';
import '../services/tts_service.dart';
import '../services/progress_service.dart';
import '../theme/app_theme.dart';

class GameMissingLettersScreen extends StatefulWidget {
  final List<WordItem> words;
  final String title;

  const GameMissingLettersScreen({
    super.key,
    required this.words,
    required this.title,
  });

  @override
  State<GameMissingLettersScreen> createState() => _GameMissingLettersScreenState();
}

class _GameMissingLettersScreenState extends State<GameMissingLettersScreen> {
  int _currentIndex = 0;
  String? _selectedLetter;
  bool _isAnswerCorrect = false;
  late ConfettiController _confettiController;
  int _score = 0;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));
    _speakCurrentWord();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  WordItem get currentWord => widget.words[_currentIndex];

  void _speakCurrentWord() {
    TtsService().speak(currentWord.word, currentWord.language);
  }

  void _checkAnswer(String chosenLetter) async {
    final correctLetter = currentWord.missingLetter;
    final isCorrect = chosenLetter == correctLetter;

    setState(() {
      _selectedLetter = chosenLetter;
      _isAnswerCorrect = isCorrect;
    });

    if (isCorrect) {
      _confettiController.play();
      _score += 10;
      await ProgressService.addStars(3);
      await ProgressService.markWordLearned(currentWord.id);
      _speakCurrentWord();

      await Future.delayed(const Duration(milliseconds: 1600));

      if (mounted) {
        if (_currentIndex < widget.words.length - 1) {
          setState(() {
            _currentIndex++;
            _selectedLetter = null;
            _isAnswerCorrect = false;
          });
          _speakCurrentWord();
        } else {
          _showVictoryDialog();
        }
      }
    } else {
      // Wrong attempt feedback
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'حاول مرة أخرى يا بطل! 💪',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          backgroundColor: AppTheme.playfulCoral,
          duration: Duration(milliseconds: 900),
        ),
      );
    }
  }

  void _showVictoryDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🏆', style: TextStyle(fontSize: 64)),
            const SizedBox(height: 12),
            const Text(
              'أحسنت يا بطل!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'أكملت جميع كلمات المرحلة بنجاح!\n وحصلت على $_score نقطة ⭐',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.mintGreen,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              onPressed: () {
                Navigator.pop(ctx);
                Navigator.pop(context);
              },
              child: const Text('العودة للرئيسية 🌟', style: TextStyle(color: Colors.white, fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final word = currentWord;
    final progress = (_currentIndex + 1) / widget.words.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.volume_up_rounded, size: 30, color: AppTheme.primaryBlue),
            onPressed: _speakCurrentWord,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
              child: Column(
                children: [
                  // شريط التقدم اللطيف
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 12,
                      backgroundColor: Colors.grey.shade200,
                      valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.mintGreen),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'الكلمة ${_currentIndex + 1} من ${widget.words.length}',
                    style: TextStyle(color: Colors.grey.shade600, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),

                  // بطاقة العرض الرئيسية للأطفال
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(word.emoji, style: const TextStyle(fontSize: 80))
                              .animate()
                              .scale(duration: 400.ms, curve: Curves.easeOutBack),
                          const SizedBox(height: 12),
                          Text(
                            word.hint,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 16, color: Colors.black54),
                          ),
                          const SizedBox(height: 18),

                          // الكلمة مع الحرف الناقص
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                            decoration: BoxDecoration(
                              color: AppTheme.creamBg,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: AppTheme.primaryBlue.withValues(alpha: 0.3), width: 2),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                for (int i = 0; i < word.plainWord.length; i++)
                                  _buildLetterSlot(word, i),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            word.translation,
                            style: TextStyle(fontSize: 15, color: Colors.blueGrey.shade400, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const Spacer(),

                  // خيارات الحروف لاختيار الحرف الناقص
                  const Text(
                    'اختر الحرف الناقص:',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textDark),
                  ),
                  const SizedBox(height: 14),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: word.options.map((letter) {
                      final isPicked = _selectedLetter == letter;
                      Color btnColor = AppTheme.primaryBlue;
                      if (isPicked) {
                        btnColor = _isAnswerCorrect ? AppTheme.mintGreen : AppTheme.playfulCoral;
                      }

                      return GestureDetector(
                        onTap: () => _checkAnswer(letter),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          width: 68,
                          height: 68,
                          decoration: BoxDecoration(
                            color: btnColor,
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: btnColor.withValues(alpha: 0.4),
                                offset: const Offset(0, 5),
                                blurRadius: 6,
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            letter,
                            style: const TextStyle(
                              fontSize: 32,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),

          // تأثير نجوم الاحتفال
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              colors: const [
                AppTheme.brightYellow,
                AppTheme.playfulCoral,
                AppTheme.mintGreen,
                AppTheme.primaryBlue,
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLetterSlot(WordItem word, int index) {
    final isMissing = index == word.missingIndex;
    final char = isMissing
        ? (_isAnswerCorrect ? word.missingLetter : '_')
        : word.plainWord[index];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isMissing ? AppTheme.brightYellow.withValues(alpha: 0.3) : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        char,
        style: TextStyle(
          fontSize: 36,
          fontWeight: FontWeight.bold,
          color: isMissing ? AppTheme.playfulCoral : AppTheme.textDark,
        ),
      ),
    );
  }
}
