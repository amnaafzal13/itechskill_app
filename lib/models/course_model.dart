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
  final String? videoUrl;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  
  // ========== ADD THESE MISSING PROPERTIES ==========
  final double originalPrice;  // For discount display
  final String? instructor;     // Course instructor name
  final double rating;          // Course rating (0-5)
  final int studentCount;       // Number of students enrolled
  final String? durationText;   // Human readable duration (e.g., "32 hours")
  final String? imageUrl;       // Alternative thumbnail field name
  final bool isEnrolled;        // Whether user is enrolled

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
    this.videoUrl,
    this.createdAt,
    this.updatedAt,
    // ========== ADD THESE WITH DEFAULTS ==========
    this.originalPrice = 0,
    this.instructor,
    this.rating = 0,
    this.studentCount = 0,
    this.durationText,
    this.imageUrl,
    this.isEnrolled = false,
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
      videoUrl: json['videoUrl']?.toString() ?? json['video_url']?.toString(),
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'].toString())
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'].toString())
          : null,
      // ========== ADD THESE PARSING RULES ==========
      originalPrice: _parseDouble(json['originalPrice'] ?? json['price']),
      instructor: json['instructor']?.toString() ?? json['teacher']?.toString(),
      rating: _parseDouble(json['rating']),
      studentCount: _parseInt(json['studentCount'] ?? json['studentsCount']),
      durationText: json['durationText']?.toString(),
      imageUrl: json['imageUrl']?.toString(),
      isEnrolled: json['isEnrolled'] == true,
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
      'videoUrl': videoUrl,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'originalPrice': originalPrice,
      'instructor': instructor,
      'rating': rating,
      'studentCount': studentCount,
      'durationText': durationText,
      'imageUrl': imageUrl,
      'isEnrolled': isEnrolled,
    };
  }

  // Helper getters
  double get discountPercentage {
    if (originalPrice > 0 && price < originalPrice) {
      return ((originalPrice - price) / originalPrice * 100).roundToDouble();
    }
    return 0;
  }

  String get displayDuration => durationText ?? '$duration hours';
  
  String get displayPrice => '\$$price';
  
  String get displayOriginalPrice => originalPrice > 0 ? '\$$originalPrice' : '';
  
  String get displayRating => rating.toStringAsFixed(1);
}