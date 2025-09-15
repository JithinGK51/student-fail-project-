import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:vvfgc_student_app/models/note.dart';
import 'package:vvfgc_student_app/services/api_service.dart';

class DownloadService {
  static final DownloadService _instance = DownloadService._internal();
  factory DownloadService() => _instance;
  DownloadService._internal();

  final Dio _dio = Dio();
  final ApiService _apiService = ApiService();

  /// Download a note file
  Future<bool> downloadNote(
    Note note,
    String token, {
    Function(double)? onProgress,
  }) async {
    try {
      // Request storage permission
      if (!await _requestStoragePermission()) {
        throw Exception('Storage permission denied');
      }

      // Get download URL from API
      final downloadUrl = await _apiService.getDownloadUrl(note.id, token);

      // Get download directory
      final directory = await _getDownloadDirectory();
      final filePath = '${directory.path}/${note.filename}';

      // Download file
      await _dio.download(
        downloadUrl,
        filePath,
        onReceiveProgress: (received, total) {
          if (total != -1 && onProgress != null) {
            onProgress(received / total);
          }
        },
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      return true;
    } catch (e) {
      debugPrint('Download error: $e');
      return false;
    }
  }

  /// Get download URL for a note
  Future<String?> getDownloadUrl(Note note, String token) async {
    try {
      return await _apiService.getDownloadUrl(note.id, token);
    } catch (e) {
      debugPrint('Get download URL error: $e');
      return null;
    }
  }

  /// Request storage permission
  Future<bool> _requestStoragePermission() async {
    if (Platform.isAndroid) {
      final status = await Permission.storage.request();
      return status.isGranted;
    }
    return true; // iOS doesn't need explicit storage permission
  }

  /// Get download directory
  Future<Directory> _getDownloadDirectory() async {
    if (Platform.isAndroid) {
      // Use external storage for Android
      final directory = await getExternalStorageDirectory();
      if (directory != null) {
        final downloadDir = Directory('${directory.path}/Downloads');
        if (!await downloadDir.exists()) {
          await downloadDir.create(recursive: true);
        }
        return downloadDir;
      }
    }

    // Fallback to app documents directory
    final directory = await getApplicationDocumentsDirectory();
    final downloadDir = Directory('${directory.path}/Downloads');
    if (!await downloadDir.exists()) {
      await downloadDir.create(recursive: true);
    }
    return downloadDir;
  }

  /// Check if file exists locally
  Future<bool> isFileDownloaded(Note note) async {
    try {
      final directory = await _getDownloadDirectory();
      final file = File('${directory.path}/${note.filename}');
      return await file.exists();
    } catch (e) {
      return false;
    }
  }

  /// Get local file path
  Future<String?> getLocalFilePath(Note note) async {
    try {
      final directory = await _getDownloadDirectory();
      final file = File('${directory.path}/${note.filename}');
      return await file.exists() ? file.path : null;
    } catch (e) {
      return null;
    }
  }

  /// Delete downloaded file
  Future<bool> deleteDownloadedFile(Note note) async {
    try {
      final directory = await _getDownloadDirectory();
      final file = File('${directory.path}/${note.filename}');
      if (await file.exists()) {
        await file.delete();
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Delete file error: $e');
      return false;
    }
  }
}
