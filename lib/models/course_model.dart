class Course {
  final String id;
  final String title;
  final String description;
  final int duration;
  final List<String> studentsEnrolled;
  final String thumbnail;
  final String category;
  final List<String> subCategories;
  final String level;
  final double price;
  final int totalLectures;
  final String status;
  final String? videoUrl;  // ← ADD THIS FIELD (nullable)
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Course({
    required this.id,
    required this.title,
    required this.description,
    this.duration = 0,
    this.studentsEnrolled = const [],
    this.thumbnail = '',
    required this.category,
    this.subCategories = const [],
    this.level = 'Beginner',
    this.price = 0,
    this.totalLectures = 0,
    this.status = 'Active',
    this.videoUrl,  // ← ADD THIS
    this.createdAt,
    this.updatedAt,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['_id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      duration: _parseInt(json['duration']),
      studentsEnrolled: _parseStringList(json['studentsEnrolled']),
      thumbnail: json['thumbnail']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      subCategories: _parseStringList(json['subCategories']),
      level: json['level']?.toString() ?? 'Beginner',
      price: _parseDouble(json['price']),
      totalLectures: _parseInt(json['totalLectures']),
      status: json['status']?.toString() ?? 'Active',
      videoUrl: json['videoUrl']?.toString() ?? json['video_url']?.toString(), // ← ADD THIS
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'].toString())
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'].toString())
          : null,
    );
  }

  // ✅ Safely parse any value to int
  static int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    return int.tryParse(value.toString()) ?? 0;
  }

  // ✅ Safely parse any value to double
  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0.0;
  }

  // ✅ Safely parse any List to List<String>
  static List<String> _parseStringList(dynamic value) {
    if (value == null) return [];
    if (value is! List) return [];
    return value.map((item) {
      if (item == null) return '';
      if (item is List) return item.join(', ');
      return item.toString();
    }).where((s) => s.isNotEmpty).toList();
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'title': title,
      'description': description,
      'duration': duration,
      'studentsEnrolled': studentsEnrolled,
      'thumbnail': thumbnail,
      'category': category,
      'subCategories': subCategories,
      'level': level,
      'price': price,
      'totalLectures': totalLectures,
      'status': status,
      'videoUrl': videoUrl,  // ← ADD THIS
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }
}