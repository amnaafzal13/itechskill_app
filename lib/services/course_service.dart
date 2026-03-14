import '../models/course_model.dart';
import 'api_service.dart';

class CourseService {
  // Get all courses
  static Future<List<Course>> getCourses() async {
    try {
      final response = await ApiService.get('courses');
      
      if (response['success'] == true) {
        List<dynamic> data = response['data'];
        return data.map((json) => Course.fromJson(json)).toList();
      } else {
        throw Exception(response['error'] ?? 'Failed to fetch courses');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Get course by ID
  static Future<Course> getCourseById(String id) async {
    try {
      final response = await ApiService.get('courses/$id');
      
      if (response['success'] == true) {
        return Course.fromJson(response['data']);
      } else {
        throw Exception(response['error'] ?? 'Course not found');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Enroll in a course
  static Future<bool> enrollCourse(String courseId, String studentId) async {
    try {
      final response = await ApiService.post('enrollments', {
        'courseId': courseId,
        'studentId': studentId,
      });
      
      return response['success'] == true;
    } catch (e) {
      return false;
    }
  }

  // Get user's enrolled courses
  static Future<List<Course>> getMyCourses(String studentId) async {
    try {
      final response = await ApiService.get('enrollments/student/$studentId');
      
      if (response['success'] == true) {
        List<dynamic> data = response['data'];
        return data.map((json) => Course.fromJson(json['courseId'])).toList();
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }
}