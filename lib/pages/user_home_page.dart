import 'package:flutter/material.dart';
import 'package:nancy_fares/services/api_service.dart';

class UserHomePage extends StatefulWidget {
  const UserHomePage({super.key});

  @override
  State<UserHomePage> createState() => _UserHomePageState();
}

class _UserHomePageState extends State<UserHomePage> {
  bool _isLoading = false;
  Map<String, dynamic>? _decisionResult;
  String _errorMessage = '';

  final List<String> _keywords = [
    'Study', 'Work', 'Relationship', 'Health', 
    'Career', 'Money', 'Family', 'Friends'
  ];

  Future<void> _analyzeKeyword(String keyword) async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
      _decisionResult = null;
    });

    try {
      final response = await ApiService.getDecision(keyword);

      if (response['success']) {
        setState(() {
          _decisionResult = response['data'];
        });
      } else {
        setState(() {
          _errorMessage = response['message'] ?? 'Failed to analyze';
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Network error. Please try again.';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Title Section
              const Text(
                'What\'s on your mind?',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2C3E50),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Select a category to get a quick decision',
                style: TextStyle(color: Color(0xFF7F8C8D)),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),

              // Keyword Selection Section
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: _keywords.map((keyword) {
                  return ActionChip(
                    label: Text(keyword),
                    onPressed: _isLoading ? null : () => _analyzeKeyword(keyword),
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: Color(0xFF4A90E2)),
                    labelStyle: const TextStyle(color: Color(0xFF4A90E2)),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  );
                }).toList(),
              ),
              
              const SizedBox(height: 32),
              
              if (_isLoading)
                const Center(child: CircularProgressIndicator())
              else if (_errorMessage.isNotEmpty)
                _buildErrorBox()
              else if (_decisionResult != null)
                _buildResultCard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildErrorBox() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.red.shade200),
      ),
      child: Text(
        _errorMessage,
        style: TextStyle(color: Colors.red.shade700),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildResultCard() {
    return Expanded(
      child: Card(
        color: const Color(0xFFE8F4FD),
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.stars, color: Color(0xFF4A90E2)),
                    const SizedBox(width: 8),
                    Text(
                      _decisionResult!['keyword'].toString().toUpperCase(),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4A90E2),
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  _decisionResult!['response'] ?? '',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2C3E50),
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  _decisionResult!['explanation'] ?? '',
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color(0xFF34495E),
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                if (_decisionResult!['recommended_action'] != null) ...[
                  const Divider(),
                  const SizedBox(height: 16),
                  const Text(
                    'RECOMMENDED ACTION',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF7F8C8D),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _decisionResult!['recommended_action'],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.green,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
