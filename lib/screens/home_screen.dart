import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../services/progress_service.dart';
import '../theme/app_theme.dart';
import 'level_selection_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _stars = 0;

  @override
  void initState() {
    super.initState();
    _refreshStars();
  }

  void _refreshStars() async {
    final count = await ProgressService.getStars();
    if (mounted) {
      setState(() {
        _stars = count;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
          child: Column(
            children: [
              // الشريط العلوي مع رصيد النجوم
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Text('🌟', style: TextStyle(fontSize: 28)),
                      const SizedBox(width: 6),
                      Text(
                        'عبقري الصف الأول',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryBlue,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppTheme.brightYellow,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.brightYellow.withValues(alpha: 0.4),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.star_rounded, color: Colors.orange, size: 24),
                        const SizedBox(width: 4),
                        Text(
                          '$_stars',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // بانر الترحيب المرح
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF3F8CFF), Color(0xFF68A4FF)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryBlue.withValues(alpha: 0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'مرحباً يا بطل! 🚀',
                            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'هيا نحفظ كلمات المنهج المدرسي ونلعب ونتعلم بذكاء!',
                            style: TextStyle(fontSize: 14, color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                    const Text('🎒', style: TextStyle(fontSize: 60))
                        .animate(onPlay: (controller) => controller.repeat(reverse: true))
                        .rotate(begin: -0.05, end: 0.05, duration: 1200.ms),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              const Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'اختر المادة الدراسية: 📖',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.textDark),
                ),
              ),

              const SizedBox(height: 16),

              // كروت المواد
              Expanded(
                child: ListView(
                  children: [
                    _buildSubjectCard(
                      title: 'لغتي العربية',
                      subtitle: 'منهج تواصل - الفصل الدراسي الأول\nكلمات الحروف والمفردات والأسرة',
                      flagEmoji: '🇪🇬',
                      tag: 'منهج مصري معتمد',
                      primaryColor: AppTheme.playfulCoral,
                      gradient: const [Color(0xFFFF7E95), Color(0xFFFF5277)],
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const LevelSelectionScreen(
                              language: 'ar',
                              subjectTitle: 'لغتي العربية - الصف الأول',
                            ),
                          ),
                        );
                        _refreshStars();
                      },
                    ),

                    const SizedBox(height: 18),

                    _buildSubjectCard(
                      title: 'English (Connect 1)',
                      subtitle: 'Primary 1 Curriculum\nVocabulary, Phonics & Spelling',
                      flagEmoji: '🇬🇧',
                      tag: 'Connect 1 Curriculum',
                      primaryColor: AppTheme.mintGreen,
                      gradient: const [Color(0xFF2EC4B6), Color(0xFF20A396)],
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const LevelSelectionScreen(
                              language: 'en',
                              subjectTitle: 'Connect 1 - English',
                            ),
                          ),
                        );
                        _refreshStars();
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

  Widget _buildSubjectCard({
    required String title,
    required String subtitle,
    required String flagEmoji,
    required String tag,
    required Color primaryColor,
    required List<Color> gradient,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
      child: InkWell(
        borderRadius: BorderRadius.circular(26),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            gradient: LinearGradient(
              colors: [Colors.white, primaryColor.withValues(alpha: 0.06)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: primaryColor.withValues(alpha: 0.3), width: 2),
          ),
          child: Row(
            children: [
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: gradient),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: primaryColor.withValues(alpha: 0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: Text(flagEmoji, style: const TextStyle(fontSize: 36)),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: primaryColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        tag,
                        style: TextStyle(
                          fontSize: 12,
                          color: primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 13, color: Colors.grey.shade600, height: 1.3),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios_rounded, color: primaryColor, size: 24),
            ],
          ),
        ),
      ),
    );
  }
}
