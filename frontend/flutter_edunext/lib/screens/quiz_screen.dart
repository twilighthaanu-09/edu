import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/quiz_provider.dart';

class QuizScreen extends StatefulWidget {
  final String topic;
  final String level;
  final int questionCount;

  const QuizScreen({
    super.key, 
    required this.topic,
    this.level = 'beginner',
    this.questionCount = 10,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<QuizProvider>().generateQuiz(
        topic: widget.topic,
        level: widget.level,
        n: widget.questionCount,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.topic} Quiz'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Consumer<QuizProvider>(
        builder: (context, quizProvider, child) {
          if (quizProvider.isLoading) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Generating quiz...'),
                ],
              ),
            );
          }

          if (quizProvider.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text('Error: ${quizProvider.error}'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      quizProvider.generateQuiz(topic: widget.topic);
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final quiz = quizProvider.currentQuiz;
          if (quiz == null || quizProvider.mcqs.isEmpty) {
            return const Center(child: Text('No quiz available'));
          }

          return Column(
            children: [
              // Progress indicator
              Container(
                padding: const EdgeInsets.all(16),
                child: LinearProgressIndicator(
                  value: (quizProvider.currentQuestionIndex + 1) / quizProvider.totalQuestions,
                ),
              ),
              // Question counter
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Question ${quizProvider.currentQuestionIndex + 1} of ${quizProvider.totalQuestions}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 16),
              // Question content
              Expanded(
                child: _buildQuestion(quizProvider),
              ),
              // Navigation buttons
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton(
                      onPressed: quizProvider.currentQuestionIndex > 0
                          ? () => quizProvider.previousQuestion()
                          : null,
                      child: const Text('Previous'),
                    ),
                    ElevatedButton(
                      onPressed: quizProvider.currentQuestionIndex < quizProvider.totalQuestions - 1
                          ? () => quizProvider.nextQuestion()
                          : () => _showResults(context, quizProvider),
                      child: Text(quizProvider.currentQuestionIndex < quizProvider.totalQuestions - 1
                          ? 'Next'
                          : 'Finish'),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildQuestion(QuizProvider quizProvider) {
    final mcqs = quizProvider.mcqs;
    final currentIndex = quizProvider.currentQuestionIndex;
    
    if (currentIndex >= mcqs.length) {
      return const Center(child: Text('No more questions'));
    }

    final question = mcqs[currentIndex];
    final userAnswer = quizProvider.userAnswers[currentIndex];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                question['q'] ?? 'No question',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ...List.generate(
                (question['options'] as List?)?.length ?? 0,
                (index) => RadioListTile<int>(
                  title: Text((question['options'] as List)[index].toString()),
                  value: index,
                  groupValue: userAnswer,
                  onChanged: (value) {
                    if (value != null) {
                      quizProvider.answerQuestion(currentIndex, value);
                    }
                  },
                ),
              ),
              const SizedBox(height: 16),
              if (userAnswer != -1)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Explanation:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(question['explanation'] ?? 'No explanation available'),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _showResults(BuildContext context, QuizProvider quizProvider) {
    final score = quizProvider.getScore();
    final total = quizProvider.totalQuestions;
    final percentage = (score / total * 100).round();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Quiz Results'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Score: $score out of $total'),
            Text('Percentage: $percentage%'),
            const SizedBox(height: 16),
            Text(
              percentage >= 70 ? 'Great job! 🎉' : 'Keep practicing! 💪',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: percentage >= 70 ? Colors.green : Colors.orange,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              quizProvider.clearQuiz();
              Navigator.of(context).pop();
            },
            child: const Text('Done'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              quizProvider.generateQuiz(topic: widget.topic);
            },
            child: const Text('Retake'),
          ),
        ],
      ),
    );
  }
}
