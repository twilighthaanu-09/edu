import 'package:flutter/material.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  String _selectedCategory = 'Overall';
  String _selectedTimeframe = 'This Month';

  final List<String> _categories = [
    'Overall',
    'Math',
    'Science',
    'Programming',
    'General Knowledge',
  ];

  final List<String> _timeframes = [
    'This Week',
    'This Month',
    'All Time',
  ];

  final List<LeaderboardEntry> _leaderboardData = [
    LeaderboardEntry(
      rank: 1,
      name: 'Alice Johnson',
      score: 2450,
      avatar: 'AJ',
      category: 'Overall',
    ),
    LeaderboardEntry(
      rank: 2,
      name: 'Bob Smith',
      score: 2380,
      avatar: 'BS',
      category: 'Overall',
    ),
    LeaderboardEntry(
      rank: 3,
      name: 'Carol Davis',
      score: 2320,
      avatar: 'CD',
      category: 'Overall',
    ),
    LeaderboardEntry(
      rank: 4,
      name: 'David Wilson',
      score: 2280,
      avatar: 'DW',
      category: 'Overall',
    ),
    LeaderboardEntry(
      rank: 5,
      name: 'Eva Brown',
      score: 2250,
      avatar: 'EB',
      category: 'Overall',
    ),
    LeaderboardEntry(
      rank: 6,
      name: 'Frank Miller',
      score: 2200,
      avatar: 'FM',
      category: 'Overall',
    ),
    LeaderboardEntry(
      rank: 7,
      name: 'Grace Lee',
      score: 2180,
      avatar: 'GL',
      category: 'Overall',
    ),
    LeaderboardEntry(
      rank: 8,
      name: 'Henry Taylor',
      score: 2150,
      avatar: 'HT',
      category: 'Overall',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Leaderboard'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _showLeaderboardInfo,
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter Section
          _buildFilterSection(),
          
          // Top 3 Podium
          _buildPodium(),
          
          // Leaderboard List
          Expanded(
            child: _buildLeaderboardList(),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: _buildDropdown(
              value: _selectedCategory,
              items: _categories,
              onChanged: (value) => setState(() => _selectedCategory = value!),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _buildDropdown(
              value: _selectedTimeframe,
              items: _timeframes,
              onChanged: (value) => setState(() => _selectedTimeframe = value!),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown({
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
            child: Text(item),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildPodium() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // 2nd Place
          _buildPodiumCard(
            _leaderboardData[1],
            Colors.grey[400]!,
            const Offset(0, 10),
          ),
          // 1st Place
          _buildPodiumCard(
            _leaderboardData[0],
            Colors.amber[600]!,
            const Offset(0, 0),
          ),
          // 3rd Place
          _buildPodiumCard(
            _leaderboardData[2],
            Colors.orange[400]!,
            const Offset(0, 5),
          ),
        ],
      ),
    );
  }

  Widget _buildPodiumCard(LeaderboardEntry entry, Color color, Offset offset) {
    return Transform.translate(
      offset: offset,
      child: Column(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: color,
                child: Text(
                  entry.avatar,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              Positioned(
                top: -5,
                right: -5,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '${entry.rank}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            entry.name,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          Text(
            '${entry.score} pts',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeaderboardList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: _leaderboardData.length,
      itemBuilder: (context, index) {
        final entry = _leaderboardData[index];
        return _buildLeaderboardItem(entry, index);
      },
    );
  }

  Widget _buildLeaderboardItem(LeaderboardEntry entry, int index) {
    Color rankColor = Colors.grey;
    if (entry.rank == 1) rankColor = Colors.amber[600]!;
    if (entry.rank == 2) rankColor = Colors.grey[400]!;
    if (entry.rank == 3) rankColor = Colors.orange[400]!;

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: rankColor,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '${entry.rank}',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
        title: Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: Theme.of(context).primaryColor,
              child: Text(
                entry.avatar,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                entry.name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '${entry.score}',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'points',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
        onTap: () => _showUserProfile(entry),
      ),
    );
  }

  void _showUserProfile(LeaderboardEntry entry) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('${entry.name}\'s Profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: Theme.of(context).primaryColor,
              child: Text(
                entry.avatar,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text('Rank: ${entry.rank}'),
            Text('Score: ${entry.score} points'),
            Text('Category: ${entry.category}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showLeaderboardInfo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Leaderboard Info'),
        content: const Text(
          'The leaderboard shows the top performers based on quiz scores and lesson completions. Rankings are updated in real-time.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}

class LeaderboardEntry {
  final int rank;
  final String name;
  final int score;
  final String avatar;
  final String category;

  LeaderboardEntry({
    required this.rank,
    required this.name,
    required this.score,
    required this.avatar,
    required this.category,
  });
}
