import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/word_item.dart';
import '../services/tts_service.dart';
import '../services/progress_service.dart';
import '../theme/app_theme.dart';

class GameSpellingBeeScreen extends StatefulWidget {
  final List<WordItem> words;
  final String title;

  const GameSpellingBeeScreen({
    super.key,
    required this.words,
    required this.title,
  });

  @override
  State<GameSpellingBeeScreen> createState() => _GameSpellingBeeScreenState();
}

class _GameSpellingBeeScreenState extends State<GameSpellingBeeScreen> {
  int _currentIndex = 0;
  late List<String> _shuffledLetters;
  final List<String> _assembledLetters = [];
  late ConfettiController _confettiController;
  bool _isSuccess = false;

  WordItem get currentWord => widget.words[_currentIndex];

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));
    _initCurrentWord();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  void _initCurrentWord() {
    _assembledLetters.clear();
    _isSuccess = false;

    // Create scrambled letters
    final letters = currentWord.plainWord.split('');
    letters.shuffle();
    _shuffledLetters = letters;

    _speak();
  }

  void _speak() {
    TtsService().speak(currentWord.word, currentWord.language);
  }

  void _onLetterTap(int index) {
    if (_isSuccess) return;

    final tappedLetter = _shuffledLetters[index];
    final nextExpectedIndex = _assembledLetters.length;
    final targetWord = currentWord.plainWord;

    if (tappedLetter == targetWord[nextExpectedIndex]) {
      setState(() {
        _assembledLetters.add(tappedLetter);
        _shuffledLetters.removeAt(index);
      });

      // Check if word completed
      if (_assembledLetters.length == targetWord.length) {
        _onWordCompleted();
      }
    } else {
      // Wrong letter selected
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('ليست هذه الحرف المطلوب، اسمع الكلمة جيداً! 👂', textAlign: TextAlign.center),
          backgroundColor: AppTheme.playfulCoral,
          duration: Duration(milliseconds: 900),
        ),
      );
    }
  }

  void _onWordCompleted() async {
    setState(() {
      _isSuccess = true;
    });
    _confettiController.play();
    await ProgressService.addStars(4);
    await ProgressService.markWordLearned(currentWord.id);
    _speak();

    await Future.delayed(const Duration(milliseconds: 1800));

    if (mounted) {
      if (_currentIndex < widget.words.length - 1) {
        setState(() {
          _currentIndex++;
          _initCurrentWord();
        });
      } else {
        _showFinishedDialog();
      }
    }
  }

  void _showFinishedDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('👑', style: TextStyle(fontSize: 64)),
            const SizedBox(height: 12),
            const Text(
              'عبقري التهجئة والتسميع!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'استطعت تسميع وتهجئة كل الكلمات ببراعة! 🎉',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryBlue,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              onPressed: () {
                Navigator.pop(ctx);
                Navigator.pop(context);
              },
              child: const Text('رائع، شكراً! 🌟', style: TextStyle(color: Colors.white, fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final word = currentWord;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.volume_up_rounded, size: 30, color: AppTheme.primaryBlue),
            onPressed: _speak,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Text(
                    'الكلمة ${_currentIndex + 1} من ${widget.words.length}',
                    style: TextStyle(color: Colors.grey.shade600, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),

                  Text(word.emoji, style: const TextStyle(fontSize: 85))
                      .animate()
                      .scale(duration: 400.ms),
                  const SizedBox(height: 12),

                  Text(
                    word.translation,
                    style: const TextStyle(fontSize: 18, color: Colors.black54, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),

                  // خانات الكلمة المجمعة
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 8,
                    children: List.generate(word.plainWord.length, (i) {
                      final hasLetter = i < _assembledLetters.length;
                      return Container(
                        width: 58,
                        height: 64,
                        decoration: BoxDecoration(
                          color: hasLetter ? AppTheme.mintGreen : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: hasLetter ? AppTheme.mintGreen : AppTheme.primaryBlue.withValues(alpha: 0.4),
                            width: 2.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.04),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          hasLetter ? _assembledLetters[i] : '',
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      );
                    }),
                  ),

                  const Spacer(),

                  const Text(
                    'رتّب الحروف لتكوين الكلمة 🐝',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textDark),
                  ),
                  const SizedBox(height: 16),

                  // أزرار الحروف المبعثرة
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 12,
                    runSpacing: 12,
                    children: List.generate(_shuffledLetters.length, (index) {
                      final char = _shuffledLetters[index];
                      return GestureDetector(
                        onTap: () => _onLetterTap(index),
                        child: Container(
                          width: 65,
                          height: 65,
                          decoration: BoxDecoration(
                            color: AppTheme.brightYellow,
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.brightYellow.withValues(alpha: 0.5),
                                offset: const Offset(0, 5),
                                blurRadius: 6,
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            char,
                            style: const TextStyle(
                              fontSize: 32,
                              color: AppTheme.textDark,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),

          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
            ),
          ),
        ],
      ),
    );
  }
}
