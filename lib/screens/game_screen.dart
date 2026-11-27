import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../models/word_item.dart';


class GameScreen extends StatefulWidget {
  final String grade;
  final String term;
  final String subject;
  final List<WordItem> words;

  const GameScreen({
    super.key,
    required this.grade,
    required this.term,
    required this.subject,
    required this.words,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final FlutterTts _flutterTts = FlutterTts();
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  int _currentIndex = 0;
  int _score = 0;
  String _feedback = '';
  Color _feedbackColor = Colors.transparent;
  bool _isLocked = false;

  bool get _isEnglish => widget.subject.toLowerCase().contains('english');

  String _t({required String ar, required String en}) => _isEnglish ? en : ar;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  Future<void> _initTts() async {
    await _flutterTts.setLanguage(_isEnglish ? 'en-US' : 'ar-EG');
    await _flutterTts.setSpeechRate(0.45);
    await _flutterTts.setPitch(1.05);
    await _speakCurrentWord();
  }

  Future<void> _speakCurrentWord() async {
    final word = widget.words[_currentIndex].word;
    await _flutterTts.stop();
    await _flutterTts.speak(word);
  }

  String _normalizeChar(String input) {
    final diacritics = RegExp(r'[\u064B-\u065F\u0670]');
    return input.replaceAll(diacritics, '').trim().toUpperCase();
  }

  String _getMaskedWord(WordItem item) {
    final chars = item.word.split('');
    if (item.missingIndex >= 0 && item.missingIndex < chars.length) {
      chars[item.missingIndex] = ' _ ';
    }
    return chars.join('');
  }

  void _checkAnswer() {
    if (_isLocked) return;

    final item = widget.words[_currentIndex];
    final expectedChar = _normalizeChar(item.word[item.missingIndex]);
    final userChar = _normalizeChar(_controller.text);

    if (userChar.isEmpty) {
      setState(() {
        _feedback = _t(
          ar: 'اكتب الحرف الناقص أولاً',
          en: 'Type the missing letter first',
        );
        _feedbackColor = Colors.orange.shade800;
      });
      return;
    }

    if (userChar == expectedChar) {
      setState(() {
        _isLocked = true;
        _score += 10;
        _feedback = _t(
          ar: 'أحسنت! إجابة صحيحة 🌟',
          en: 'Great job! Correct answer 🌟',
        );
        _feedbackColor = Colors.green.shade700;
      });
      Future.delayed(const Duration(milliseconds: 1100), _nextWord);
    } else {
      setState(() {
        _feedback = _t(
          ar: 'حاول مرة أخرى! استمع للكلمة جيداً',
          en: 'Try again! Listen carefully to the word',
        );
        _feedbackColor = Colors.red.shade700;
        _controller.clear();
      });
      _focusNode.requestFocus();
      _speakCurrentWord();
    }
  }

  void _nextWord() {
    if (!mounted) return;
    if (_currentIndex < widget.words.length - 1) {
      setState(() {
        _currentIndex++;
        _isLocked = false;
        _controller.clear();
        _feedback = '';
      });
      _focusNode.requestFocus();
      _speakCurrentWord();
    } else {
      _showFinishDialog();
    }
  }

  void _showFinishDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => Directionality(
        textDirection: _isEnglish ? TextDirection.ltr : TextDirection.rtl,
        child: AlertDialog(
          title: Text(
            _t(ar: 'بطل المنهج! 🏆', en: 'Curriculum Champion! 🏆'),
            textAlign: TextAlign.center,
          ),
          content: Text(
            _t(
              ar: 'أنهيت تدريب ${widget.subject} (${widget.term})\nمجموع نقاطك: $_score من ${widget.words.length * 10}',
              en: 'You completed ${widget.subject} (${widget.term})\nYour score: $_score / ${widget.words.length * 10}',
            ),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                Navigator.of(context).pop();
              },
              child: Text(_t(ar: 'العودة للقائمة', en: 'Back to menu')),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentItem = widget.words[_currentIndex];
    final hintText = _isEnglish ? currentItem.hint : currentItem.hint;

    return Directionality(
      textDirection: _isEnglish ? TextDirection.ltr : TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            _t(
              ar: '${widget.grade} - ${widget.term}',
              en: '${widget.subject} - ${widget.term}',
            ),
          ),
          actions: [
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  '⭐ $_score',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              Text(
                _t(
                  ar: 'الكلمة ${_currentIndex + 1} من ${widget.words.length}',
                  en: 'Word ${_currentIndex + 1} of ${widget.words.length}',
                ),
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _speakCurrentWord,
                icon: const Icon(Icons.volume_up, size: 30),
                label: Text(
                  _t(ar: 'استمع للكلمة (تسميع)', en: 'Listen to word'),
                  style: const TextStyle(fontSize: 18),
                ),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  backgroundColor: Colors.amber.shade700,
                  foregroundColor: Colors.white,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                _t(ar: 'المعنى / التلميح: $hintText', en: 'Hint: $hintText'),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 30),
              Text(
                _getMaskedWord(currentItem),
                textDirection: _isEnglish ? TextDirection.ltr : TextDirection.rtl,
                style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, letterSpacing: 3),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: 130,
                child: TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  maxLength: 1,
                  textAlign: TextAlign.center,
                  textDirection: _isEnglish ? TextDirection.ltr : TextDirection.rtl,
                  textCapitalization: _isEnglish
                      ? TextCapitalization.characters
                      : TextCapitalization.none,
                  style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  decoration: InputDecoration(
                    hintText: _t(ar: 'الحرف', en: 'Letter'),
                    counterText: '',
                    border: const OutlineInputBorder(),
                  ),
                  onSubmitted: (_) => _checkAnswer(),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _checkAnswer,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                ),
                child: Text(
                  _t(ar: 'تحقق من الإجابة', en: 'Check answer'),
                  style: const TextStyle(fontSize: 18),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                _feedback,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: _feedbackColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}