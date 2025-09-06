import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/lesson_provider.dart';
import '../providers/quiz_provider.dart';
import '../providers/tutor_provider.dart';
import 'lesson_screen.dart';
import 'quiz_screen.dart';
import 'tutor_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('EduNext AI Learning Hub'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Choose Your Learning Domain',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _buildDomainCard(
                    context,
                    '📘 School',
                    'NCERT 6-12',
                    Colors.blue,
                    () => _navigateToLesson(context, 'NCERT', 'Class 10', 'Math', 'Algebra'),
                  ),
                  _buildDomainCard(
                    context,
                    '🏛️ Government Exams',
                    'SSC, UPSC',
                    Colors.green,
                    () => _navigateToLesson(context, 'UPSC', 'Prelims', 'General Studies', 'History'),
                  ),
                  _buildDomainCard(
                    context,
                    '💻 Programming',
                    'C, Python, Java',
                    Colors.orange,
                    () => _navigateToQuiz(context, 'Python Programming'),
                  ),
                  _buildDomainCard(
                    context,
                    '🤖 AI/ML Courses',
                    'Machine Learning',
                    Colors.purple,
                    () => _navigateToTutor(context),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () => _navigateToTutor(context),
              icon: const Icon(Icons.chat),
              label: const Text('AI Tutor Chat'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDomainCard(
    BuildContext context,
    String title,
    String subtitle,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            gradient: LinearGradient(
              colors: [color.withOpacity(0.1), color.withOpacity(0.05)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateToLesson(BuildContext context, String board, String classOrExam, String subject, String chapter) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LessonScreen(
          board: board,
          classOrExam: classOrExam,
          subject: subject,
          chapter: chapter,
        ),
      ),
    );
  }

  void _navigateToQuiz(BuildContext context, String topic) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => QuizScreen(topic: topic),
      ),
    );
  }

  void _navigateToTutor(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const TutorScreen(),
      ),
    );
  }
}
