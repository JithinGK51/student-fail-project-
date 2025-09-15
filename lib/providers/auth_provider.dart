import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vvfgc_student_app/models/student.dart';
import 'package:vvfgc_student_app/services/api_service.dart';

class AuthProvider extends ChangeNotifier {
  Student? _student;
  String? _token;
  bool _isLoading = false;
  bool _isAuthenticated = false;

  Student? get student => _student;
  String? get token => _token;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _isAuthenticated;

  final ApiService _apiService = ApiService();

  AuthProvider() {
    _loadStoredAuth();
  }

  Future<void> _loadStoredAuth() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('auth_token');
    if (_token != null) {
      _isAuthenticated = true;
      await _loadProfile();
    }
  }

  Future<void> _saveAuthData(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
    _token = token;
    _isAuthenticated = true;
  }

  Future<void> _clearAuthData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
    _token = null;
    _student = null;
    _isAuthenticated = false;
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await _apiService.login(email, password);
      
      if (response['success'] == true) {
        final token = response['token'];
        await _saveAuthData(token);
        await _loadProfile();
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> register(Map<String, dynamic> studentData) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await _apiService.register(studentData);
      return response['success'] == true;
    } catch (e) {
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _loadProfile() async {
    if (_token != null) {
      try {
        _student = await _apiService.getProfile(_token!);
        notifyListeners();
      } catch (e) {
        // Handle error
      }
    }
  }

  Future<void> logout() async {
    if (_token != null) {
      try {
        await _apiService.logout(_token!);
      } catch (e) {
        // Handle error
      }
    }
    await _clearAuthData();
    notifyListeners();
  }

  Future<bool> updateProfile(Map<String, dynamic> profileData) async {
    if (_token != null) {
      try {
        final success = await _apiService.updateProfile(profileData, _token!);
        if (success) {
          await _loadProfile();
        }
        return success;
      } catch (e) {
        return false;
      }
    }
    return false;
  }

  Future<bool> changePassword(String currentPassword, String newPassword) async {
    if (_token != null) {
      try {
        return await _apiService.changePassword(currentPassword, newPassword, _token!);
      } catch (e) {
        return false;
      }
    }
    return false;
  }
}
