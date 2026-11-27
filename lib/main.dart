import 'package:flutter/material.dart';
import '/screens/auth_screen.dart';
import '/services/auth_service.dart';
import 'data/curriculum_data.dart';
import '/screens/game_screen.dart';

void main() {
  runApp(const EgyptKidsGameApp());
}

class EgyptKidsGameApp extends StatelessWidget {
  const EgyptKidsGameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'مغامرة الكلمات - المنهج المصري',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const EntryGateScreen(),
    );
  }
}

class EntryGateScreen extends StatefulWidget {
  const EntryGateScreen({super.key});

  @override
  State<EntryGateScreen> createState() => _EntryGateScreenState();
}

class _EntryGateScreenState extends State<EntryGateScreen> {
  final AuthService _authService = AuthService();
  String? _user;
  bool _checking = true;

  @override
  void initState() {
    super.initState();
    _loadSession();
  }

  Future<void> _loadSession() async {
    final user = await _authService.getCurrentUser();
    if (!mounted) return;
    setState(() {
      _user = user;
      _checking = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_checking) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    if (_user == null) {
      return const AuthScreen();
    }
    return GradeSelectionScreen(username: _user!);
  }
}

class GradeSelectionScreen extends StatefulWidget {
  final String username;

  const GradeSelectionScreen({super.key, required this.username});

  @override
  State<GradeSelectionScreen> createState() => _GradeSelectionScreenState();
}

class _GradeSelectionScreenState extends State<GradeSelectionScreen> {
  final AuthService _authService = AuthService();
  String _selectedTerm = 'الترم الأول';

  Future<void> _logout() async {
    await _authService.logout();
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const AuthScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text('أهلاً ${widget.username}'),
          actions: [
            IconButton(
              tooltip: 'تسجيل الخروج',
              icon: const Icon(Icons.logout),
              onPressed: _logout,
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'اختر الترم الدراسي:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'الترم الأول', label: Text('الترم الأول')),
                ButtonSegment(value: 'الترم الثاني', label: Text('الترم الثاني')),
              ],
              selected: {_selectedTerm},
              onSelectionChanged: (newSelection) {
                setState(() {
                  _selectedTerm = newSelection.first;
                });
              },
            ),
            const SizedBox(height: 20),
            ...egyptCurriculum.entries.map((gradeEntry) {
              final gradeName = gradeEntry.key;
              final subjects = gradeEntry.value[_selectedTerm] ?? {};

              return Card(
                elevation: 3,
                margin: const EdgeInsets.only(bottom: 20),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$gradeName ($_selectedTerm)',
                        style: const TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                          color: Colors.teal,
                        ),
                      ),
                      const Divider(),
                      ...subjects.entries.map((subjectEntry) {
                        final subjectName = subjectEntry.key;
                        final words = subjectEntry.value;

                        return ListTile(
                          leading: Icon(
                            subjectName.toLowerCase().contains('english')
                                ? Icons.language
                                : Icons.menu_book,
                            color: Colors.orange,
                          ),
                          title: Text(subjectName, style: const TextStyle(fontSize: 18)),
                          subtitle: Text('${words.length} كلمات'),
                          trailing: const Icon(
                            Icons.play_arrow_rounded,
                            size: 30,
                            color: Colors.teal,
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => GameScreen(
                                  grade: gradeName,
                                  term: _selectedTerm,
                                  subject: subjectName,
                                  words: words,
                                ),
                              ),
                            );
                          },
                        );
                      }),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}