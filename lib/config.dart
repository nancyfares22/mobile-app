class Config {
  // Base URL for API endpoints
  static const String baseUrl = 'http://localhost/wamp_LIU_students/CSCI410%20mobile%20app%20elective/nancy_fares/backend';
  
  // API Endpoints
  static const String login = '$baseUrl/login.php';
  static const String signup = '$baseUrl/signup.php';
  static const String getAdvice = '$baseUrl/get_advice.php';
  static const String getDecision = '$baseUrl/get_decision.php';
  static const String getSupportMessages = '$baseUrl/get_support_messages.php';
  static const String getUserProfile = '$baseUrl/get_user_profile.php';
  static const String updateUserProfile = '$baseUrl/update_user_profile.php';
  
  // App Configuration
  static const String appName = 'Think Less, Choose Better';
  static const String appTagline = 'Stop overthinking. Start acting.';
  
  // API Timeout (in seconds)
  static const int apiTimeout = 30;
  
  // Request Headers
  static const Map<String, String> headers = {
    'Content-Type': 'application/json; charset=UTF-8',
    'Accept': 'application/json',
  };

  // Session Management
  static int? currentUserId;
  static Map<String, dynamic>? currentUser;
}
