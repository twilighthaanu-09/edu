import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/lesson_provider.dart';

class LessonScreen extends StatefulWidget {
  final String title;
  final String level;
  final String category;

  const LessonScreen({
    super.key,
    required this.title,
    required this.level,
    required this.category,
  });

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LessonProvider>().generateLesson(
        widget.category,
        widget.title,
        widget.level,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: _getCategoryColor(),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              // Add to favorites
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Added to favorites!')),
              );
            },
            icon: const Icon(Icons.favorite_border),
          ),
          IconButton(
            onPressed: () {
              // Share lesson
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Lesson shared!')),
              );
            },
            icon: const Icon(Icons.share),
          ),
        ],
      ),
      body: Consumer<LessonProvider>(
        builder: (context, lessonProvider, child) {
          if (lessonProvider.isLoading) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Generating your personalized lesson...'),
                ],
              ),
            );
          }

          if (lessonProvider.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text('Error: ${lessonProvider.error}'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      lessonProvider.generateLesson(
                        widget.category,
                        widget.title,
                        widget.level,
                      );
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final lesson = lessonProvider.lesson;
          if (lesson == null) {
            return const Center(
              child: Text('No lesson available'),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Lesson Header
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        _getCategoryColor().withOpacity(0.1),
                        _getCategoryColor().withOpacity(0.05),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: _getCategoryColor().withOpacity(0.3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(_getCategoryIcon(), color: _getCategoryColor(), size: 32),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              lesson['title'] ?? widget.title,
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: _getCategoryColor(),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Level: ${widget.level.toUpperCase()}',
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        lesson['summary'] ?? 'Learn ${widget.title} with interactive content and examples.',
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Key Concepts
                if (lesson['key_concepts'] != null) ...[
                  const Text(
                    'Key Concepts',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...(lesson['key_concepts'] as List).map((concept) => 
                    Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey[300]!),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.lightbulb, color: _getCategoryColor(), size: 20),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              concept.toString(),
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ).toList(),
                  const SizedBox(height: 24),
                ],
                
                // Lesson Sections
                if (lesson['sections'] != null) ...[
                  const Text(
                    'Lesson Content',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...(lesson['sections'] as List).map((section) => 
                    Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            spreadRadius: 1,
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            section['heading'] ?? 'Section',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: _getCategoryColor(),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            section['content'] ?? '',
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.black87,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ).toList(),
                  const SizedBox(height: 24),
                ],
                
                // Example Problems
                if (lesson['example_problems'] != null) ...[
                  const Text(
                    'Example Problems',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...(lesson['example_problems'] as List).map((problem) => 
                    Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.blue[200]!),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Problem:',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            problem['problem'] ?? '',
                            style: const TextStyle(fontSize: 16),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Solution:',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            problem['solution'] ?? '',
                            style: const TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                  ).toList(),
                  const SizedBox(height: 24),
                ],
                
                // Practice Questions
                if (lesson['practice_questions'] != null) ...[
                  const Text(
                    'Practice Questions',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...(lesson['practice_questions'] as List).map((question) => 
                    Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.orange[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.orange[200]!),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.quiz, color: Colors.orange[700], size: 20),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              question.toString(),
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ).toList(),
                  const SizedBox(height: 24),
                ],
                
                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          // Take quiz
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Quiz feature coming soon!')),
                          );
                        },
                        icon: const Icon(Icons.quiz),
                        label: const Text('Take Quiz'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _getCategoryColor(),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          // Next lesson
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Next lesson feature coming soon!')),
                          );
                        },
                        icon: const Icon(Icons.arrow_forward),
                        label: const Text('Next Lesson'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: _getCategoryColor(),
                          side: BorderSide(color: _getCategoryColor()),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Color _getCategoryColor() {
    switch (widget.category) {
      case 'NCERT':
        return const Color(0xFF4CAF50);
      case 'UPSC':
        return const Color(0xFF2196F3);
      case 'AI/ML':
        return const Color(0xFF9C27B0);
      case 'JEE/NEET':
        return const Color(0xFFE91E63);
      case 'GATE':
        return const Color(0xFF607D8B);
      case 'Programming':
        return const Color(0xFFFF9800);
      default:
        return const Color(0xFF667eea);
    }
  }

  IconData _getCategoryIcon() {
    switch (widget.category) {
      case 'NCERT':
        return Icons.school;
      case 'UPSC':
        return Icons.account_balance;
      case 'AI/ML':
        return Icons.psychology;
      case 'JEE/NEET':
        return Icons.science;
      case 'GATE':
        return Icons.engineering;
      case 'Programming':
        return Icons.code;
      default:
        return Icons.book;
    }
  }
}