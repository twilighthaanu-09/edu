import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/quiz_provider.dart';
import 'quiz_screen.dart';

class QuizSelectionScreen extends StatefulWidget {
  const QuizSelectionScreen({super.key});

  @override
  State<QuizSelectionScreen> createState() => _QuizSelectionScreenState();
}

class _QuizSelectionScreenState extends State<QuizSelectionScreen> {
  String _selectedCategory = 'Programming';
  String _selectedTopic = 'Python Programming';
  String _selectedLevel = 'beginner';
  int _selectedQuestionCount = 10;

  final Map<String, List<String>> _categoryTopics = {
    'Programming': [
      'Python Programming',
      'Java Programming',
      'C Programming',
      'JavaScript',
      'Data Structures',
      'Algorithms',
      'Web Development',
      'Mobile Development',
    ],
    'Mathematics': [
      'Algebra',
      'Geometry',
      'Trigonometry',
      'Calculus',
      'Statistics',
      'Probability',
      'Linear Algebra',
      'Differential Equations',
    ],
    'Science': [
      'Physics',
      'Chemistry',
      'Biology',
      'Environmental Science',
      'Astronomy',
      'Earth Science',
    ],
    'General Knowledge': [
      'History',
      'Geography',
      'Current Affairs',
      'Literature',
      'Art & Culture',
      'Sports',
    ],
    'Exam Preparation': [
      'UPSC Prelims',
      'SSC CGL',
      'Banking Exams',
      'Railway Exams',
      'Defense Exams',
      'Teaching Exams',
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Quiz'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Category Selection
            _buildSectionTitle('Select Category'),
            _buildDropdown(
              value: _selectedCategory,
              items: _categoryTopics.keys.toList(),
              onChanged: (value) {
                setState(() {
                  _selectedCategory = value!;
                  _selectedTopic = _categoryTopics[value]!.first;
                });
              },
            ),
            
            const SizedBox(height: 24),
            
            // Topic Selection
            _buildSectionTitle('Select Topic'),
            _buildDropdown(
              value: _selectedTopic,
              items: _categoryTopics[_selectedCategory]!,
              onChanged: (value) {
                setState(() {
                  _selectedTopic = value!;
                });
              },
            ),
            
            const SizedBox(height: 24),
            
            // Level Selection
            _buildSectionTitle('Select Difficulty Level'),
            _buildDropdown(
              value: _selectedLevel,
              items: ['beginner', 'intermediate', 'advanced'],
              onChanged: (value) {
                setState(() {
                  _selectedLevel = value!;
                });
              },
            ),
            
            const SizedBox(height: 24),
            
            // Question Count Selection
            _buildSectionTitle('Number of Questions'),
            _buildQuestionCountSelector(),
            
            const SizedBox(height: 32),
            
            // Generate Quiz Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                onPressed: () => _generateQuiz(context),
                icon: const Icon(Icons.quiz),
                label: const Text(
                  'Start Quiz',
                  style: TextStyle(fontSize: 18),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Quick Quiz Cards
            const Text(
              'Quick Quizzes',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.2,
              children: [
                _buildQuickQuizCard(
                  'Math Quiz',
                  '10 Questions',
                  Icons.calculate,
                  Colors.blue,
                  () => _startQuickQuiz('Math', 'beginner', 10),
                ),
                _buildQuickQuizCard(
                  'Science Quiz',
                  '15 Questions',
                  Icons.science,
                  Colors.green,
                  () => _startQuickQuiz('Science', 'intermediate', 15),
                ),
                _buildQuickQuizCard(
                  'Programming Quiz',
                  '20 Questions',
                  Icons.code,
                  Colors.orange,
                  () => _startQuickQuiz('Programming', 'advanced', 20),
                ),
                _buildQuickQuizCard(
                  'GK Quiz',
                  '25 Questions',
                  Icons.public,
                  Colors.purple,
                  () => _startQuickQuiz('General Knowledge', 'beginner', 25),
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // Recent Quiz Results
            _buildRecentResults(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildDropdown({
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: DropdownButton<String>(
        value: value,
        isExpanded: true,
        underline: const SizedBox(),
        items: items.map((String item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Text(
              item,
              style: const TextStyle(fontSize: 16),
            ),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildQuestionCountSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: _selectedQuestionCount > 5
                ? () => setState(() => _selectedQuestionCount -= 5)
                : null,
            icon: const Icon(Icons.remove),
          ),
          Expanded(
            child: Text(
              '$_selectedQuestionCount Questions',
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ),
          IconButton(
            onPressed: _selectedQuestionCount < 50
                ? () => setState(() => _selectedQuestionCount += 5)
                : null,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickQuizCard(
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              colors: [color.withOpacity(0.1), color.withOpacity(0.05)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 32),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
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

  Widget _buildRecentResults() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recent Quiz Results',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Python Programming Quiz'),
                    Text('85%', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                  ],
                ),
                const SizedBox(height: 8),
                const LinearProgressIndicator(
                  value: 0.85,
                  backgroundColor: Colors.grey,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
                ),
                const SizedBox(height: 8),
                Text(
                  'Completed 2 days ago',
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Math Quiz'),
                    Text('72%', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.orange)),
                  ],
                ),
                const SizedBox(height: 8),
                const LinearProgressIndicator(
                  value: 0.72,
                  backgroundColor: Colors.grey,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.orange),
                ),
                const SizedBox(height: 8),
                Text(
                  'Completed 1 week ago',
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _generateQuiz(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => QuizScreen(
          topic: _selectedTopic,
          level: _selectedLevel,
          questionCount: _selectedQuestionCount,
        ),
      ),
    );
  }

  void _startQuickQuiz(String topic, String level, int questionCount) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => QuizScreen(
          topic: topic,
          level: level,
          questionCount: questionCount,
        ),
      ),
    );
  }
}
