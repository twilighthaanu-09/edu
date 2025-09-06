import 'package:flutter/material.dart';
import 'lesson_selection_screen.dart';
import 'coding_console_screen.dart';

class CourseSelectionScreen extends StatelessWidget {
  const CourseSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose Your Learning Path'),
        backgroundColor: const Color(0xFF667eea),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _buildCourseCard(
              context,
              'NCERT',
              'School Education',
              Icons.school,
              const Color(0xFF4CAF50),
              () => _navigateToLessonSelection(context, 'NCERT'),
            ),
            _buildCourseCard(
              context,
              'UPSC',
              'Civil Services',
              Icons.account_balance,
              const Color(0xFF2196F3),
              () => _navigateToLessonSelection(context, 'UPSC'),
            ),
            _buildCourseCard(
              context,
              'AI/ML',
              'Artificial Intelligence',
              Icons.psychology,
              const Color(0xFF9C27B0),
              () => _navigateToLessonSelection(context, 'AI/ML'),
            ),
            _buildCourseCard(
              context,
              'Programming',
              'Code & Develop',
              Icons.code,
              const Color(0xFFFF9800),
              () => _navigateToCodingConsole(context),
            ),
            _buildCourseCard(
              context,
              'JEE/NEET',
              'Engineering & Medical',
              Icons.science,
              const Color(0xFFE91E63),
              () => _navigateToLessonSelection(context, 'JEE/NEET'),
            ),
            _buildCourseCard(
              context,
              'GATE',
              'Graduate Aptitude',
              Icons.engineering,
              const Color(0xFF607D8B),
              () => _navigateToLessonSelection(context, 'GATE'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCourseCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color.withOpacity(0.1),
                color.withOpacity(0.05),
              ],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 30,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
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

  void _navigateToLessonSelection(BuildContext context, String category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LessonSelectionScreen(category: category),
      ),
    );
  }

  void _navigateToCodingConsole(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const CodingConsoleScreen(),
      ),
    );
  }
}
