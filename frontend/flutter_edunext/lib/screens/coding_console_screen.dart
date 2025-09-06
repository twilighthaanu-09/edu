import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CodingConsoleScreen extends StatefulWidget {
  const CodingConsoleScreen({super.key});

  @override
  State<CodingConsoleScreen> createState() => _CodingConsoleScreenState();
}

class _CodingConsoleScreenState extends State<CodingConsoleScreen> {
  final TextEditingController _codeController = TextEditingController();
  final TextEditingController _inputController = TextEditingController();
  String _output = '';
  String _selectedLanguage = 'Python';
  bool _isRunning = false;

  final List<String> _languages = [
    'Python',
    'JavaScript',
    'Java',
    'C++',
    'C',
    'C#',
    'Go',
    'Rust',
  ];

  final Map<String, String> _defaultCode = {
    'Python': '''# Welcome to Python Console
print("Hello, World!")

# Try some basic operations
a = 10
b = 20
print(f"Sum: {a + b}")

# List operations
numbers = [1, 2, 3, 4, 5]
print(f"Numbers: {numbers}")

# Loop example
for i in range(5):
    print(f"Count: {i}")''',
    'JavaScript': '''// Welcome to JavaScript Console
console.log("Hello, World!");

// Try some basic operations
let a = 10;
let b = 20;
console.log("Sum: " + (a + b));

// Array operations
let numbers = [1, 2, 3, 4, 5];
console.log("Numbers: " + numbers);

// Loop example
for (let i = 0; i < 5; i++) {
    console.log("Count: " + i);
}''',
    'Java': '''// Welcome to Java Console
public class Main {
    public static void main(String[] args) {
        System.out.println("Hello, World!");
        
        // Try some basic operations
        int a = 10;
        int b = 20;
        System.out.println("Sum: " + (a + b));
        
        // Array operations
        int[] numbers = {1, 2, 3, 4, 5};
        System.out.println("Numbers: " + java.util.Arrays.toString(numbers));
        
        // Loop example
        for (int i = 0; i < 5; i++) {
            System.out.println("Count: " + i);
        }
    }
}''',
    'C++': '''// Welcome to C++ Console
#include <iostream>
#include <vector>
using namespace std;

int main() {
    cout << "Hello, World!" << endl;
    
    // Try some basic operations
    int a = 10;
    int b = 20;
    cout << "Sum: " << (a + b) << endl;
    
    // Vector operations
    vector<int> numbers = {1, 2, 3, 4, 5};
    cout << "Numbers: ";
    for (int num : numbers) {
        cout << num << " ";
    }
    cout << endl;
    
    // Loop example
    for (int i = 0; i < 5; i++) {
        cout << "Count: " << i << endl;
    }
    
    return 0;
}''',
  };

  @override
  void initState() {
    super.initState();
    _loadDefaultCode();
  }

  void _loadDefaultCode() {
    _codeController.text = _defaultCode[_selectedLanguage] ?? '';
  }

  void _onLanguageChanged(String? language) {
    if (language != null) {
      setState(() {
        _selectedLanguage = language;
        _loadDefaultCode();
        _output = '';
      });
    }
  }

  Future<void> _runCode() async {
    if (_codeController.text.trim().isEmpty) return;

    setState(() {
      _isRunning = true;
      _output = '';
    });

    // Simulate code execution
    await Future.delayed(const Duration(seconds: 2));

    // Mock output based on language
    String mockOutput = _generateMockOutput();
    
    setState(() {
      _output = mockOutput;
      _isRunning = false;
    });
  }

  String _generateMockOutput() {
    switch (_selectedLanguage) {
      case 'Python':
        return '''Hello, World!
Sum: 30
Numbers: [1, 2, 3, 4, 5]
Count: 0
Count: 1
Count: 2
Count: 3
Count: 4

Process finished with exit code 0''';
      case 'JavaScript':
        return '''Hello, World!
Sum: 30
Numbers: 1,2,3,4,5
Count: 0
Count: 1
Count: 2
Count: 3
Count: 4

Execution completed successfully''';
      case 'Java':
        return '''Hello, World!
Sum: 30
Numbers: [1, 2, 3, 4, 5]
Count: 0
Count: 1
Count: 2
Count: 3
Count: 4

Process finished with exit code 0''';
      case 'C++':
        return '''Hello, World!
Sum: 30
Numbers: 1 2 3 4 5 
Count: 0
Count: 1
Count: 2
Count: 3
Count: 4

Process finished with exit code 0''';
      default:
        return 'Code executed successfully!';
    }
  }

  void _clearCode() {
    setState(() {
      _codeController.clear();
      _output = '';
    });
  }

  void _clearOutput() {
    setState(() {
      _output = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Coding Console'),
        backgroundColor: const Color(0xFFFF9800),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: _clearCode,
            icon: const Icon(Icons.clear_all),
            tooltip: 'Clear Code',
          ),
        ],
      ),
      body: Column(
        children: [
          // Language Selection
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.grey[100],
            child: Row(
              children: [
                const Text(
                  'Language: ',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: DropdownButton<String>(
                    value: _selectedLanguage,
                    isExpanded: true,
                    items: _languages.map((String language) {
                      return DropdownMenuItem<String>(
                        value: language,
                        child: Text(language),
                      );
                    }).toList(),
                    onChanged: _onLanguageChanged,
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton.icon(
                  onPressed: _isRunning ? null : _runCode,
                  icon: _isRunning
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.play_arrow),
                  label: Text(_isRunning ? 'Running...' : 'Run'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4CAF50),
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          
          // Code Editor
          Expanded(
            flex: 3,
            child: Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(8),
                        topRight: Radius.circular(8),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.code, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          'Code Editor - $_selectedLanguage',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: _clearCode,
                          icon: const Icon(Icons.clear, size: 20),
                          tooltip: 'Clear',
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: TextField(
                      controller: _codeController,
                      maxLines: null,
                      expands: true,
                      textAlignVertical: TextAlignVertical.top,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 14,
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.all(12),
                        hintText: 'Write your code here...',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Output Console
          Expanded(
            flex: 2,
            child: Container(
              margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(8),
                        topRight: Radius.circular(8),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.terminal, color: Colors.white, size: 20),
                        const SizedBox(width: 8),
                        const Text(
                          'Output Console',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: _clearOutput,
                          icon: const Icon(Icons.clear, color: Colors.white, size: 20),
                          tooltip: 'Clear Output',
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      child: SingleChildScrollView(
                        child: Text(
                          _output.isEmpty ? 'Output will appear here...' : _output,
                          style: const TextStyle(
                            color: Colors.green,
                            fontFamily: 'monospace',
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _codeController.dispose();
    _inputController.dispose();
    super.dispose();
  }
}
