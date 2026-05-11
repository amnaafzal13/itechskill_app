import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

class ApiService {
  static String? _cachedToken;

  // ============= BASE URL =============
  static const String _serverRoot = 'https://itechskill.com';

  static String get baseUrl {
    if (kIsWeb) return 'https://corsproxy.io/?https://itechskill.com/api';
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
      debugPrint('✅ Token saved successfully');
    } catch (e) {
      debugPrint('❌ Error saving token: $e');
    }
  }

  static Future<void> removeToken() async {
    _cachedToken = null;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('token');
      debugPrint('✅ Token removed');
    } catch (e) {
      // ignore
    }
  }

  static Future<void> saveUserData(Map<String, dynamic> userData) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('userData', json.encode(userData));
      debugPrint('✅ User data saved');
    } catch (e) {
      debugPrint('❌ Error saving user data: $e');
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
      debugPrint('✅ User data cleared');
    } catch (e) {
      // ignore
    }
  }

  // ============= AUTH METHODS =============
  static Future<Map<String, dynamic>> loginUser({
    required String email,
    required String password,
  }) async {
    final result = await login(email, password);
    if (result['token'] != null) {
      await saveToken(result['token']);
      await saveUserData(result['user'] ?? result);
    }
    return result;
  }

  static Future<Map<String, dynamic>> registerUserWithDetails({
    required String fullName,
    required String email,
    String? phone,
    required String password,
    required String confirmPassword,
  }) async {
    final result = await registerUser({
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'password': password,
      'confirmPassword': confirmPassword,
    });
    if (result['token'] != null) {
      await saveToken(result['token']);
      await saveUserData(result['user'] ?? result);
    }
    return result;
  }

  // ============= VIDEO URL HELPERS =============
  static String resolveVideoUrl(Map<String, dynamic> lecture) {
    // ✅ Print full lecture to see exactly what backend returns
    debugPrint('🔍 Full lecture object: ${json.encode(lecture)}');

    // Check all possible field names
    final candidates = [
      lecture['videoPath'],
      lecture['video_path'],
      lecture['videoUrl'],
      lecture['video_url'],
      lecture['fileUrl'],
      lecture['file_url'],
      lecture['url'],
      lecture['video'],
      lecture['hlsUrl'],
      lecture['streamUrl'],
    ];

    for (final candidate in candidates) {
      final val = candidate?.toString() ?? '';
      if (val.isNotEmpty && val != 'null') {
        // If already a full URL, return as-is
        if (val.startsWith('http')) {
          debugPrint('✅ Resolved full URL: $val');
          return val;
        }
        // Otherwise prepend server root
        final full = 'https://itechskill.com$val';
        debugPrint('✅ Resolved relative path: $full');
        return full;
      }
    }

    debugPrint('⚠️ No video found for lecture: ${lecture['_id']} → keys: ${lecture.keys.toList()}');
    return '';
  }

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

  // ✅ FIXED: pass studentId as query param (matches web frontend behaviour)
  static Future<Map<String, dynamic>> getCourseLectures(String courseId) async {
    final userData = await getUserData();
    final studentId = (userData?['id'] ?? userData?['_id'] ?? '').toString();

    final endpoint = studentId.isNotEmpty
        ? 'lectures/course/$courseId?studentId=$studentId'
        : 'lectures/course/$courseId';

    debugPrint('📡 Fetching lectures: $baseUrl/$endpoint');
    final response = await get(endpoint);

    debugPrint('📦 Raw lectures response: ${json.encode(response)}');

    if (response['success'] == true && response['lectures'] != null) {
      response['lectures'] = processLectures(response['lectures'], courseId);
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

  // ============= ENROLLED COURSES =============
  static Future<List<dynamic>> getEnrolledCourses() async {
    try {
      // Try multiple possible endpoints
      List<String> endpoints = [
        'students/enrolled-courses',
        'courses/enrolled',
        'enrollments/my-courses',
        'my-courses',
      ];
      for (final endpoint in endpoints) {
        try {
          final response = await get(endpoint);
          // If response is a list, assume it's the courses
          if (response is List) {
            return response;
          }
          // If response is a map with a 'courses' key
          if (response is Map && response['courses'] is List) {
            return response['courses'];
          }
          if (response is Map && response['data'] is List) {
            return response['data'];
          }
        } catch (_) {
          // Try next endpoint
          continue;
        }
      }
      // Fallback: return empty list
      return [];
    } catch (e) {
      debugPrint('Error fetching enrolled courses: $e');
      return [];
    }
  }

  // ============= FEE STRUCTURE METHODS =============
  static Future<Map<String, dynamic>?> getAllPrograms() async {
    try {
      final response = await get('programs');
      return response as Map<String, dynamic>;
    } catch (e) {
      debugPrint('Error fetching programs: $e');
      return null;
    }
  }

  // ✅ FIXED: always returns a List<dynamic> (never null)
  static Future<List<dynamic>> getDiplomas() async {
    try {
      final response = await get('diplomas/admin/all');
      if (response is List) {
        return response;
      } else if (response is Map<String, dynamic> && response['data'] != null) {
        return response['data'] as List;
      }
      return [];
    } catch (e) {
      debugPrint('Error fetching diplomas: $e');
      return [];
    }
  }

  // ✅ NEW: fetch diploma by slug for detail screen
  static Future<Map<String, dynamic>?> getDiplomaBySlug(String slug) async {
    try {
      final response = await get('diplomas/slug/$slug');
      if (response is Map<String, dynamic>) {
        return response;
      }
      return null;
    } catch (e) {
      debugPrint('Error fetching diploma by slug: $e');
      return null;
    }
  }

  // ============= CART METHODS =============
  static Future<Map<String, dynamic>> getCart() async {
    try {
      final response = await get('cart');
      if (response is Map<String, dynamic>) {
        return response;
      }
      return {'items': [], 'total': 0, 'discount': 0};
    } catch (e) {
      debugPrint('Error fetching cart: $e');
      return {'items': [], 'total': 0, 'discount': 0, 'error': e.toString()};
    }
  }

  static Future<Map<String, dynamic>> addToCart(String courseId) async {
    return await postWithToken('cart/add', {'courseId': courseId});
  }

  static Future<Map<String, dynamic>> removeFromCart(String courseId) async {
    return await postWithToken('cart/remove', {'courseId': courseId});
  }

  static Future<Map<String, dynamic>> clearCart() async {
    return await postWithToken('cart/clear', {});
  }

  static Future<Map<String, dynamic>> getCheckoutSummary() async {
    try {
      final response = await get('checkout/summary');
      if (response is Map<String, dynamic>) {
        return response;
      }
      return {'items': [], 'total': 0, 'discount': 0};
    } catch (e) {
      debugPrint('Error fetching checkout summary: $e');
      return {'items': [], 'total': 0, 'discount': 0, 'error': e.toString()};
    }
  }

  static Future<Map<String, dynamic>> applyCoupon(String code) async {
    return await postWithToken('cart/apply-coupon', {'code': code});
  }

  // ============= ORDER METHODS =============
  static Future<Map<String, dynamic>> submitOrder({
    required Map<String, dynamic> orderData,
    File? screenshot,
  }) async {
    try {
      final token = await getToken();
      final userData = await getUserData();

      // Generate unique order ID
      final orderId = 'ORD_${DateTime.now().millisecondsSinceEpoch}';

      // Prepare complete order data with user info
      final completeOrderData = {
        'orderId': orderId,
        'userId': userData?['_id'] ?? userData?['id'] ?? userData?['email'] ?? 'guest',
        'userName': userData?['name'] ?? userData?['fullName'] ?? 'Guest',
        'userEmail': userData?['email'] ?? 'guest@example.com',
        'userPhone': userData?['phone'] ?? '',
        'orderDate': DateTime.now().toIso8601String(),
        'orderTimestamp': DateTime.now().millisecondsSinceEpoch,
        'status': screenshot != null ? 'pending_verification' : 'pending_whatsapp',
        ...orderData,
      };

      // Create multipart request
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl/orders'),
      );

      // Add headers
      request.headers['Accept'] = 'application/json';

      if (token != null && token.isNotEmpty) {
        request.headers['Authorization'] = 'Bearer $token';
      }

      // ✅ Send each field separately so backend can destructure them
      final coursesList = orderData['courses'];
      if (coursesList is List) {
        final cleanCourses = coursesList.map((c) {
          final course = Map<String, dynamic>.from(c as Map);
          return {
            'courseId': course['courseId']?.toString() ?? '',
            'title': course['title']?.toString() ?? '',
            'price': course['price'] ?? 0,
            'thumbnail': course['thumbnail']?.toString() ?? '',
            'instructor': course['instructor']?.toString() ?? '',
          };
        }).toList();
        request.fields['courses'] = json.encode(cleanCourses);
      } else {
        request.fields['courses'] = '[]';
      }

      request.fields['totalAmount'] = orderData['totalAmount']?.toString() ?? '0';
      request.fields['amount'] = orderData['totalAmount']?.toString() ?? '0';
      request.fields['subtotal'] = (orderData['subtotal'] ?? 0).toString();
      request.fields['tax'] = (orderData['tax'] ?? 0).toString();
      request.fields['paymentMethod'] = orderData['paymentMethod']?.toString() ?? '';
      request.fields['transactionId'] = (orderData['transactionId'] ?? '').toString().trim();
      request.fields['orderId'] = orderId;
      request.fields['userId'] = completeOrderData['userId']?.toString() ?? '';
      request.fields['userName'] = completeOrderData['userName']?.toString() ?? '';
      request.fields['userEmail'] = completeOrderData['userEmail']?.toString() ?? '';
      request.fields['userPhone'] = completeOrderData['userPhone']?.toString() ?? '';
      request.fields['status'] = 'pending';

      // Add screenshot if provided
      if (screenshot != null) {
        final fileStream = await http.MultipartFile.fromPath(
          'screenshot',
          screenshot.path,
          filename: 'payment_proof_$orderId.jpg',
        );
        request.files.add(fileStream);
      }

      debugPrint('📡 Submitting order to: ${request.url}');
      debugPrint('📡 Order Data: ${json.encode(completeOrderData)}');

      final response = await request.send().timeout(const Duration(seconds: 60));
      final responseBody = await response.stream.bytesToString();

      debugPrint('📡 Order Response Status: ${response.statusCode}');
      debugPrint('📡 Order Response Body: $responseBody');

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final decoded = json.decode(responseBody);
        if (decoded['success'] == true || decoded['order'] != null) {
          await _storeOrderLocally(completeOrderData, screenshot);
          return {
            'success': true,
            'orderId': orderId,
            'order': decoded,
            'message': 'Order submitted successfully!',
          };
        } else {
          // Store locally even if server response indicates failure
          await _storeOrderLocally(completeOrderData, screenshot);
          return {
            'success': true,
            'orderId': orderId,
            'message': 'Order saved locally. Server response: ${decoded['message'] ?? 'unknown'}',
            'isLocal': true,
          };
        }
      } else {
        // Server error - store locally as fallback
        debugPrint('Server error (${response.statusCode}), storing order locally');
        final localResult = await _storeOrderLocally(completeOrderData, screenshot);
        return {
          'success': true,
          'orderId': orderId,
          'order': completeOrderData,
          'message': 'Order saved locally. Will sync when online.',
          'isLocal': true,
          ...localResult,
        };
      }
    } on http.ClientException catch (e) {
      // Network error - store locally
      debugPrint('Network error: ${e.message}, storing order locally');
      final localResult = await _storeOrderLocally(orderData, screenshot);
      return {
        'success': true,
        'orderId': 'LOCAL_${DateTime.now().millisecondsSinceEpoch}',
        'order': orderData,
        'message': 'Order saved locally. Will sync when online.',
        'isLocal': true,
        ...localResult,
      };
    } catch (e) {
      // Any other error - store locally
      debugPrint('Error in submitOrder: $e, storing order locally');
      final localResult = await _storeOrderLocally(orderData, screenshot);
      return {
        'success': true,
        'orderId': 'LOCAL_${DateTime.now().millisecondsSinceEpoch}',
        'order': orderData,
        'message': 'Order saved locally. Error: $e',
        'isLocal': true,
        ...localResult,
      };
    }
  }

  static Future<Map<String, dynamic>> _storeOrderLocally(
    Map<String, dynamic> orderData,
    File? screenshot,
  ) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> ordersJson = prefs.getStringList('local_orders') ?? [];

      final orderWithId = {
        'orderId': 'LOCAL_${DateTime.now().millisecondsSinceEpoch}',
        'createdAt': DateTime.now().toIso8601String(),
        'isLocal': true,
        ...orderData,
      };

      if (screenshot != null) {
        try {
          final appDir = await getApplicationDocumentsDirectory();
          final fileName = 'order_${orderWithId['orderId']}.jpg';
          final savedImage = File('${appDir.path}/$fileName');
          await screenshot.copy(savedImage.path);
          orderWithId['screenshotPath'] = savedImage.path;
        } catch (e) {
          debugPrint('Error saving screenshot locally: $e');
        }
      }

      ordersJson.add(json.encode(orderWithId));
      await prefs.setStringList('local_orders', ordersJson);
      debugPrint('✅ Order stored locally with ID: ${orderWithId['orderId']}');

      return {
        'orderId': orderWithId['orderId'],
        'isLocal': true,
      };
    } catch (e) {
      debugPrint('Error storing order locally: $e');
      return {'error': e.toString()};
    }
  }

  static Future<List<Map<String, dynamic>>> getAllOrders() async {
    final List<Map<String, dynamic>> allOrders = [];

    try {
      final serverOrders = await getMyOrders();
      if (serverOrders.isNotEmpty) {
        allOrders.addAll(serverOrders.map((o) => {
          ...o as Map<String, dynamic>,
          'source': 'server',
        }));
      }
    } catch (e) {
      debugPrint('Error fetching server orders: $e');
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      final List<String> localOrdersJson = prefs.getStringList('local_orders') ?? [];
      for (final orderJson in localOrdersJson) {
        try {
          final order = json.decode(orderJson) as Map<String, dynamic>;
          order['source'] = 'local';
          allOrders.add(order);
        } catch (e) {
          debugPrint('Error parsing local order: $e');
        }
      }
    } catch (e) {
      debugPrint('Error fetching local orders: $e');
    }

    allOrders.sort((a, b) {
      final dateA = a['orderTimestamp'] ?? a['createdAt'] ?? 0;
      final dateB = b['orderTimestamp'] ?? b['createdAt'] ?? 0;
      if (dateA is int && dateB is int) {
        return dateB.compareTo(dateA);
      }
      return 0;
    });

    return allOrders;
  }

  static Future<List<dynamic>> getMyOrders() async {
    try {
      final response = await get('orders/my-orders');
      if (response is List) {
        return response;
      } else if (response is Map<String, dynamic> && response['orders'] != null) {
        return response['orders'] as List;
      } else if (response is Map<String, dynamic> && response['data'] != null) {
        return response['data'] as List;
      }
      return [];
    } catch (e) {
      debugPrint('Error fetching orders: $e');
      return [];
    }
  }

  static Future<Map<String, dynamic>> getOrderById(String orderId) async {
    try {
      return await get('orders/$orderId') as Map<String, dynamic>;
    } catch (e) {
      try {
        final prefs = await SharedPreferences.getInstance();
        final List<String> localOrdersJson = prefs.getStringList('local_orders') ?? [];
        for (final orderJson in localOrdersJson) {
          final order = json.decode(orderJson) as Map<String, dynamic>;
          if (order['orderId'] == orderId) {
            return order;
          }
        }
      } catch (e) {
        debugPrint('Error finding local order: $e');
      }
      throw Exception('Order not found');
    }
  }

  static Future<Map<String, dynamic>> updateOrderStatus(
    String orderId,
    String status,
  ) async {
    return await put('orders/$orderId/status', {'status': status});
  }

  static Future<void> syncLocalOrders() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final List<String> localOrdersJson = prefs.getStringList('local_orders') ?? [];

      if (localOrdersJson.isEmpty) return;

      for (final orderJson in localOrdersJson) {
        try {
          final order = json.decode(orderJson) as Map<String, dynamic>;
          await submitOrder(orderData: order, screenshot: null);
        } catch (e) {
          debugPrint('Error syncing order: $e');
        }
      }

      await prefs.remove('local_orders');
      debugPrint('✅ Local orders synced to server');
    } catch (e) {
      debugPrint('Error syncing local orders: $e');
    }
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

  // ✅ FIXED: handles 304 and empty body
  static Future<dynamic> get(String endpoint) async {
    try {
      final headers = await _authHeaders();
      final url = Uri.parse('$baseUrl/$endpoint');
      debugPrint('📡 GET → $url');

      final response = await http
          .get(url, headers: headers)
          .timeout(const Duration(seconds: 30));

      debugPrint('📡 GET ← ${response.statusCode}');

      // ✅ 200–299 and 304 are all acceptable (304 = not modified, cached)
      if (response.statusCode >= 200 && response.statusCode < 300 || response.statusCode == 304) {
        if (response.body.isEmpty) {
          // For list endpoints, return empty list; for objects, return empty map
          if (endpoint.contains('diplomas') || endpoint.contains('courses') || endpoint.contains('programs')) {
            return [];
          }
          return {};
        }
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

  static Future<dynamic> getWithHeaders(
    String endpoint, {
    required Map<String, String> headers,
  }) async {
    try {
      final token = await getToken();
      final url = Uri.parse('$baseUrl/$endpoint');
      debugPrint('📡 GET (custom headers) → $url');

      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          if (!kIsWeb) 'x-client-type': 'flutter',
          if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
          ...headers,
        },
      ).timeout(const Duration(seconds: 30));

      debugPrint('📡 GET (custom headers) ← ${response.statusCode}');

      if (response.statusCode >= 200 && response.statusCode < 300 || response.statusCode == 304) {
        if (response.body.isEmpty) return {};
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

  static Future<Map<String, dynamic>> registerUser(Map<String, dynamic> userData) async {
    final deviceId = await getDeviceId();
    return post('auth/register', {
      'fullName': userData['fullName'],
      'email': userData['email'],
      'phone': userData['phone'] ?? '',
      'password': userData['password'],
      'confirmPassword': userData['confirmPassword'],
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