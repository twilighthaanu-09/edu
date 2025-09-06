import 'package:flutter/foundation.dart';
import '../services/api_service.dart';

class QuizProvider with ChangeNotifier {
  Map<String, dynamic>? _currentQuiz;
  bool _isLoading = false;
  String? _error;
  int _currentQuestionIndex = 0;
  List<int> _userAnswers = [];

  Map<String, dynamic>? get currentQuiz => _currentQuiz;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get currentQuestionIndex => _currentQuestionIndex;
  List<int> get userAnswers => _userAnswers;

  List<Map<String, dynamic>> get mcqs => 
      _currentQuiz?['mcqs']?.cast<Map<String, dynamic>>() ?? [];

  int get totalQuestions => mcqs.length;

  Future<void> generateQuiz({
    required String topic,
    String level = 'beginner',
    int n = 10,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await ApiService.generateQuiz(
        topic: topic,
        level: level,
        n: n,
      );
      
      _currentQuiz = result['quiz'];
      _currentQuestionIndex = 0;
      _userAnswers = List.filled(totalQuestions, -1);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void answerQuestion(int questionIndex, int answerIndex) {
    if (questionIndex < _userAnswers.length) {
      _userAnswers[questionIndex] = answerIndex;
      notifyListeners();
    }
  }

  void nextQuestion() {
    if (_currentQuestionIndex < totalQuestions - 1) {
      _currentQuestionIndex++;
      notifyListeners();
    }
  }

  void previousQuestion() {
    if (_currentQuestionIndex > 0) {
      _currentQuestionIndex--;
      notifyListeners();
    }
  }

  int getScore() {
    int score = 0;
    for (int i = 0; i < mcqs.length && i < _userAnswers.length; i++) {
      if (_userAnswers[i] == mcqs[i]['answer_index']) {
        score++;
      }
    }
    return score;
  }

  void clearQuiz() {
    _currentQuiz = null;
    _error = null;
    _currentQuestionIndex = 0;
    _userAnswers = [];
    notifyListeners();
  }
}
