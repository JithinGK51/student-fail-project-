import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF667eea);
  static const Color secondary = Color(0xFF764ba2);
  static const Color background = Color(0xFFf8f9fa);
  static const Color surface = Colors.white;
  static const Color text = Color(0xFF2c3e50);
  static const Color textSecondary = Color(0xFF7f8c8d);
  static const Color border = Color(0xFFe9ecef);
  static const Color hint = Color(0xFFbdc3c7);
  static const Color error = Color(0xFFe74c3c);
  static const Color success = Color(0xFF27ae60);
  static const Color warning = Color(0xFFf39c12);
  static const Color info = Color(0xFF3498db);
}

class AppSizes {
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;
  
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  
  static const double iconSmall = 16.0;
  static const double iconMedium = 24.0;
  static const double iconLarge = 32.0;
}

class AppStrings {
  static const String appName = 'VVFGC Notes System';
  static const String appDescription = 'Access your academic resources';
  
  // Auth
  static const String login = 'Login';
  static const String logout = 'Logout';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String forgotPassword = 'Forgot Password?';
  static const String dontHaveAccount = "Don't have an account?";
  static const String signUp = 'Sign Up';
  static const String alreadyHaveAccount = 'Already have an account?';
  
  // Navigation
  static const String home = 'Home';
  static const String notes = 'Notes';
  static const String favorites = 'Favorites';
  static const String profile = 'Profile';
  static const String search = 'Search';
  
  // Notes
  static const String allNotes = 'All Notes';
  static const String recentNotes = 'Recent Notes';
  static const String popularNotes = 'Popular Notes';
  static const String download = 'Download';
  static const String preview = 'Preview';
  static const String addToFavorites = 'Add to Favorites';
  static const String removeFromFavorites = 'Remove from Favorites';
  
  // Categories
  static const String subject = 'Subject';
  static const String course = 'Course';
  static const String year = 'Year';
  static const String semester = 'Semester';
  static const String type = 'Type';
  
  // Messages
  static const String noNotesFound = 'No notes found';
  static const String noFavorites = 'No favorite notes yet';
  static const String downloadSuccess = 'Download completed successfully';
  static const String downloadFailed = 'Download failed';
  static const String networkError = 'Network error. Please check your connection.';
  static const String somethingWentWrong = 'Something went wrong. Please try again.';
}

class ApiEndpoints {
  static const String baseUrl = 'http://your-domain.com/api';
  
  // Auth
  static const String login = '/student/login.php';
  static const String register = '/student/register.php';
  static const String logout = '/student/logout.php';
  
  // Notes
  static const String getNotes = '/student/get_notes.php';
  static const String getNotesByType = '/student/get_notes_by_type.php';
  static const String getNotesByCourse = '/student/get_notes_by_course.php';
  static const String searchNotes = '/student/search_notes.php';
  static const String getFavorites = '/student/get_favorites.php';
  static const String addToFavorites = '/student/add_to_favorites.php';
  static const String removeFromFavorites = '/student/remove_from_favorites.php';
  
  // Profile
  static const String getProfile = '/student/get_profile.php';
  static const String updateProfile = '/student/update_profile.php';
  static const String changePassword = '/student/change_password.php';
  
  // Statistics
  static const String getStats = '/student/get_stats.php';
}

class AppConfig {
  static const int pageSize = 20;
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration refreshDelay = Duration(seconds: 2);
  static const int maxRetries = 3;
  static const Duration retryDelay = Duration(seconds: 1);
}
