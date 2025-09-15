class Student {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String course;
  final String year;
  final String semester;
  final String educationPolicy;
  final String status;
  final DateTime createdAt;
  final DateTime? lastLogin;

  Student({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.course,
    required this.year,
    required this.semester,
    required this.educationPolicy,
    required this.status,
    required this.createdAt,
    this.lastLogin,
  });

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      course: json['course'] ?? '',
      year: json['year'] ?? '',
      semester: json['semester'] ?? '',
      educationPolicy: json['education_policy'] ?? '',
      status: json['status'] ?? 'active',
      createdAt: json['created_at'] != null 
          ? DateTime.parse(json['created_at']) 
          : DateTime.now(),
      lastLogin: json['last_login'] != null 
          ? DateTime.parse(json['last_login']) 
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'course': course,
      'year': year,
      'semester': semester,
      'education_policy': educationPolicy,
      'status': status,
      'created_at': createdAt.toIso8601String(),
      'last_login': lastLogin?.toIso8601String(),
    };
  }

  Student copyWith({
    int? id,
    String? name,
    String? email,
    String? phone,
    String? course,
    String? year,
    String? semester,
    String? educationPolicy,
    String? status,
    DateTime? createdAt,
    DateTime? lastLogin,
  }) {
    return Student(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      course: course ?? this.course,
      year: year ?? this.year,
      semester: semester ?? this.semester,
      educationPolicy: educationPolicy ?? this.educationPolicy,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      lastLogin: lastLogin ?? this.lastLogin,
    );
  }

  @override
  String toString() {
    return 'Student(id: $id, name: $name, email: $email, course: $course, year: $year, semester: $semester, educationPolicy: $educationPolicy)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Student && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
