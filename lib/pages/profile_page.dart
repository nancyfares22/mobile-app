import 'package:flutter/material.dart';
import 'package:nancy_fares/config.dart';
import 'package:nancy_fares/services/api_service.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _isLoading = false;
  bool _isEditing = false;
  String _errorMessage = '';
  String _successMessage = '';

  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _bioController;
  late TextEditingController _addressController;
  late TextEditingController _cityController;
  late TextEditingController _birthdateController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: Config.currentUser?['full_name'] ?? '');
    _phoneController = TextEditingController(text: Config.currentUser?['phone'] ?? '');
    _bioController = TextEditingController(text: Config.currentUser?['bio'] ?? '');
    _addressController = TextEditingController(text: Config.currentUser?['address'] ?? '');
    _cityController = TextEditingController(text: Config.currentUser?['city'] ?? '');
    _birthdateController = TextEditingController(text: Config.currentUser?['birthdate'] ?? '');
    
    if (Config.currentUserId != null) {
      _fetchProfile();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _bioController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _birthdateController.dispose();
    super.dispose();
  }

  Future<void> _fetchProfile() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final response = await ApiService.getUserProfile(Config.currentUserId!);
      if (response['success']) {
        setState(() {
          Config.currentUser = response['user'];
          _updateControllers();
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Failed to load profile data.';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _updateControllers() {
    _nameController.text = Config.currentUser?['full_name'] ?? '';
    _phoneController.text = Config.currentUser?['phone'] ?? '';
    _bioController.text = Config.currentUser?['bio'] ?? '';
    _addressController.text = Config.currentUser?['address'] ?? '';
    _cityController.text = Config.currentUser?['city'] ?? '';
    String rawDate = Config.currentUser?['birthdate'] ?? '';
    if (rawDate.isNotEmpty && rawDate.contains('-')) {
      final parts = rawDate.split('-');
      if (parts.length == 3 && parts[0].length == 4) {
        // Convert YYYY-MM-DD to DD-MM-YYYY
        _birthdateController.text = '${parts[2]}-${parts[1]}-${parts[0]}';
      } else {
        _birthdateController.text = rawDate;
      }
    } else {
      _birthdateController.text = rawDate;
    }
  }

  Future<void> _updateProfile() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
      _errorMessage = '';
      _successMessage = '';
    });

    try {
      final response = await ApiService.updateUserProfile(
        Config.currentUserId!,
        fullName: _nameController.text.trim(),
        phone: _phoneController.text.trim(),
        bio: _bioController.text.trim(),
        address: _addressController.text.trim(),
        city: _cityController.text.trim(),
        birthdate: _formatDateToBackend(_birthdateController.text.trim()),
      );

      if (response['success']) {
        setState(() {
          _successMessage = 'Profile updated successfully!';
          _isEditing = false;
          Config.currentUser = response['user'];
        });
      } else {
        setState(() {
          _errorMessage = response['message'] ?? 'Update failed';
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

  String _formatDateToBackend(String date) {
    if (date.isEmpty || !date.contains('-')) return date;
    final parts = date.split('-');
    if (parts.length == 3 && parts[2].length == 4) {
      // Convert DD-MM-YYYY to YYYY-MM-DD
      return '${parts[2]}-${parts[1]}-${parts[0]}';
    }
    return date;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _isLoading && !_isEditing
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    _buildProfileHeader(),
                    const SizedBox(height: 32),
                    if (_errorMessage.isNotEmpty) _buildMessage(Colors.red, _errorMessage),
                    if (_successMessage.isNotEmpty) _buildMessage(Colors.green, _successMessage),
                    const SizedBox(height: 16),
                    _buildInputField(
                      controller: _nameController,
                      label: 'Full Name',
                      icon: Icons.person,
                      enabled: _isEditing,
                    ),
                    _buildInputField(
                      controller: _phoneController,
                      label: 'Phone Number',
                      icon: Icons.phone,
                      enabled: _isEditing,
                      keyboardType: TextInputType.phone,
                    ),
                    _buildInputField(
                      controller: _birthdateController,
                      label: 'Birthdate',
                      icon: Icons.calendar_today,
                      enabled: _isEditing,
                      hint: 'DD-MM-YYYY',
                    ),
                    _buildInputField(
                      controller: _cityController,
                      label: 'City',
                      icon: Icons.location_city,
                      enabled: _isEditing,
                    ),
                    _buildInputField(
                      controller: _addressController,
                      label: 'Address',
                      icon: Icons.home_work,
                      enabled: _isEditing,
                    ),
                    _buildInputField(
                      controller: _bioController,
                      label: 'Bio',
                      icon: Icons.info_outline,
                      enabled: _isEditing,
                      maxLines: 3,
                    ),
                    const SizedBox(height: 32),
                    _buildActionButtons(),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildProfileHeader() {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundColor: Color(0xFF4A90E2),
              child: Icon(Icons.person, size: 80, color: Colors.white),
            ),
            if (!_isEditing)
              CircleAvatar(
                backgroundColor: Colors.white,
                radius: 18,
                child: IconButton(
                  icon: const Icon(Icons.edit, size: 18, color: Color(0xFF4A90E2)),
                  onPressed: () => setState(() => _isEditing = true),
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          Config.currentUser?['full_name'] ?? 'User Name',
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        Text(
          Config.currentUser?['email'] ?? 'email@example.com',
          style: const TextStyle(color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool enabled = true,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    String? hint,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: TextFormField(
        controller: controller,
        enabled: enabled,
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: Icon(icon, color: const Color(0xFF4A90E2)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          filled: !enabled,
          fillColor: enabled ? Colors.transparent : Colors.grey.shade100,
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter your $label';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildMessage(Color color, String message) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        message,
        style: TextStyle(color: color, fontWeight: FontWeight.w500),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildActionButtons() {
    if (!_isEditing) return const SizedBox.shrink();

    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: _isLoading ? null : () => setState(() => _isEditing = false),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              side: const BorderSide(color: Colors.grey),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton(
            onPressed: _isLoading ? null : _updateProfile,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: _isLoading
                ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                : const Text('Save Changes'),
          ),
        ),
      ],
    );
  }
}
