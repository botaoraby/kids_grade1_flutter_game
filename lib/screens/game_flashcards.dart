import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/word_item.dart';
import '../services/tts_service.dart';
import '../services/progress_service.dart';
import '../theme/app_theme.dart';

class GameFlashcardsScreen extends StatefulWidget {
  final List<WordItem> words;
  final String title;

  const GameFlashcardsScreen({
    super.key,
    required this.words,
    required this.title,
  });

  @override
  State<GameFlashcardsScreen> createState() => _GameFlashcardsScreenState();
}

class _GameFlashcardsScreenState extends State<GameFlashcardsScreen> {
  int _currentIndex = 0;
  bool _isFlipped = false;
  final Set<String> _memorizedWordIds = {};

  WordItem get currentWord => widget.words[_currentIndex];

  @override
  void initState() {
    super.initState();
    _loadProgress();
    _speak();
  }

  void _loadProgress() async {
    for (final word in widget.words) {
      final learned = await ProgressService.isWordLearned(word.id);
      if (learned && mounted) {
        setState(() {
          _memorizedWordIds.add(word.id);
        });
      }
    }
  }

  void _speak() {
    TtsService().speak(currentWord.word, currentWord.language);
  }

  void _toggleFlip() {
    setState(() {
      _isFlipped = !_isFlipped;
    });
    if (_isFlipped) {
      _speak();
    }
  }

  void _markAsMemorized() async {
    await ProgressService.addStars(2);
    await ProgressService.markWordLearned(currentWord.id);
    if (!mounted) return;

    setState(() {
      _memorizedWordIds.add(currentWord.id);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('ممتاز! تم حفظ الكلمة بنجاح ⭐', textAlign: TextAlign.center),
        backgroundColor: AppTheme.mintGreen,
        duration: Duration(milliseconds: 1000),
      ),
    );

    if (_currentIndex < widget.words.length - 1) {
      Future.delayed(const Duration(milliseconds: 600), () {
        if (mounted) {
          setState(() {
            _currentIndex++;
            _isFlipped = false;
          });
          _speak();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final word = currentWord;
    final isLearned = _memorizedWordIds.contains(word.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                const Icon(Icons.star_rounded, color: AppTheme.brightYellow, size: 28),
                const SizedBox(width: 4),
                Text(
                  '${_memorizedWordIds.length}/${widget.words.length}',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
          )
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Text(
                'اضغط على البطاقة لتقلبها واسمع النطق الصحيح 🎴',
                style: TextStyle(color: Colors.grey.shade700, fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const Spacer(),

              // البطاقة التفاعلية القابلة للقلب
              GestureDetector(
                onTap: _toggleFlip,
                child: TweenAnimationBuilder(
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeInOutBack,
                  tween: Tween<double>(begin: 0, end: _isFlipped ? 180 : 0),
                  builder: (context, double val, child) {
                    final isBack = val >= 90;
                    return Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.001)
                        ..rotateY((val * pi) / 180),
                      child: Container(
                        width: double.infinity,
                        height: 380,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(32),
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.primaryBlue.withValues(alpha: 0.18),
                              blurRadius: 18,
                              offset: const Offset(0, 10),
                            ),
                          ],
                          border: Border.all(
                            color: isLearned ? AppTheme.mintGreen : AppTheme.brightYellow,
                            width: 3,
                          ),
                        ),
                        child: isBack
                            ? Transform(
                                alignment: Alignment.center,
                                transform: Matrix4.identity()..rotateY(pi),
                                child: _buildBackCard(word),
                              )
                            : _buildFrontCard(word),
                      ),
                    );
                  },
                ),
              ),

              const Spacer(),

              // أزرار التحكم
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    iconSize: 48,
                    color: AppTheme.primaryBlue,
                    icon: const Icon(Icons.arrow_back_ios_rounded),
                    onPressed: _currentIndex > 0
                        ? () {
                            setState(() {
                              _currentIndex--;
                              _isFlipped = false;
                            });
                            _speak();
                          }
                        : null,
                  ),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isLearned ? AppTheme.mintGreen : AppTheme.brightYellow,
                      foregroundColor: AppTheme.textDark,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      elevation: 4,
                    ),
                    icon: Icon(isLearned ? Icons.check_circle_rounded : Icons.star_rounded, size: 28),
                    label: Text(
                      isLearned ? 'محفوظة! 🌟' : 'حفظتها! ⭐',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    onPressed: _markAsMemorized,
                  ),
                  IconButton(
                    iconSize: 48,
                    color: AppTheme.primaryBlue,
                    icon: const Icon(Icons.arrow_forward_ios_rounded),
                    onPressed: _currentIndex < widget.words.length - 1
                        ? () {
                            setState(() {
                              _currentIndex++;
                              _isFlipped = false;
                            });
                            _speak();
                          }
                        : null,
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFrontCard(WordItem word) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(word.emoji, style: const TextStyle(fontSize: 90))
            .animate()
            .scale(duration: 350.ms),
        const SizedBox(height: 20),
        Text(
          word.hint,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textDark),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppTheme.creamBg,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            word.category,
            style: TextStyle(color: Colors.blueGrey.shade600, fontSize: 14),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          '👆 اضغط لرؤية الكلمة وسماع نطقها',
          style: TextStyle(fontSize: 13, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildBackCard(WordItem word) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          word.word,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: AppTheme.primaryBlue),
        ),
        const SizedBox(height: 8),
        Text(
          word.translation,
          style: TextStyle(fontSize: 20, color: Colors.grey.shade600, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 24),
        IconButton.filled(
          iconSize: 40,
          style: IconButton.styleFrom(
            backgroundColor: AppTheme.brightYellow,
            foregroundColor: AppTheme.textDark,
            padding: const EdgeInsets.all(18),
          ),
          icon: const Icon(Icons.volume_up_rounded),
          onPressed: _speak,
        ),
        const SizedBox(height: 10),
        const Text(
          'استمع وكرر بصوت عالٍ 🗣️',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppTheme.mintGreen),
        ),
      ],
    );
  }
}
