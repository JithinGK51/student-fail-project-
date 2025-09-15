import 'package:flutter/material.dart';
import 'package:vvfgc_student_app/models/note.dart';
import 'package:vvfgc_student_app/services/api_service.dart';

class NotesProvider extends ChangeNotifier {
  List<Note> _notes = [];
  List<Note> _favorites = [];
  List<Note> _searchResults = [];
  bool _isLoading = false;
  bool _hasMore = true;
  int _currentPage = 1;
  String _currentFilter = 'all';

  List<Note> get notes => _notes;
  List<Note> get favorites => _favorites;
  List<Note> get searchResults => _searchResults;
  bool get isLoading => _isLoading;
  bool get hasMore => _hasMore;
  String get currentFilter => _currentFilter;

  final ApiService _apiService = ApiService();

  Future<void> loadNotes({String? token, bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _notes.clear();
      _hasMore = true;
    }

    if (!_hasMore || _isLoading) return;

    _isLoading = true;
    notifyListeners();

    try {
      final newNotes = await _apiService.getNotes(
        token: token,
        page: _currentPage,
        limit: 20,
      );

      if (refresh) {
        _notes = newNotes;
      } else {
        _notes.addAll(newNotes);
      }

      _hasMore = newNotes.length == 20;
      _currentPage++;
    } catch (e) {
      // Handle error
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadNotesByType(String type, {String? token, bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _notes.clear();
      _hasMore = true;
    }

    _currentFilter = type;
    _isLoading = true;
    notifyListeners();

    try {
      final newNotes = await _apiService.getNotesByType(
        type,
        token: token,
        page: _currentPage,
        limit: 20,
      );

      if (refresh) {
        _notes = newNotes;
      } else {
        _notes.addAll(newNotes);
      }

      _hasMore = newNotes.length == 20;
      _currentPage++;
    } catch (e) {
      // Handle error
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadNotesByCourse(String course, {String? token, bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _notes.clear();
      _hasMore = true;
    }

    _currentFilter = course;
    _isLoading = true;
    notifyListeners();

    try {
      final newNotes = await _apiService.getNotesByCourse(
        course,
        token: token,
        page: _currentPage,
        limit: 20,
      );

      if (refresh) {
        _notes = newNotes;
      } else {
        _notes.addAll(newNotes);
      }

      _hasMore = newNotes.length == 20;
      _currentPage++;
    } catch (e) {
      // Handle error
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> searchNotes(String query, {String? token}) async {
    if (query.isEmpty) {
      _searchResults.clear();
      notifyListeners();
      return;
    }

    _isLoading = true;
    notifyListeners();

    try {
      _searchResults = await _apiService.searchNotes(query, token: token);
    } catch (e) {
      _searchResults = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadFavorites({String? token, bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _favorites.clear();
    }

    _isLoading = true;
    notifyListeners();

    try {
      final newFavorites = await _apiService.getFavorites(
        token: token,
        page: _currentPage,
        limit: 20,
      );

      if (refresh) {
        _favorites = newFavorites;
      } else {
        _favorites.addAll(newFavorites);
      }

      _hasMore = newFavorites.length == 20;
      _currentPage++;
    } catch (e) {
      // Handle error
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> toggleFavorite(Note note, String? token) async {
    if (token == null) return false;

    try {
      bool success;
      if (note.isFavorite) {
        success = await _apiService.removeFromFavorites(note.id, token);
      } else {
        success = await _apiService.addToFavorites(note.id, token);
      }

      if (success) {
        // Update note in lists
        final noteIndex = _notes.indexWhere((n) => n.id == note.id);
        if (noteIndex != -1) {
          _notes[noteIndex] = note.copyWith(isFavorite: !note.isFavorite);
        }

        final favoriteIndex = _favorites.indexWhere((n) => n.id == note.id);
        if (note.isFavorite && favoriteIndex != -1) {
          _favorites.removeAt(favoriteIndex);
        } else if (!note.isFavorite) {
          _favorites.add(note.copyWith(isFavorite: true));
        }

        notifyListeners();
      }

      return success;
    } catch (e) {
      return false;
    }
  }

  void clearSearch() {
    _searchResults.clear();
    notifyListeners();
  }

  void resetPagination() {
    _currentPage = 1;
    _hasMore = true;
  }
}
