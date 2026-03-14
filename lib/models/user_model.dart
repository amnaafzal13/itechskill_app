

class User {
  final String? id;
  final String fullName;
  final String email;
  final String phone;
  final String? password;
  final String role;
  final String? address;
  final String status;
  final DateTime? accessTill;
  final String? avatar;
  final List<String> courseIds;
  final String? country;
  final DateTime? dob;
  final String? gender;
  final DateTime? selectDate;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  // For registration only - not stored in MongoDB
  final String? confirmPassword;

  User({
    this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    this.password,
    this.role = 'Student',
    this.address,
    this.status = 'Active',
    this.accessTill,
    this.avatar,
    this.courseIds = const [],
    this.country,
    this.dob,
    this.gender,
    this.selectDate,
    this.createdAt,
    this.updatedAt,
    this.confirmPassword,
  });

  // Safe date parser - won't crash on bad/null values
  static DateTime? _parseDate(dynamic value) {
    if (value == null) return null;
    try {
      return DateTime.parse(value.toString());
    } catch (_) {
      return null;
    }
  }

  // Safe list parser - handles mixed type lists from MongoDB
  static List<String> _parseStringList(dynamic value) {
    if (value == null) return [];
    try {
      if (value is List) {
        return value
            .map((e) {
              if (e is Map)
                return e['_id']?.toString() ?? e['id']?.toString() ?? '';
              return e?.toString() ?? '';
            })
            .where((e) => e.isNotEmpty)
            .toList();
      }
      return [];
    } catch (_) {
      return [];
    }
  }

  // Factory method to create User from JSON (from API response)
  factory User.fromJson(Map<String, dynamic> json) {
    // Handle nested data wrapper if present
    final data = json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : json;

    return User(
      id: data['_id']?.toString() ?? data['id']?.toString(),
      fullName: data['fullName']?.toString() ?? data['name']?.toString() ?? '',
      email: data['email']?.toString() ?? '',
      phone: data['phone']?.toString() ?? '',
      role: data['role']?.toString() ?? 'Student',
      address: data['address']?.toString(),
      status: data['status']?.toString() ?? 'Active',
      accessTill: _parseDate(data['accessTill']),
      avatar: data['avatar']?.toString(),
      courseIds: _parseStringList(data['courses'] ?? data['courseIds']),
      country: data['country']?.toString(),
      dob: _parseDate(data['dob']),
      gender: data['gender']?.toString(),
      selectDate: _parseDate(data['selectDate']),
      createdAt: _parseDate(data['createdAt']),
      updatedAt: _parseDate(data['updatedAt']),
    );
  }

  // Convert User to JSON for API requests
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'role': role,
      'status': status,
    };

    if (id != null) data['_id'] = id;
    if (password != null) data['password'] = password;
    if (address != null) data['address'] = address;
    if (accessTill != null) data['accessTill'] = accessTill!.toIso8601String();
    if (avatar != null) data['avatar'] = avatar;
    if (courseIds.isNotEmpty) data['courses'] = courseIds;
    if (country != null) data['country'] = country;
    if (dob != null) data['dob'] = dob!.toIso8601String();
    if (gender != null) data['gender'] = gender;
    if (selectDate != null) data['selectDate'] = selectDate!.toIso8601String();

    return data;
  }

  // For registration - includes confirmPassword
  Map<String, dynamic> toRegisterJson() {
    final data = toJson();
    if (confirmPassword != null) {
      data['confirmPassword'] = confirmPassword;
    }
    return data;
  }

  // Copy with method for updating specific fields
  User copyWith({
    String? id,
    String? fullName,
    String? email,
    String? phone,
    String? password,
    String? role,
    String? address,
    String? status,
    DateTime? accessTill,
    String? avatar,
    List<String>? courseIds,
    String? country,
    DateTime? dob,
    String? gender,
    DateTime? selectDate,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? confirmPassword,
  }) {
    return User(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      password: password ?? this.password,
      role: role ?? this.role,
      address: address ?? this.address,
      status: status ?? this.status,
      accessTill: accessTill ?? this.accessTill,
      avatar: avatar ?? this.avatar,
      courseIds: courseIds ?? this.courseIds,
      country: country ?? this.country,
      dob: dob ?? this.dob,
      gender: gender ?? this.gender,
      selectDate: selectDate ?? this.selectDate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      confirmPassword: confirmPassword ?? this.confirmPassword,
    );
  }

  // Helper methods
  bool get isAdmin => role == 'Admin';
  bool get isStudent => role == 'Student';
  bool get isActive => status == 'Active';

  String get initials {
    List<String> names = fullName.split(' ');
    if (names.length > 1) {
      return '${names[0][0]}${names[1][0]}'.toUpperCase();
    } else if (fullName.isNotEmpty) {
      return fullName[0].toUpperCase();
    }
    return 'U';
  }

  String get firstName {
    return fullName.split(' ').first;
  }

  @override
  String toString() {
    return 'User(id: $id, fullName: $fullName, email: $email, role: $role)';
  }
}

// Extension for password validation
extension UserValidation on User {
  bool passwordsMatch(String? confirmPwd) {
    if (password == null || confirmPwd == null) return false;
    return password == confirmPwd;
  }

  bool isValidPassword() {
    if (password == null) return false;
    return password!.length >= 3;
  }

  String? validatePassword(String? confirmPwd) {
    if (!isValidPassword()) {
      return 'Password must be at least 3 characters';
    }
    if (!passwordsMatch(confirmPwd)) {
      return 'Passwords do not match';
    }
    return null;
  }
}
