import 'package:flutter/material.dart';
import 'package:nancy_fares/services/api_service.dart';

class FeelingsPage extends StatefulWidget {
  const FeelingsPage({super.key});

  @override
  State<FeelingsPage> createState() => _FeelingsPageState();
}

class _FeelingsPageState extends State<FeelingsPage> {
  bool _isLoading = false;
  Map<String, dynamic>? _adviceResult;
  String _errorMessage = '';
  String? _selectedFeeling;

  final List<Map<String, dynamic>> _feelings = [
    {
      'title': 'Stressed',
      'icon': Icons.sentiment_very_dissatisfied,
      'color': Colors.orange,
      'category': 'stress',
      'description': 'Feeling overwhelmed',
    },
    {
      'title': 'Attached',
      'icon': Icons.favorite,
      'color': Colors.pink,
      'category': 'attached',
      'description': 'Too emotionally connected',
    },
    {
      'title': 'Distant',
      'icon': Icons.sentiment_neutral,
      'color': Colors.grey,
      'category': 'distant',
      'description': 'Feeling disconnected',
    },
    {
      'title': 'Confused',
      'icon': Icons.help_outline,
      'color': Colors.blue,
      'category': 'overthinking',
      'description': 'Unsure what to do',
    },
  ];

  Future<void> _getFeelingAdvice(String category) async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
      _selectedFeeling = category;
    });

    try {
      final response = await ApiService.getAdvice(category: category);

      if (response['success'] && response['data'].isNotEmpty) {
        setState(() {
          _adviceResult = response['data'][0];
        });
      } else {
        setState(() {
          _errorMessage = 'Failed to get advice';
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

  void _resetSelection() {
    setState(() {
      _selectedFeeling = null;
      _adviceResult = null;
      _errorMessage = '';
    });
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
              // Question
              const Text(
                'Select how you\'re feeling right now:',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2C3E50),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              
              // Feeling Cards
              if (_selectedFeeling == null)
                Expanded(
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 1.2,
                    ),
                    itemCount: _feelings.length,
                    itemBuilder: (context, index) {
                      final feeling = _feelings[index];
                      return Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: InkWell(
                          onTap: () => _getFeelingAdvice(feeling['category']),
                          borderRadius: BorderRadius.circular(16),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  feeling['icon'],
                                  size: 40,
                                  color: feeling['color'],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  feeling['title'],
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF2C3E50),
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  feeling['description'],
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF7F8C8D),
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              
              // Loading State
              if (_isLoading)
                const Expanded(
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                ),
              
              // Error Message
              if (_errorMessage.isNotEmpty && _selectedFeeling != null)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    border: Border.all(color: Colors.red.shade200),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    _errorMessage,
                    style: TextStyle(color: Colors.red.shade700),
                    textAlign: TextAlign.center,
                  ),
                ),
              
              // Advice Result
              if (_adviceResult != null && !_isLoading)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F4FD),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFF4A90E2)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_adviceResult!['title'] != null)
                        Text(
                          _adviceResult!['title'],
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF4A90E2),
                          ),
                        ),
                      
                      if (_adviceResult!['message'] != null) ...[
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            _adviceResult!['message'],
                            style: const TextStyle(
                              fontSize: 16,
                              color: Color(0xFF2C3E50),
                            ),
                          ),
                        ),
                      ],
                      
                      if (_adviceResult!['action_step'] != null) ...[
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFD4EDDA),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Action Step',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF28A745),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _adviceResult!['action_step'],
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Color(0xFF155724),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      
                      const SizedBox(height: 16),
                      
                      // Reset Button
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: _resetSelection,
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFF4A90E2)),
                          ),
                          child: const Text(
                            'Choose Different Feeling',
                            style: TextStyle(color: Color(0xFF4A90E2)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
