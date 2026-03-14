import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';

class ApiService {
  static String? _cachedToken;

  // ============= BASE URL =============
  // ✅ FIXED: Point to production server where videos actually exist
  // Local backend has NO video files — they only exist on itechskill.com
  //
  // 🔧 Switch environments here:
  //   Production (videos exist here) → 'https://itechskill.com'   ✅ USE THIS
  //   Physical Android + local dev   → 'http://192.168.18.52:5000' ❌ no videos
  //   Android Emulator + local dev   → 'http://10.0.2.2:5000'      ❌ no videos
  static const String _serverRoot = 'https://itechskill.com';

  static String get baseUrl {
    if (kIsWeb) return 'https://itechskill.com/api';
    return '$_serverRoot/api';
  }

  static String get mediaBaseUrl {
    if (kIsWeb) return 'https://itechskill.com';
    return _serverRoot;
  }

  // ============= DEVICE ID =============
  static Future<String> getDeviceId() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String? deviceId = prefs.getString('deviceId');
      if (deviceId == null || deviceId.isEmpty) {
        deviceId = 'device_${DateTime.now().millisecondsSinceEpoch}';
        await prefs.setString('deviceId', deviceId);
      }
      return deviceId;
    } catch (e) {
      return 'device_fallback_${DateTime.now().millisecondsSinceEpoch}';
    }
  }

  // ============= TOKEN & USER DATA MANAGEMENT =============
  static Future<String?> getToken() async {
    if (_cachedToken != null && _cachedToken!.isNotEmpty) return _cachedToken;
    try {
      final prefs = await SharedPreferences.getInstance();
      _cachedToken = prefs.getString('token');
      return _cachedToken;
    } catch (e) {
      return null;
    }
  }

  static Future<void> saveToken(String token) async {
    _cachedToken = token;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', token);
    } catch (e) {
      // Token still cached in memory
    }
  }

  static Future<void> removeToken() async {
    _cachedToken = null;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('token');
    } catch (e) {
      // ignore
    }
  }

  static Future<void> saveUserData(Map<String, dynamic> userData) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('userData', json.encode(userData));
    } catch (e) {
      // ignore
    }
  }

  static Future<Map<String, dynamic>?> getUserData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? userDataString = prefs.getString('userData');
      if (userDataString != null && userDataString.isNotEmpty) {
        return json.decode(userDataString);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static Future<void> clearUserData() async {
    _cachedToken = null;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('token');
      await prefs.remove('userData');
      // ✅ Do NOT remove deviceId — must persist across logins!
    } catch (e) {
      // ignore
    }
  }

  // ============= VIDEO URL HELPERS =============

  /// Resolves the best available video URL from a lecture object.
  /// Priority: videoUrlFull → videoUrl → videoPath
  /// Always ensures URL points to production server.
static String resolveVideoUrl(Map<String, dynamic> lecture) {
  // ✅ videoPath is the only real field — videoUrl is always empty
  final videoPath = lecture['videoPath']?.toString() ?? '';
  if (videoPath.isNotEmpty && videoPath != 'null') {
    final full = 'https://itechskill.com$videoPath';
    debugPrint('✅ Resolved: $full');
    return full;
  }

  debugPrint('⚠️ No video for lecture: ${lecture['_id']}');
  return '';
}

  /// Ensures URL is absolute and points to correct server.
  /// Fixes localhost URLs to use production domain.
  static String _fixUrl(String url) {
    if (url.startsWith('http://') || url.startsWith('https://')) {
      // ✅ Fix localhost or local IP → production server
      if (url.contains('localhost') || url.contains('192.168.') || url.contains('10.0.2.2')) {
        // Replace local address with production
        final uri = Uri.parse(url);
        final fixed = url.replaceFirst(
          '${uri.scheme}://${uri.host}${uri.port != 80 && uri.port != 443 ? ':${uri.port}' : ''}',
          _serverRoot,
        );
        debugPrint('🔧 Fixed local URL → $fixed');
        return fixed;
      }
      return url;
    }
    // Relative path → prepend mediaBaseUrl
    return '$mediaBaseUrl${url.startsWith('/') ? '' : '/'}$url';
  }

  /// Process lectures — resolves correct video URLs from backend response.
  static List<Map<String, dynamic>> processLectures(
    List<dynamic> lectures,
    String courseId,
  ) {
    return lectures.map((lecture) {
      final Map<String, dynamic> l = Map<String, dynamic>.from(lecture as Map);

      final String resolvedUrl = resolveVideoUrl(l);

      l['videoUrlFull'] = resolvedUrl;
      l['videoUrl'] = resolvedUrl;
      l['videoPath'] = resolvedUrl;

      debugPrint('🎬 Lecture: ${l['title']}');
      debugPrint('🎬 Video URL: $resolvedUrl');

      return l;
    }).toList();
  }

  // ============= COURSE-SPECIFIC METHODS =============

  static Future<Map<String, dynamic>> getCourses() async {
    return await get('courses') as Map<String, dynamic>;
  }

  static Future<Map<String, dynamic>> getCourse(String courseId) async {
    return await get('courses/$courseId') as Map<String, dynamic>;
  }

  static Future<Map<String, dynamic>> getCourseLectures(
    String courseId,
  ) async {
    final response = await get('courses/$courseId/lectures');
    if (response['success'] == true && response['lectures'] != null) {
      response['lectures'] = processLectures(response['lectures'], courseId);
    }

    // 🔍 Debug: verify first lecture URL
    if (response['lectures'] != null &&
        (response['lectures'] as List).isNotEmpty) {
      final first = response['lectures'][0];
      debugPrint('✅ First lecture: ${first['title']}');
      debugPrint('✅ Video URL: ${first['videoUrlFull']}');
    }

    return response;
  }

  static Future<Map<String, dynamic>> getCoursePrice(String courseId) async {
    try {
      final url = Uri.parse('$baseUrl/courses/$courseId/price');
      final response = await http
          .get(url, headers: _baseHeaders)
          .timeout(const Duration(seconds: 30));
      if (response.statusCode >= 200 && response.statusCode < 300) {
        return json.decode(response.body);
      } else {
        throw Exception(_parseError(response.body, response.statusCode));
      }
    } on http.ClientException catch (e) {
      throw Exception('Cannot connect to server. (${e.message})');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Unexpected error: $e');
    }
  }

  static Future<Map<String, dynamic>> enrollInCourse(String courseId) async {
    return await postWithToken('courses/enroll/$courseId', {});
  }

  // ============= HEADERS =============
  static Map<String, String> get _baseHeaders => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        if (!kIsWeb) 'x-client-type': 'flutter',
      };

  static Future<Map<String, String>> _authHeaders() async {
    final token = await getToken();
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (!kIsWeb) 'x-client-type': 'flutter',
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };
  }

  // ============= HTTP METHODS =============

  static Future<Map<String, dynamic>> post(
    String endpoint,
    Map<String, dynamic> data,
  ) async {
    try {
      final url = Uri.parse('$baseUrl/$endpoint');
      final response = await http
          .post(url, headers: _baseHeaders, body: json.encode(data))
          .timeout(const Duration(seconds: 30));

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return response.body.isNotEmpty
            ? json.decode(response.body)
            : {'success': true};
      } else {
        throw Exception(_parseError(response.body, response.statusCode));
      }
    } on http.ClientException catch (e) {
      throw Exception('Cannot connect to server. (${e.message})');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Unexpected error: $e');
    }
  }

  static Future<Map<String, dynamic>> postWithToken(
    String endpoint,
    Map<String, dynamic> data,
  ) async {
    try {
      final headers = await _authHeaders();
      final url = Uri.parse('$baseUrl/$endpoint');
      final response = await http
          .post(url, headers: headers, body: json.encode(data))
          .timeout(const Duration(seconds: 30));

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return json.decode(response.body);
      } else if (response.statusCode == 401) {
        throw Exception('Unauthorized. Please login again.');
      } else {
        throw Exception(_parseError(response.body, response.statusCode));
      }
    } on http.ClientException catch (e) {
      throw Exception('Cannot connect to server. (${e.message})');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Unexpected error: $e');
    }
  }

  static Future<dynamic> get(String endpoint) async {
    try {
      final headers = await _authHeaders();
      final url = Uri.parse('$baseUrl/$endpoint');
      debugPrint('📡 GET → $url');

      final response = await http
          .get(url, headers: headers)
          .timeout(const Duration(seconds: 30));

      debugPrint('📡 GET ← ${response.statusCode}');

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return json.decode(response.body);
      } else if (response.statusCode == 401) {
        throw Exception('Unauthorized. Please login again.');
      } else {
        throw Exception(_parseError(response.body, response.statusCode));
      }
    } on http.ClientException catch (e) {
      throw Exception('Cannot connect to server. (${e.message})');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Unexpected error: $e');
    }
  }

  static Future<Map<String, dynamic>> put(
    String endpoint,
    Map<String, dynamic> data,
  ) async {
    try {
      final headers = await _authHeaders();
      final url = Uri.parse('$baseUrl/$endpoint');
      final response = await http
          .put(url, headers: headers, body: json.encode(data))
          .timeout(const Duration(seconds: 30));

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return json.decode(response.body);
      } else if (response.statusCode == 401) {
        throw Exception('Unauthorized. Please login again.');
      } else {
        throw Exception(_parseError(response.body, response.statusCode));
      }
    } on http.ClientException catch (e) {
      throw Exception('Cannot connect to server. (${e.message})');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Unexpected error: $e');
    }
  }

  // ============= ERROR HELPER =============
  static String _parseError(String body, int statusCode) {
    try {
      final error = json.decode(body);
      if (error['errors'] != null && error['errors'] is List) {
        return (error['errors'] as List).join(', ');
      }
      return error['error'] ?? error['message'] ?? 'Server error: $statusCode';
    } catch (_) {
      return 'Server error: $statusCode';
    }
  }

  // ============= AUTH HELPERS =============
  static Future<Map<String, dynamic>> login(
    String email,
    String password,
  ) async {
    final deviceId = await getDeviceId();
    return post('auth/login', {
      'email': email,
      'password': password,
      'deviceId': deviceId,
    });
  }

  static Future<Map<String, dynamic>> resetPassword(
    String email,
    String newPassword,
  ) async {
    return post('auth/reset-password', {
      'email': email,
      'newPassword': newPassword,
    });
  }
}