import 'package:flutter/material.dart';
import 'package:nancy_fares/services/api_service.dart';

class SupportPage extends StatefulWidget {
  const SupportPage({super.key});

  @override
  State<SupportPage> createState() => _SupportPageState();
}

class _SupportPageState extends State<SupportPage> {
  bool _isLoading = false;
  Map<String, dynamic>? _supportMessage;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _loadSupportMessage();
  }

  Future<void> _loadSupportMessage() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final response = await ApiService.getSupportMessages();

      if (response['success'] && response['data'].isNotEmpty) {
        setState(() {
          _supportMessage = response['data'][0];
        });
      } else {
        setState(() {
          _errorMessage = 'Failed to load support message';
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

  Future<void> _getNewMessage() async {
    await _loadSupportMessage();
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
              // Title
              const Text(
                'Get Your Daily Boost',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2C3E50),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              
              const Text(
                'Motivation and emotional stability when you need it most',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF7F8C8D),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              
              // Loading State
              if (_isLoading)
                const Expanded(
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                ),
              
              // Error Message
              if (_errorMessage.isNotEmpty && !_isLoading)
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
              
              // Support Message
              if (_supportMessage != null && !_isLoading)
                Expanded(
                  child: Column(
                    children: [
                      // Message Type Badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: _getMessageTypeColor(_supportMessage!['type']),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          _getMessageTypeDisplay(_supportMessage!['type']),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // Message Card
                      Expanded(
                        child: Card(
                          elevation: 8,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Color(0xFF4A90E2),
                                  Color(0xFF357ABD),
                                ],
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                // Icon
                                const Icon(
                                  Icons.lightbulb_outline,
                                  size: 60,
                                  color: Colors.white,
                                ),
                                const SizedBox(height: 20),
                                
                                // Message
                                Text(
                                  _supportMessage!['message'] ?? '',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    color: Colors.white,
                                    height: 1.5,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 32),
                      
                      // New Message Button
                      ElevatedButton.icon(
                        onPressed: _getNewMessage,
                        icon: const Icon(Icons.refresh),
                        label: const Text(
                          'New Message',
                          style: TextStyle(fontSize: 16),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF28A745),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 16,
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

  Color _getMessageTypeColor(String? type) {
    switch (type) {
      case 'motivation':
        return Colors.orange;
      case 'affirmation':
        return Colors.purple;
      case 'daily':
        return Colors.teal;
      default:
        return Colors.blue;
    }
  }

  String _getMessageTypeDisplay(String? type) {
    switch (type) {
      case 'motivation':
        return 'Motivation';
      case 'affirmation':
        return 'Affirmation';
      case 'daily':
        return 'Daily Boost';
      default:
        return 'Support';
    }
  }
}
