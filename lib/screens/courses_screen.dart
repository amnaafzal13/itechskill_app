import 'package:flutter/material.dart';
import '../models/course_model.dart';
import '../services/api_service.dart';
import 'package:itechskill_app/screens/coursevideo_screen.dart';

// ─────────────────────────────────────────────
// MY COURSES SCREEN
// ─────────────────────────────────────────────
class MyCoursesScreen extends StatefulWidget {
  const MyCoursesScreen({super.key});

  @override
  State<MyCoursesScreen> createState() => _MyCoursesScreenState();
}

class _MyCoursesScreenState extends State<MyCoursesScreen> {
  List<Course> _courses = [];
  List<Course> _filteredCourses = [];
  bool _isLoading = true;
  String? _error;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadCourses();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredCourses = _courses.where((course) {
        return course.title.toLowerCase().contains(query) ||
            course.description.toLowerCase().contains(query) ||
            course.category.toLowerCase().contains(query);
      }).toList();
    });
  }

  Future<void> _loadCourses() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      // ✅ Step 1: Get logged-in student's ID
      final userData = await ApiService.getUserData();
      debugPrint('👤 userData: $userData');

      if (userData == null) {
        setState(() {
          _error = 'User not logged in. Please login again.';
          _isLoading = false;
        });
        return;
      }

      // ✅ Login returns: { id: user._id, name, email, role }
      final String studentId =
          (userData['id'] ?? userData['_id'] ?? '').toString();
      debugPrint('👤 Student ID: $studentId');

      if (studentId.isEmpty) {
        setState(() {
          _error = 'Could not find student ID. Please login again.';
          _isLoading = false;
        });
        return;
      }

      // ✅ Step 2: Fetch enrollments
      // Backend returns plain array:
      // [ { _id, student: {...}, course: { title, description, duration, price, category }, isPaid, ... } ]
      final dynamic response =
          await ApiService.get('enrollments/student/$studentId');

      debugPrint('📦 Raw response type: ${response.runtimeType}');
      debugPrint('📦 Raw response: $response');

      // ✅ Step 3: Response is a plain List (no wrapper)
      List<dynamic> enrollmentList = [];
      if (response is List) {
        enrollmentList = response;
      } else if (response is Map) {
        enrollmentList = (response['data'] ??
            response['enrollments'] ??
            response['result'] ??
            []) as List;
      }

      debugPrint('📦 Enrollment count: ${enrollmentList.length}');

      // ✅ Step 4: Extract course from each enrollment
      // KEY: backend uses 'course' field (not 'courseId') — populated with course object
      final List<Course> courses = [];

      for (final enrollment in enrollmentList) {
        if (enrollment is! Map) continue;

        final dynamic courseData = enrollment['course']; // ← 'course' not 'courseId'
        debugPrint('📘 courseData type: ${courseData.runtimeType}');
        debugPrint('📘 courseData: $courseData');

        if (courseData == null) {
          debugPrint('⚠️ Skipping — course is null');
          continue;
        }

        if (courseData is Map) {
          // ✅ Populated object — parse directly
          try {
            final course =
                Course.fromJson(Map<String, dynamic>.from(courseData));
            courses.add(course);
            debugPrint('✅ Added course: ${course.title}');
          } catch (e) {
            debugPrint('❌ Error parsing course: $e');
            debugPrint('❌ courseData was: $courseData');
          }
        } else if (courseData is String) {
          // Not populated — fetch individually
          try {
            final dynamic courseResponse =
                await ApiService.get('courses/$courseData');
            final dynamic raw = (courseResponse is Map)
                ? (courseResponse['data'] ?? courseResponse)
                : null;
            if (raw is Map) {
              final course =
                  Course.fromJson(Map<String, dynamic>.from(raw));
              courses.add(course);
              debugPrint('✅ Fetched course by ID: ${course.title}');
            }
          } catch (e) {
            debugPrint('❌ Error fetching course $courseData: $e');
          }
        }
      }

      if (!mounted) return;
      setState(() {
        _courses = courses;
        _filteredCourses = courses;
        _isLoading = false;
      });

      debugPrint('✅ Total enrolled courses loaded: ${courses.length}');
    } catch (e) {
      debugPrint('❌ Error loading enrolled courses: $e');
      if (!mounted) return;
      setState(() {
        _error = 'Failed to load courses. Please try again.\n$e';
        _isLoading = false;
      });
    }
  }

  int get _totalCourses => _courses.length;
  int get _completedCourses => 0;
  int get _unlockedCourses => _courses.where((c) => c.price == 0).length;
  int get _lockedCourses => _courses.where((c) => c.price > 0).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F8),
      body: RefreshIndicator(
        onRefresh: _loadCourses,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Header ──
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Row(
                    children: [
                      Text('🎓', style: TextStyle(fontSize: 20)),
                      SizedBox(width: 8),
                      Text(
                        'My Courses',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A1035),
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: _loadCourses,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0xFF3D1A6E),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: const BoxDecoration(
                              color: Color(0xFF4CAF50),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 5),
                          const Text(
                            'Live Data',
                            style: TextStyle(
                                fontSize: 10, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              const Text(
                'Track your progress, access course materials, and continue learning',
                style: TextStyle(fontSize: 11, color: Colors.grey),
              ),
              const SizedBox(height: 14),

              // ── Stats Row ──
              Row(
                children: [
                  _StatCard(
                    value: '$_totalCourses',
                    label: 'TOTAL COURSES',
                    color: const Color(0xFF3D1A6E),
                  ),
                  const SizedBox(width: 8),
                  _StatCard(
                    value: '$_completedCourses',
                    label: 'COMPLETED',
                    color: const Color(0xFF2E7D32),
                  ),
                  const SizedBox(width: 8),
                  _StatCard(
                    value: '$_unlockedCourses',
                    label: 'UNLOCKED',
                    color: const Color(0xFFD4A017),
                  ),
                  const SizedBox(width: 8),
                  const _StatCard(
                    value: '0%',
                    label: 'AVG PROGRESS',
                    color: Color(0xFFD4A017),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // ── Search Bar ──
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  children: [
                    Icon(Icons.search,
                        color: Colors.grey.shade400, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: 'Search your courses...',
                          hintStyle: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 13,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 10),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              // ── Your Courses Label ──
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 3,
                        height: 15,
                        decoration: BoxDecoration(
                          color: const Color(0xFF3D1A6E),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 7),
                      const Text(
                        'Your Courses',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A1035),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    '$_totalCourses courses   $_unlockedCourses unlocked • $_lockedCourses locked',
                    style:
                        const TextStyle(fontSize: 10, color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // ── Loading / Error / Course Cards ──
              if (_isLoading)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(40),
                    child: CircularProgressIndicator(
                        color: Color(0xFF3D1A6E)),
                  ),
                )
              else if (_error != null)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(30),
                    child: Column(
                      children: [
                        const Icon(Icons.error_outline,
                            color: Colors.red, size: 48),
                        const SizedBox(height: 12),
                        Text(
                          _error!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.red),
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: _loadCourses,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF3D1A6E),
                          ),
                          child: const Text('Retry',
                              style: TextStyle(color: Colors.white)),
                        ),
                      ],
                    ),
                  ),
                )
              else if (_filteredCourses.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(30),
                    child: Column(
                      children: [
                        Icon(Icons.school_outlined,
                            color: Colors.grey, size: 48),
                        SizedBox(height: 12),
                        Text(
                          'No enrolled courses found',
                          style: TextStyle(color: Colors.grey, fontSize: 16),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Ask your admin to enroll you in a course',
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                )
              else
                ..._filteredCourses
                    .map((course) => _CourseCard(course: course)),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// STAT CARD
// ─────────────────────────────────────────────
class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final Color color;

  const _StatCard({
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 8,
                color: Colors.grey,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// COURSE CARD
// ─────────────────────────────────────────────
class _CourseCard extends StatelessWidget {
  final Course course;
  const _CourseCard({required this.course});

  bool get _isUnlocked => course.price == 0;
  String get _accessType => _isUnlocked ? 'Free' : 'Paid (Unlocked)';

  void _continueLearning(BuildContext context) {
    // Check if course has an id
    if (course.id.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Course ID not found'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // ADD DEBUG PRINT TO CHECK WHAT'S BEING PASSED
    debugPrint('📤 Navigating to CourseVideoScreen with:');
    debugPrint('   courseId: ${course.id}');
    debugPrint('   courseTitle: ${course.title}');
    debugPrint('   thumbnailUrl: ${course.thumbnail}');

    // Navigate to video player with the course
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CourseVideoScreen(
          courseId: course.id,
          courseTitle: course.title,
          thumbnailUrl: course.thumbnail,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Status + Access Row ──
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                  border:
                      Border.all(color: Colors.grey.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    Icon(Icons.menu_book_outlined,
                        size: 10, color: Colors.grey.shade600),
                    const SizedBox(width: 4),
                    Text(
                      course.level.toUpperCase(),
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade600,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _isUnlocked
                      ? const Color(0xFFE8F5E9)
                      : const Color(0xFFFFEBEE),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: _isUnlocked
                        ? const Color(0xFF81C784)
                        : const Color(0xFFEF9A9A),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      _isUnlocked
                          ? Icons.lock_open_rounded
                          : Icons.lock_rounded,
                      size: 10,
                      color: _isUnlocked
                          ? const Color(0xFF2E7D32)
                          : Colors.red,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _accessType,
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                        color: _isUnlocked
                            ? const Color(0xFF2E7D32)
                            : Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3E5F5),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '${course.totalLectures} lectures',
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF3D1A6E),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // ── Thumbnail ──
          if (course.thumbnail.isNotEmpty)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                course.thumbnail,
                height: 140,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 140,
                  color: const Color(0xFFEDE7F6),
                  child: const Center(
                    child: Icon(Icons.image_not_supported_outlined,
                        color: Colors.grey),
                  ),
                ),
              ),
            ),
          if (course.thumbnail.isNotEmpty) const SizedBox(height: 10),

          // ── Title ──
          Text(
            course.title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1035),
            ),
          ),
          const SizedBox(height: 6),

          // ── Description ──
          Text(
            course.description,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.grey,
              height: 1.4,
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),

          // ── Category Tag ──
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFEDE7F6),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.label_outline_rounded,
                    size: 10, color: Color(0xFF3D1A6E)),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    course.category,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Color(0xFF3D1A6E),
                      fontWeight: FontWeight.w500,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // ── Continue Learning Button ──
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _continueLearning(context),
              icon: const Icon(Icons.play_arrow_rounded,
                  color: Colors.white, size: 16),
              label: const Text(
                'Continue Learning →',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF3D1A6E),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}