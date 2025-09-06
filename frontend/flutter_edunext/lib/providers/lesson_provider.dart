import 'package:flutter/foundation.dart';
import '../services/api_service.dart';

class LessonProvider with ChangeNotifier {
  Map<String, dynamic>? _lesson;
  bool _isLoading = false;
  String? _error;

  Map<String, dynamic>? get lesson => _lesson;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> generateLesson(String category, String title, String level) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // For now, generate mock lesson data based on category
      await Future.delayed(const Duration(seconds: 2)); // Simulate API call
      
      _lesson = _generateMockLesson(category, title, level);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Map<String, dynamic> _generateMockLesson(String category, String title, String level) {
    switch (category) {
      case 'NCERT':
        return {
          'title': title,
          'summary': 'Comprehensive NCERT lesson covering all important concepts with examples and practice questions.',
          'sections': [
            {
              'heading': 'Introduction',
              'content': 'This lesson covers the fundamental concepts of $title. We will start with basic definitions and gradually move to more complex topics.',
            },
            {
              'heading': 'Key Concepts',
              'content': 'Understanding the core principles is essential for mastering this topic. We will explore each concept in detail.',
            },
            {
              'heading': 'Examples and Applications',
              'content': 'Real-world examples help in better understanding. We will see how these concepts apply in practical situations.',
            },
          ],
          'key_concepts': [
            'Basic definitions and terminology',
            'Fundamental principles',
            'Important formulas and equations',
            'Common applications',
          ],
          'example_problems': [
            {
              'problem': 'Solve the given problem step by step.',
              'solution': 'Here is the detailed solution with explanations for each step.',
            },
            {
              'problem': 'Apply the concept to solve this real-world scenario.',
              'solution': 'Step-by-step solution showing practical application.',
            },
          ],
          'practice_questions': [
            'What is the main concept discussed in this lesson?',
            'How would you apply this knowledge in a real situation?',
            'What are the key takeaways from this topic?',
            'Can you explain the relationship between different concepts?',
          ],
        };
      case 'UPSC':
        return {
          'title': title,
          'summary': 'Comprehensive UPSC preparation material covering all aspects of the topic with current affairs integration.',
          'sections': [
            {
              'heading': 'Syllabus Coverage',
              'content': 'Complete coverage of the UPSC syllabus for $title including all relevant topics and subtopics.',
            },
            {
              'heading': 'Current Affairs Integration',
              'content': 'Latest developments and current affairs related to this topic for better understanding and exam preparation.',
            },
            {
              'heading': 'Answer Writing Practice',
              'content': 'Structured approach to answer writing with examples and practice questions for mains examination.',
            },
          ],
          'key_concepts': [
            'Core concepts and definitions',
            'Historical background and evolution',
            'Current status and recent developments',
            'Government policies and schemes',
            'International perspective',
          ],
          'example_problems': [
            {
              'problem': 'Write a comprehensive answer on the given topic.',
              'solution': 'Structured answer with introduction, body, and conclusion following UPSC guidelines.',
            },
          ],
          'practice_questions': [
            'Discuss the significance of this topic in current context.',
            'Analyze the government policies related to this subject.',
            'Compare and contrast different approaches to this issue.',
            'Evaluate the impact of recent developments.',
          ],
        };
      case 'AI/ML':
        return {
          'title': title,
          'summary': 'Hands-on AI/ML lesson with practical coding examples and real-world applications.',
          'sections': [
            {
              'heading': 'Theory and Concepts',
              'content': 'Understanding the mathematical and theoretical foundations of $title in AI/ML.',
            },
            {
              'heading': 'Implementation',
              'content': 'Practical implementation using Python and popular ML libraries with code examples.',
            },
            {
              'heading': 'Real-world Applications',
              'content': 'Case studies and real-world applications of this AI/ML concept.',
            },
          ],
          'key_concepts': [
            'Mathematical foundations',
            'Algorithm implementation',
            'Data preprocessing techniques',
            'Model evaluation and validation',
            'Deployment considerations',
          ],
          'example_problems': [
            {
              'problem': 'Implement the algorithm using Python.',
              'solution': 'Complete Python code with explanations and best practices.',
            },
            {
              'problem': 'Optimize the model for better performance.',
              'solution': 'Step-by-step optimization techniques and code improvements.',
            },
          ],
          'practice_questions': [
            'Explain the algorithm in your own words.',
            'What are the advantages and limitations of this approach?',
            'How would you handle different types of data?',
            'What are the ethical considerations in this context?',
          ],
        };
      case 'Programming':
        return {
          'title': title,
          'summary': 'Comprehensive programming lesson with hands-on coding exercises and best practices.',
          'sections': [
            {
              'heading': 'Syntax and Basics',
              'content': 'Understanding the syntax and basic concepts of $title programming.',
            },
            {
              'heading': 'Advanced Concepts',
              'content': 'Advanced programming concepts and techniques for efficient coding.',
            },
            {
              'heading': 'Best Practices',
              'content': 'Coding best practices, debugging techniques, and performance optimization.',
            },
          ],
          'key_concepts': [
            'Syntax and data types',
            'Control structures and functions',
            'Object-oriented programming',
            'Error handling and debugging',
            'Performance optimization',
          ],
          'example_problems': [
            {
              'problem': 'Write a program to solve this problem.',
              'solution': 'Complete code solution with comments and explanations.',
            },
            {
              'problem': 'Optimize this code for better performance.',
              'solution': 'Optimized version with performance improvements and explanations.',
            },
          ],
          'practice_questions': [
            'Explain the code logic step by step.',
            'What are the time and space complexities?',
            'How would you handle edge cases?',
            'What improvements can be made to this code?',
          ],
        };
      default:
        return {
          'title': title,
          'summary': 'Comprehensive lesson covering all important aspects of $title.',
          'sections': [
            {
              'heading': 'Introduction',
              'content': 'Introduction to $title with basic concepts and definitions.',
            },
            {
              'heading': 'Main Content',
              'content': 'Detailed explanation of the main topics and concepts.',
            },
            {
              'heading': 'Summary',
              'content': 'Summary of key points and important takeaways.',
            },
          ],
          'key_concepts': [
            'Basic concepts',
            'Important principles',
            'Key applications',
            'Common challenges',
          ],
          'example_problems': [
            {
              'problem': 'Example problem related to the topic.',
              'solution': 'Detailed solution with step-by-step explanation.',
            },
          ],
          'practice_questions': [
            'What are the main concepts covered?',
            'How would you apply this knowledge?',
            'What are the key takeaways?',
            'What questions do you have about this topic?',
          ],
        };
    }
  }

  void clearLesson() {
    _lesson = null;
    _error = null;
    notifyListeners();
  }
}