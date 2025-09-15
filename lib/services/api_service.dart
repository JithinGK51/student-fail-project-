import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:vvfgc_student_app/models/note.dart';
import 'package:vvfgc_student_app/models/student.dart';
import 'package:vvfgc_student_app/utils/constants.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  final String baseUrl = ApiEndpoints.baseUrl;

  // Headers for authenticated requests
  Map<String, String> _getAuthHeaders(String token) {
    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  // Generic GET request
  Future<Map<String, dynamic>> _get(String endpoint, {String? token}) async {
    try {
      final headers = token != null ? _getAuthHeaders(token) : {'Content-Type': 'application/json'};
      final response = await http.get(
        Uri.parse('$baseUrl$endpoint'),
        headers: headers,
      ).timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('HTTP ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // Generic POST request
  Future<Map<String, dynamic>> _post(String endpoint, Map<String, dynamic> data, {String? token}) async {
    try {
      final headers = token != null ? _getAuthHeaders(token) : {'Content-Type': 'application/json'};
      final response = await http.post(
        Uri.parse('$baseUrl$endpoint'),
        headers: headers,
        body: json.encode(data),
      ).timeout(const Duration(seconds: 30));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return json.decode(response.body);
      } else {
        throw Exception('HTTP ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // Authentication
  Future<Map<String, dynamic>> login(String email, String password) async {
    return await _post(ApiEndpoints.login, {
      'email': email,
      'password': password,
    });
  }

  Future<Map<String, dynamic>> register(Map<String, dynamic> studentData) async {
    return await _post(ApiEndpoints.register, studentData);
  }

  Future<Map<String, dynamic>> logout(String token) async {
    return await _post(ApiEndpoints.logout, {}, token: token);
  }

  // Notes
  Future<List<Note>> getNotes({String? token, int page = 1, int limit = 20}) async {
    final response = await _get('${ApiEndpoints.getNotes}?page=$page&limit=$limit', token: token);
    
    if (response['success'] == true && response['data'] != null) {
      final List<dynamic> notesData = response['data'];
      return notesData.map((json) => Note.fromJson(json)).toList();
    }
    
    return [];
  }

  Future<List<Note>> getNotesByType(String type, {String? token, int page = 1, int limit = 20}) async {
    final response = await _post('${ApiEndpoints.getNotesByType}?page=$page&limit=$limit', {
      'type': type,
    }, token: token);
    
    if (response['success'] == true && response['data'] != null) {
      final List<dynamic> notesData = response['data'];
      return notesData.map((json) => Note.fromJson(json)).toList();
    }
    
    return [];
  }

  Future<List<Note>> getNotesByCourse(String course, {String? token, int page = 1, int limit = 20}) async {
    final response = await _post('${ApiEndpoints.getNotesByCourse}?page=$page&limit=$limit', {
      'course': course,
    }, token: token);
    
    if (response['success'] == true && response['data'] != null) {
      final List<dynamic> notesData = response['data'];
      return notesData.map((json) => Note.fromJson(json)).toList();
    }
    
    return [];
  }

  Future<List<Note>> searchNotes(String query, {String? token, int page = 1, int limit = 20}) async {
    final response = await _post('${ApiEndpoints.searchNotes}?page=$page&limit=$limit', {
      'query': query,
    }, token: token);
    
    if (response['success'] == true && response['data'] != null) {
      final List<dynamic> notesData = response['data'];
      return notesData.map((json) => Note.fromJson(json)).toList();
    }
    
    return [];
  }

  Future<List<Note>> getFavorites({String? token, int page = 1, int limit = 20}) async {
    final response = await _get('${ApiEndpoints.getFavorites}?page=$page&limit=$limit', token: token);
    
    if (response['success'] == true && response['data'] != null) {
      final List<dynamic> notesData = response['data'];
      return notesData.map((json) => Note.fromJson(json)).toList();
    }
    
    return [];
  }

  Future<bool> addToFavorites(int noteId, String token) async {
    final response = await _post(ApiEndpoints.addToFavorites, {
      'note_id': noteId,
    }, token: token);
    
    return response['success'] == true;
  }

  Future<bool> removeFromFavorites(int noteId, String token) async {
    final response = await _post(ApiEndpoints.removeFromFavorites, {
      'note_id': noteId,
    }, token: token);
    
    return response['success'] == true;
  }

  // Profile
  Future<Student?> getProfile(String token) async {
    final response = await _get(ApiEndpoints.getProfile, token: token);
    
    if (response['success'] == true && response['data'] != null) {
      return Student.fromJson(response['data']);
    }
    
    return null;
  }

  Future<bool> updateProfile(Map<String, dynamic> profileData, String token) async {
    final response = await _post(ApiEndpoints.updateProfile, profileData, token: token);
    return response['success'] == true;
  }

  Future<bool> changePassword(String currentPassword, String newPassword, String token) async {
    final response = await _post(ApiEndpoints.changePassword, {
      'current_password': currentPassword,
      'new_password': newPassword,
    }, token: token);
    
    return response['success'] == true;
  }

  // Statistics
  Future<Map<String, dynamic>> getStats(String token) async {
    final response = await _get(ApiEndpoints.getStats, token: token);
    
    if (response['success'] == true && response['data'] != null) {
      return response['data'];
    }
    
    return {};
  }

  // Download note (returns download URL or file data)
  Future<String> getDownloadUrl(int noteId, String token) async {
    final response = await _get('/student/download_note.php?id=$noteId', token: token);
    
    if (response['success'] == true && response['download_url'] != null) {
      return response['download_url'];
    }
    
    throw Exception('Download URL not available');
  }
}
