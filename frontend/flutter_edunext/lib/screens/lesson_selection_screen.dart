import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/lesson_provider.dart';
import 'lesson_screen.dart';

class LessonSelectionScreen extends StatefulWidget {
  final String category;
  
  const LessonSelectionScreen({super.key, required this.category});

  @override
  State<LessonSelectionScreen> createState() => _LessonSelectionScreenState();
}

class _LessonSelectionScreenState extends State<LessonSelectionScreen> {
  String _selectedBoard = 'NCERT';
  String _selectedClass = 'Class 10';
  String _selectedSubject = 'Math';
  String _selectedChapter = 'Algebra';
  String _selectedLevel = 'beginner';

  // Dynamic content based on category
  Map<String, List<String>> get _boardClasses {
    switch (widget.category) {
      case 'NCERT':
        return {
          'NCERT': ['Class 6', 'Class 7', 'Class 8', 'Class 9', 'Class 10', 'Class 11', 'Class 12'],
        };
      case 'UPSC':
        return {
          'UPSC': ['Prelims', 'Mains', 'Interview'],
        };
      case 'AI/ML':
        return {
          'AI/ML': ['Beginner', 'Intermediate', 'Advanced', 'Expert'],
        };
      case 'JEE/NEET':
        return {
          'JEE': ['Class 11', 'Class 12', 'Dropper'],
          'NEET': ['Class 11', 'Class 12', 'Dropper'],
        };
      case 'GATE':
        return {
          'GATE': ['Computer Science', 'Mechanical', 'Electrical', 'Civil', 'Electronics'],
        };
      default:
        return {
          'General': ['Beginner', 'Intermediate', 'Advanced'],
        };
    }
  }

  Map<String, List<String>> get _classSubjects {
    switch (widget.category) {
      case 'NCERT':
        return {
          'Class 6': ['Math', 'Science', 'English', 'Social Studies', 'Hindi'],
          'Class 7': ['Math', 'Science', 'English', 'Social Studies', 'Hindi'],
          'Class 8': ['Math', 'Science', 'English', 'Social Studies', 'Hindi'],
          'Class 9': ['Math', 'Science', 'English', 'Social Studies', 'Hindi', 'Computer Science'],
          'Class 10': ['Math', 'Science', 'English', 'Social Studies', 'Hindi', 'Computer Science'],
          'Class 11': ['Math', 'Physics', 'Chemistry', 'Biology', 'English', 'Computer Science', 'Economics'],
          'Class 12': ['Math', 'Physics', 'Chemistry', 'Biology', 'English', 'Computer Science', 'Economics'],
        };
      case 'UPSC':
        return {
          'Prelims': ['General Studies', 'CSAT'],
          'Mains': ['Essay', 'General Studies I', 'General Studies II', 'General Studies III', 'General Studies IV', 'Optional Subject'],
          'Interview': ['Personality Test', 'Current Affairs', 'Ethics'],
        };
      case 'AI/ML':
        return {
          'Beginner': ['Python Basics', 'Data Types', 'Control Structures', 'Functions'],
          'Intermediate': ['Machine Learning', 'Data Analysis', 'Visualization', 'Statistics'],
          'Advanced': ['Deep Learning', 'Neural Networks', 'Computer Vision', 'NLP'],
          'Expert': ['Research Papers', 'Advanced Algorithms', 'Model Deployment', 'Production Systems'],
        };
      case 'JEE/NEET':
        return {
          'Class 11': ['Physics', 'Chemistry', 'Math/Biology'],
          'Class 12': ['Physics', 'Chemistry', 'Math/Biology'],
          'Dropper': ['Complete Syllabus', 'Mock Tests', 'Previous Year Papers'],
        };
      case 'GATE':
        return {
          'Computer Science': ['Data Structures', 'Algorithms', 'Operating Systems', 'Database Systems'],
          'Mechanical': ['Thermodynamics', 'Fluid Mechanics', 'Machine Design', 'Manufacturing'],
          'Electrical': ['Circuit Analysis', 'Power Systems', 'Control Systems', 'Electronics'],
          'Civil': ['Structural Analysis', 'Geotechnical', 'Transportation', 'Environmental'],
          'Electronics': ['Digital Electronics', 'Analog Circuits', 'Communication', 'Signals'],
        };
      default:
        return {
          'Beginner': ['Introduction', 'Basics', 'Fundamentals'],
          'Intermediate': ['Advanced Topics', 'Applications', 'Case Studies'],
          'Advanced': ['Expert Level', 'Research', 'Implementation'],
        };
    }
  }

  Map<String, List<String>> get _subjectChapters {
    switch (widget.category) {
      case 'NCERT':
        return {
          'Math': ['Algebra', 'Geometry', 'Trigonometry', 'Calculus', 'Statistics', 'Probability'],
          'Science': ['Physics', 'Chemistry', 'Biology', 'Environmental Science'],
          'English': ['Literature', 'Grammar', 'Writing Skills', 'Reading Comprehension'],
          'Social Studies': ['History', 'Geography', 'Civics', 'Economics'],
          'Physics': ['Mechanics', 'Thermodynamics', 'Waves', 'Electricity', 'Magnetism'],
          'Chemistry': ['Atomic Structure', 'Chemical Bonding', 'Organic Chemistry', 'Inorganic Chemistry'],
          'Biology': ['Cell Biology', 'Genetics', 'Evolution', 'Ecology', 'Human Physiology'],
        };
      case 'UPSC':
        return {
          'General Studies': ['History', 'Geography', 'Polity', 'Economy', 'Science & Technology', 'Environment'],
          'CSAT': ['Comprehension', 'Logical Reasoning', 'Analytical Ability', 'Decision Making'],
          'Essay': ['Social Issues', 'Economic Issues', 'International Relations', 'Philosophy'],
          'Optional Subject': ['Public Administration', 'Sociology', 'Political Science', 'History'],
        };
      case 'AI/ML':
        return {
          'Python Basics': ['Variables', 'Data Types', 'Control Flow', 'Functions', 'Modules'],
          'Machine Learning': ['Supervised Learning', 'Unsupervised Learning', 'Model Evaluation', 'Feature Engineering'],
          'Deep Learning': ['Neural Networks', 'CNN', 'RNN', 'Transformers', 'GANs'],
          'Data Analysis': ['Pandas', 'NumPy', 'Matplotlib', 'Seaborn', 'Statistical Analysis'],
        };
      case 'JEE/NEET':
        return {
          'Physics': ['Mechanics', 'Thermodynamics', 'Waves', 'Electricity', 'Magnetism', 'Optics'],
          'Chemistry': ['Physical Chemistry', 'Organic Chemistry', 'Inorganic Chemistry', 'Biochemistry'],
          'Math': ['Algebra', 'Calculus', 'Coordinate Geometry', 'Trigonometry', 'Probability'],
          'Biology': ['Botany', 'Zoology', 'Cell Biology', 'Genetics', 'Evolution', 'Ecology'],
        };
      case 'GATE':
        return {
          'Data Structures': ['Arrays', 'Linked Lists', 'Stacks', 'Queues', 'Trees', 'Graphs'],
          'Algorithms': ['Sorting', 'Searching', 'Dynamic Programming', 'Greedy', 'Graph Algorithms'],
          'Operating Systems': ['Process Management', 'Memory Management', 'File Systems', 'Synchronization'],
          'Database Systems': ['ER Model', 'SQL', 'Normalization', 'Transactions', 'Indexing'],
        };
      default:
        return {
          'Introduction': ['Overview', 'Basics', 'Getting Started'],
          'Advanced Topics': ['Complex Concepts', 'Real-world Applications'],
          'Expert Level': ['Research', 'Implementation', 'Best Practices'],
        };
    }
  }

  @override
  void initState() {
    super.initState();
    // Set default values based on category
    _selectedBoard = _boardClasses.keys.first;
    _selectedClass = _boardClasses[_selectedBoard]!.first;
    _selectedSubject = _classSubjects[_selectedClass]!.first;
    _selectedChapter = _subjectChapters[_selectedSubject]!.first;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.category} Learning Path'),
        backgroundColor: const Color(0xFF667eea),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Category Info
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
                          widget.category,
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
                    _getCategoryDescription(),
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Selection Form
            const Text(
              'Select Your Learning Path',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
            
            // Board Selection
            _buildDropdown(
              'Board/Level',
              _selectedBoard,
              _boardClasses.keys.toList(),
              (value) {
                setState(() {
                  _selectedBoard = value!;
                  _selectedClass = _boardClasses[_selectedBoard]!.first;
                  _selectedSubject = _classSubjects[_selectedClass]!.first;
                  _selectedChapter = _subjectChapters[_selectedSubject]!.first;
                });
              },
            ),
            
            const SizedBox(height: 16),
            
            // Class Selection
            _buildDropdown(
              'Class/Stage',
              _selectedClass,
              _boardClasses[_selectedBoard]!,
              (value) {
                setState(() {
                  _selectedClass = value!;
                  _selectedSubject = _classSubjects[_selectedClass]!.first;
                  _selectedChapter = _subjectChapters[_selectedSubject]!.first;
                });
              },
            ),
            
            const SizedBox(height: 16),
            
            // Subject Selection
            _buildDropdown(
              'Subject',
              _selectedSubject,
              _classSubjects[_selectedClass]!,
              (value) {
                setState(() {
                  _selectedSubject = value!;
                  _selectedChapter = _subjectChapters[_selectedSubject]!.first;
                });
              },
            ),
            
            const SizedBox(height: 16),
            
            // Chapter Selection
            _buildDropdown(
              'Chapter/Topic',
              _selectedChapter,
              _subjectChapters[_selectedSubject]!,
              (value) {
                setState(() {
                  _selectedChapter = value!;
                });
              },
            ),
            
            const SizedBox(height: 16),
            
            // Level Selection
            _buildDropdown(
              'Difficulty Level',
              _selectedLevel,
              ['beginner', 'intermediate', 'advanced'],
              (value) {
                setState(() {
                  _selectedLevel = value!;
                });
              },
            ),
            
            const SizedBox(height: 32),
            
            // Start Learning Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LessonScreen(
                        title: '$_selectedSubject - $_selectedChapter',
                        level: _selectedLevel,
                        category: widget.category,
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.play_arrow),
                label: const Text(
                  'Start Learning',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _getCategoryColor(),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown(
    String label,
    String value,
    List<String> items,
    ValueChanged<String?> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[300]!),
            borderRadius: BorderRadius.circular(12),
          ),
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            underline: const SizedBox(),
            items: items.map((String item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(item),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        ),
      ],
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
      default:
        return Icons.book;
    }
  }

  String _getCategoryDescription() {
    switch (widget.category) {
      case 'NCERT':
        return 'Comprehensive school education curriculum covering all subjects from Class 6 to 12';
      case 'UPSC':
        return 'Complete preparation for Civil Services Examination including Prelims, Mains, and Interview';
      case 'AI/ML':
        return 'Learn Artificial Intelligence and Machine Learning from basics to advanced concepts';
      case 'JEE/NEET':
        return 'Engineering and Medical entrance exam preparation with comprehensive study material';
      case 'GATE':
        return 'Graduate Aptitude Test in Engineering preparation for various engineering disciplines';
      default:
        return 'Explore and learn various topics at your own pace';
    }
  }
}