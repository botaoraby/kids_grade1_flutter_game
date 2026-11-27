import 'package:flutter/material.dart';
import '../data/curriculum_data.dart';

class ExamScreen extends StatefulWidget {
  final String grade;
  final String term;

  const ExamScreen({
    super.key,
    required this.grade,
    required this.term,
  });

  @override
  State<ExamScreen> createState() => _ExamScreenState();
}

class _ExamScreenState extends State<ExamScreen> {
  String _examType = 'monthly';
  String _governorate = 'الكل';
  int _currentIndex = 0;
  int _score = 0;
  int? _selectedChoice;

  @override
  Widget build(BuildContext context) {
    final questions = CurriculumData.getExams(
      grade: widget.grade,
      term: widget.term,
      examType: _examType,
      governorate: _governorate,
    );

    final currentQ = questions.isNotEmpty && _currentIndex < questions.length
        ? questions[_currentIndex]
        : null;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text('اختبارات ${widget.grade} - ${widget.term}'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'monthly', label: Text('شهري')),
                  ButtonSegment(value: 'midterm', label: Text('نصف العام')),
                  ButtonSegment(value: 'final', label: Text('آخر العام')),
                ],
                selected: {_examType},
                onSelectionChanged: (val) {
                  setState(() {
                    _examType = val.first;
                    _currentIndex = 0;
                    _score = 0;
                    _selectedChoice = null;
                  });
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _governorate,
                decoration: const InputDecoration(
                  labelText: 'اختر المحافظة',
                  border: OutlineInputBorder(),
                ),
                items: CurriculumData.governorates
                    .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                    .toList(),
                onChanged: (val) {
                  if (val == null) return;
                  setState(() {
                    _governorate = val;
                    _currentIndex = 0;
                    _score = 0;
                    _selectedChoice = null;
                  });
                },
              ),
              const SizedBox(height: 20),
              if (currentQ == null)
                const Expanded(
                  child: Center(
                    child: Text('لا توجد أسئلة مطابقة لهذا الاختيار حالياً.'),
                  ),
                )
              else ...[
                Text(
                  'محافظة: ${currentQ.governorate} | سؤال ${_currentIndex + 1} من ${questions.length} | الدرجة: $_score',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      currentQ.questionText,
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                ...List.generate(currentQ.choices.length, (idx) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: ElevatedButton(
                      onPressed: _selectedChoice != null
                          ? null
                          : () {
                              setState(() {
                                _selectedChoice = idx;
                                if (idx == currentQ.correctIndex) {
                                  _score++;
                                }
                              });
                            },
                      child: Text(currentQ.choices[idx]),
                    ),
                  );
                }),
                if (_selectedChoice != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    currentQ.explanation,
                    style: const TextStyle(
                      color: Colors.teal,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        if (_currentIndex + 1 < questions.length) {
                          _currentIndex++;
                          _selectedChoice = null;
                        } else {
                          _currentIndex = 0;
                          _score = 0;
                          _selectedChoice = null;
                        }
                      });
                    },
                    child: Text(
                      _currentIndex + 1 < questions.length
                          ? 'السؤال التالي'
                          : 'إعادة الاختبار',
                    ),
                  ),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }
}