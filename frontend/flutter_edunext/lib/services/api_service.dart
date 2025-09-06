import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://localhost:8000/api';
  
  // Lesson API
  static Future<Map<String, dynamic>> generateLesson({
    required String board,
    required String classOrExam,
    required String subject,
    required String chapter,
    String level = 'beginner',
    String userId = 'flutter_user',
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/lesson'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'board': board,
          'class_or_exam': classOrExam,
          'subject': subject,
          'chapter': chapter,
          'level': level,
          'user_id': userId,
        }),
      );
      
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to generate lesson: ${response.statusCode}');
      }
    } catch (e) {
      // Return mock data if API is unavailable
      return {
        'cached': false,
        'lesson': {
          'title': chapter,
          'summary': 'Mock lesson summary - API unavailable',
          'sections': [
            {
              'heading': 'Introduction',
              'content': 'This is a mock lesson content. The backend API is not available.',
            },
            {
              'heading': 'Key Concepts',
              'content': 'Key concepts will be loaded when the API is available.',
            }
          ],
          'key_concepts': ['Mock concept 1', 'Mock concept 2'],
          'example_problems': [
            {
              'problem': 'Sample problem',
              'solution': 'Sample solution'
            }
          ],
          'practice_questions': ['Sample practice question']
        }
      };
    }
  }
  
  // Quiz API
  static Future<Map<String, dynamic>> generateQuiz({
    required String topic,
    String level = 'beginner',
    int n = 10,
    String userId = 'flutter_user',
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/quiz'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'topic': topic,
          'level': level,
          'n': n,
          'user_id': userId,
        }),
      );
      
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to generate quiz: ${response.statusCode}');
      }
    } catch (e) {
      // Return mock data if API is unavailable
      return {
        'cached': false,
        'quiz': {
          'mcqs': [
            {
              'q': 'What is 2 + 2?',
              'options': ['3', '4', '5', '6'],
              'answer_index': 1,
              'explanation': '2 + 2 equals 4',
              'difficulty': 'easy'
            }
          ],
          'short': [],
          'coding': []
        }
      };
    }
  }
  
  // Tutor API
  static Future<Map<String, dynamic>> chatWithTutor({
    required String message,
    String? sessionId,
    String userId = 'flutter_user',
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/tutor'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'message': message,
          'session_id': sessionId,
          'user_id': userId,
        }),
      );
      
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to chat with tutor: ${response.statusCode}');
      }
    } catch (e) {
      // Return mock data if API is unavailable
      return {
        'session_id': sessionId,
        'reply': 'Mock AI Tutor: I am currently offline. Please check your connection and try again.',
        'user_id': userId
      };
    }
  }
}
