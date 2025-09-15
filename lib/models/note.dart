class Note {
  final int id;
  final String title;
  final String subject;
  final String course;
  final String year;
  final String semester;
  final String type;
  final String filename;
  final String filePath;
  final int fileSize;
  final String fileType;
  final int adminId;
  final String adminName;
  final int downloadCount;
  final bool isFavorite;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Note({
    required this.id,
    required this.title,
    required this.subject,
    required this.course,
    required this.year,
    required this.semester,
    required this.type,
    required this.filename,
    required this.filePath,
    required this.fileSize,
    required this.fileType,
    required this.adminId,
    required this.adminName,
    this.downloadCount = 0,
    this.isFavorite = false,
    required this.createdAt,
    this.updatedAt,
  });

  factory Note.fromJson(Map<String, dynamic> json) {
    return Note(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      subject: json['subject'] ?? '',
      course: json['course'] ?? '',
      year: json['year'] ?? '',
      semester: json['semester'] ?? '',
      type: json['type'] ?? '',
      filename: json['filename'] ?? '',
      filePath: json['file_path'] ?? '',
      fileSize: json['file_size'] ?? 0,
      fileType: json['file_type'] ?? '',
      adminId: json['admin_id'] ?? 0,
      adminName: json['admin_name'] ?? '',
      downloadCount: json['download_count'] ?? 0,
      isFavorite: json['is_favorite'] ?? false,
      createdAt:
          json['created_at'] != null
              ? DateTime.parse(json['created_at'])
              : DateTime.now(),
      updatedAt:
          json['updated_at'] != null
              ? DateTime.parse(json['updated_at'])
              : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subject': subject,
      'course': course,
      'year': year,
      'semester': semester,
      'type': type,
      'filename': filename,
      'file_path': filePath,
      'file_size': fileSize,
      'file_type': fileType,
      'admin_id': adminId,
      'admin_name': adminName,
      'download_count': downloadCount,
      'is_favorite': isFavorite,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  Note copyWith({
    int? id,
    String? title,
    String? subject,
    String? course,
    String? year,
    String? semester,
    String? type,
    String? filename,
    String? filePath,
    int? fileSize,
    String? fileType,
    int? adminId,
    String? adminName,
    int? downloadCount,
    bool? isFavorite,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      subject: subject ?? this.subject,
      course: course ?? this.course,
      year: year ?? this.year,
      semester: semester ?? this.semester,
      type: type ?? this.type,
      filename: filename ?? this.filename,
      filePath: filePath ?? this.filePath,
      fileSize: fileSize ?? this.fileSize,
      fileType: fileType ?? this.fileType,
      adminId: adminId ?? this.adminId,
      adminName: adminName ?? this.adminName,
      downloadCount: downloadCount ?? this.downloadCount,
      isFavorite: isFavorite ?? this.isFavorite,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  String get fileSizeFormatted {
    if (fileSize < 1024) return '$fileSize B';
    if (fileSize < 1024 * 1024) {
      return '${(fileSize / 1024).toStringAsFixed(1)} KB';
    }
    if (fileSize < 1024 * 1024 * 1024) {
      return '${(fileSize / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(fileSize / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }

  String get fileIcon {
    switch (fileType.toLowerCase()) {
      case 'pdf':
        return '📄';
      case 'doc':
      case 'docx':
        return '📝';
      case 'ppt':
      case 'pptx':
        return '📊';
      case 'xls':
      case 'xlsx':
        return '📈';
      default:
        return '📁';
    }
  }

  @override
  String toString() {
    return 'Note(id: $id, title: $title, subject: $subject, course: $course)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Note && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
