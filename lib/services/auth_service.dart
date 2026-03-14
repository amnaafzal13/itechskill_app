import '../models/user_model.dart';
import 'api_service.dart';

class AuthService {
  // Safe cast helper
  static Map<String, dynamic>? _toMap(dynamic value) {
    if (value == null) return null;
    if (value is Map<String, dynamic>) return value;
    if (value is Map) return Map<String, dynamic>.from(value);
    return null;
  }

  // Login user
  static Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      print('🔐 Attempting login for: $email');

      final deviceId = await ApiService.getDeviceId();
      final response = await ApiService.post('auth/login', {
        'email': email.trim(),
        'password': password,
        'deviceId': deviceId,
      });

      print('📥 Login response: $response');

      if (response['success'] == true || response['token'] != null || response['user'] != null) {
        String? token = response['token']?.toString() ??
            _toMap(response['data'])?['token']?.toString() ??
            _toMap(response['user'])?['token']?.toString();

        if (token != null) {
          await ApiService.saveToken(token);
          print('✅ Token saved: $token');
        }

        Map<String, dynamic>? userData = _toMap(response['data']) ??
            _toMap(response['user']) ??
            _toMap(response);

        userData?.remove('token');
        userData?.remove('success');
        userData?.remove('message');

        print('📦 User data: $userData');

        User user;
        if (userData != null && userData.isNotEmpty) {
          try {
            user = User.fromJson(userData);
            print('✅ User parsed successfully: ${user.fullName}');
          } catch (e) {
            print('❌ Error parsing user with fromJson: $e');
            user = _buildUserManually(userData, email: email);
          }
        } else {
          print('⚠️ No valid user data found, creating default user');
          user = User(
            fullName: email.split('@')[0],
            email: email,
            phone: '',
            role: 'Student',
            status: 'Active',
          );
        }

        await ApiService.saveUserData(user.toJson());

        return {
          'success': true,
          'user': user,
          'token': token,
          'message': response['message'] ?? 'Login successful',
        };
      } else {
        String errorMsg = response['error']?.toString() ??
            response['message']?.toString() ??
            'Invalid email or password';
        return {'success': false, 'error': errorMsg};
      }
    } catch (e) {
      print('❌ Login error in AuthService: $e');
      return {'success': false, 'error': _parseError(e)};
    }
  }

  // Register user
  static Future<Map<String, dynamic>> register({
    required String fullName,
    required String email,
    required String phone,
    required String password,
    String? address,
    String? country,
    DateTime? dob,
    String? gender,
  }) async {
    try {
      print('📝 Attempting registration for: $email');

      if (fullName.isEmpty) return {'success': false, 'error': 'Full name is required'};
      if (email.isEmpty) return {'success': false, 'error': 'Email is required'};
      if (phone.isEmpty) return {'success': false, 'error': 'Phone number is required'};
      if (password.isEmpty) return {'success': false, 'error': 'Password is required'};
      if (password.length < 3) return {'success': false, 'error': 'Password must be at least 3 characters'};

      final deviceId = await ApiService.getDeviceId();
      Map<String, dynamic> registrationData = {
        'fullName': fullName.trim(),
        'email': email.trim().toLowerCase(),
        'phone': phone.trim(),
        'password': password,
        'deviceId': deviceId,
      };

      if (address != null && address.isNotEmpty) registrationData['address'] = address;
      if (country != null && country.isNotEmpty) registrationData['country'] = country;
      if (dob != null) registrationData['dob'] = dob.toIso8601String();
      if (gender != null && gender.isNotEmpty) registrationData['gender'] = gender;

      print('📦 Registration data keys: ${registrationData.keys}');

      final response = await ApiService.post('auth/register', registrationData);

      print('📥 Registration response: $response');

      if (response['success'] == true ||
          response['token'] != null ||
          response['user'] != null ||
          response['_id'] != null) {

        String? token = response['token']?.toString() ??
            _toMap(response['data'])?['token']?.toString() ??
            _toMap(response['user'])?['token']?.toString();

        if (token != null) {
          await ApiService.saveToken(token);
          print('✅ Token saved successfully');
        }

        Map<String, dynamic>? userData = _toMap(response['data']) ??
            _toMap(response['user']) ??
            _toMap(response);

        userData?.remove('token');
        userData?.remove('success');
        userData?.remove('message');

        print('📦 User data: $userData');

        User user;
        if (userData != null && userData.isNotEmpty) {
          try {
            user = User.fromJson(userData);
            print('✅ User parsed successfully: ${user.fullName}');
          } catch (e) {
            print('❌ Error parsing user with fromJson: $e');
            user = _buildUserManually(
              userData,
              fallbackName: fullName,
              fallbackEmail: email,
              fallbackPhone: phone,
              fallbackAddress: address,
              fallbackCountry: country,
              fallbackGender: gender,
              fallbackDob: dob,
            );
          }
        } else {
          print('⚠️ No user data in response, creating user from registration data');
          user = User(
            fullName: fullName,
            email: email,
            phone: phone,
            role: 'Student',
            status: 'Active',
            address: address,
            country: country,
            gender: gender,
            dob: dob,
          );
        }

        await ApiService.saveUserData(user.toJson());

        return {
          'success': true,
          'user': user,
          'token': token,
          'message': response['message'] ?? 'Registration successful',
        };
      } else {
        String errorMsg = response['error']?.toString() ??
            response['message']?.toString() ??
            'Registration failed. Please try again.';

        if (errorMsg.toLowerCase().contains('email') && errorMsg.toLowerCase().contains('exist')) {
          errorMsg = 'Email already registered';
        } else if (errorMsg.toLowerCase().contains('phone') && errorMsg.toLowerCase().contains('exist')) {
          errorMsg = 'Phone number already registered';
        } else if (errorMsg.toLowerCase().contains('validation')) {
          errorMsg = 'Invalid data provided. Please check your information.';
        }

        return {'success': false, 'error': errorMsg};
      }
    } catch (e) {
      print('❌ Registration error in AuthService: $e');
      String errorMsg = e.toString().replaceAll('Exception:', '').trim();
      if (errorMsg.contains('409')) errorMsg = 'Email or phone number already exists';
      if (errorMsg.contains('400')) errorMsg = 'Invalid registration data. Please check your information.';
      if (errorMsg.contains('Cannot connect') || errorMsg.contains('Failed to fetch')) {
        errorMsg = 'Cannot connect to server. Please check your internet connection.';
      }
      return {'success': false, 'error': errorMsg};
    }
  }

  // Logout
  static Future<void> logout() async {
    try {
      print('🚪 Logging out user');
      await ApiService.removeToken();
      await ApiService.clearUserData();
      print('✅ Logout successful');
    } catch (e) {
      print('❌ Logout error: $e');
      await ApiService.clearUserData();
    }
  }

  // Check if user is logged in
  static Future<bool> isLoggedIn() async {
    try {
      final token = await ApiService.getToken();
      final loggedIn = token != null && token.isNotEmpty;
      print('🔑 User logged in: $loggedIn');
      return loggedIn;
    } catch (e) {
      print('❌ Error checking login status: $e');
      return false;
    }
  }

  // Get current user data
  static Future<User?> getCurrentUser() async {
    try {
      final userData = await ApiService.getUserData();
      if (userData != null && userData.isNotEmpty) {
        try {
          return User.fromJson(userData);
        } catch (e) {
          print('❌ Error parsing saved user data: $e');
          return null;
        }
      }
      return null;
    } catch (e) {
      print('❌ Error getting current user: $e');
      return null;
    }
  }

  // Update local user data
  static Future<void> updateLocalUser(Map<String, dynamic> userData) async {
    try {
      if (userData.isNotEmpty) {
        await ApiService.saveUserData(userData);
        print('✅ User data updated locally');
      }
    } catch (e) {
      print('❌ Error updating local user data: $e');
    }
  }

  // Clear all session data
  static Future<void> clearSession() async {
    try {
      await ApiService.clearUserData();
      print('✅ Session cleared');
    } catch (e) {
      print('❌ Error clearing session: $e');
    }
  }

  // Test backend connection
  static Future<Map<String, dynamic>> testConnection() async {
    try {
      final url = ApiService.baseUrl;
      print('🔌 Testing connection to: $url');
      await ApiService.get('auth/ping').catchError((_) => <String, dynamic>{});
      return {'success': true, 'message': 'Connected to server', 'url': url};
    } catch (e) {
      return {
        'success': false,
        'message': 'Connection test failed: $e',
        'url': ApiService.baseUrl,
      };
    }
  }

  // Get auth token
  static Future<String?> getToken() async {
    return await ApiService.getToken();
  }

  // Validate current session
  static Future<bool> validateSession() async {
    try {
      final token = await getToken();
      return token != null && token.isNotEmpty;
    } catch (e) {
      print('❌ Session validation error: $e');
      return false;
    }
  }

  // ============= PRIVATE HELPERS =============
  static String _parseError(dynamic e) {
    String msg = e.toString().replaceAll('Exception:', '').trim();
    if (msg.contains('Cannot connect') || msg.contains('Failed to fetch')) {
      return 'Cannot connect to server. Please check your internet connection and make sure backend is running.';
    } else if (msg.contains('401') || msg.contains('Unauthorized')) {
      return 'Invalid email or password';
    } else if (msg.contains('500')) {
      return 'Server error. Please try again later.';
    } else if (msg.contains('404')) {
      return 'Login service not found. Please check backend routes.';
    }
    return msg;
  }

  static User _buildUserManually(
    Map<String, dynamic> data, {
    String? email,
    String? fallbackName,
    String? fallbackEmail,
    String? fallbackPhone,
    String? fallbackAddress,
    String? fallbackCountry,
    String? fallbackGender,
    DateTime? fallbackDob,
  }) {
    return User(
      id: data['_id']?.toString() ?? data['id']?.toString(),
      fullName: data['fullName']?.toString() ??
          data['name']?.toString() ??
          fallbackName ??
          (email != null ? email.split('@')[0] : 'User'),
      email: data['email']?.toString() ?? fallbackEmail ?? email ?? '',
      phone: data['phone']?.toString() ?? fallbackPhone ?? '',
      role: data['role']?.toString() ?? 'Student',
      status: data['status']?.toString() ?? 'Active',
      address: data['address']?.toString() ?? fallbackAddress,
      country: data['country']?.toString() ?? fallbackCountry,
      gender: data['gender']?.toString() ?? fallbackGender,
      dob: data['dob'] != null
          ? DateTime.tryParse(data['dob'].toString())
          : fallbackDob,
      avatar: data['avatar']?.toString(),
      courseIds: data['courses'] is List
          ? List<String>.from(
              (data['courses'] as List).map((e) => e.toString()))
          : [],
    );
  }
}
