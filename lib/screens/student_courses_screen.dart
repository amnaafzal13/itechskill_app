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
  List<_EnrolledItem> _items = [];
  List<_EnrolledItem> _filtered = [];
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
      _filtered = _items.where((item) {
        return item.course.title.toLowerCase().contains(query) ||
            item.course.description.toLowerCase().contains(query) ||
            item.course.category.toLowerCase().contains(query);
      }).toList();
    });
  }

  Future<void> _loadCourses() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      // ── Step 1: Get student ID ────────────────────────────────────────────
      final userData = await ApiService.getUserData();

      if (userData == null) {
        setState(() {
          _error = 'User not logged in. Please login again.';
          _isLoading = false;
        });
        return;
      }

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

      // ── Step 2: Fetch enrollments ─────────────────────────────────────────
      final dynamic response =
          await ApiService.get('enrollments/student/$studentId');

      debugPrint('📦 Raw response type: ${response.runtimeType}');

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

      // ── Step 3: Parse enrollments ─────────────────────────────────────────
      final List<_EnrolledItem> items = [];

      for (final enrollment in enrollmentList) {
        if (enrollment is! Map) continue;

        final dynamic courseData = enrollment['course'];
        debugPrint('📘 courseData: $courseData');

        if (courseData == null) {
          debugPrint('⚠️ Skipping — course is null');
          continue;
        }

        Map<String, dynamic>? courseMap;

        if (courseData is Map) {
          courseMap = Map<String, dynamic>.from(courseData);
        } else if (courseData is String) {
          // Not populated — fetch individually
          try {
            final dynamic res = await ApiService.get('courses/$courseData');
            final dynamic raw = (res is Map) ? (res['data'] ?? res) : null;
            if (raw is Map) {
              courseMap = Map<String, dynamic>.from(raw);
            }
          } catch (e) {
            debugPrint('❌ Error fetching course $courseData: $e');
          }
        }

        if (courseMap == null) continue;

        try {
          final course = Course.fromJson(courseMap);

          // ── Parse access info from enrollment fields ────────────────────
          final bool isPaid = enrollment['isPaid'] == true ||
              enrollment['grantedByAdmin'] == true;

          final int? lectureLimit = enrollment['lectureLimit'] != null
              ? int.tryParse(enrollment['lectureLimit'].toString())
              : null;

          final int accessedCount =
              (enrollment['accessedLectures'] as List? ?? []).length;

          final String? endDateStr = enrollment['endDate']?.toString();
          DateTime? endDate;
          bool isExpired = false;
          int? daysRemaining;

          if (endDateStr != null &&
              endDateStr != 'null' &&
              endDateStr.isNotEmpty) {
            endDate = DateTime.tryParse(endDateStr);
            if (endDate != null) {
              final msLeft =
                  endDate.difference(DateTime.now()).inMilliseconds;
              daysRemaining = (msLeft / 86400000).ceil();
              isExpired = msLeft < 0;
            }
          }

          final bool isFree = course.price == 0;
          final bool isLimitReached =
              lectureLimit != null && accessedCount >= lectureLimit;

          items.add(_EnrolledItem(
            course: course,
            isPaid: isPaid,
            isFree: isFree,
            isExpired: isExpired,
            isLimitReached: isLimitReached,
            lectureLimit: lectureLimit,
            accessedCount: accessedCount,
            daysRemaining: daysRemaining,
            endDate: endDate,
          ));

          debugPrint(
              '✅ Added: ${course.title} | paid=$isPaid free=$isFree expired=$isExpired');
        } catch (e) {
          debugPrint('❌ Error parsing course: $e | map: $courseMap');
        }
      }

      if (!mounted) return;
      setState(() {
        _items = items;
        _filtered = items;
        _isLoading = false;
      });

      debugPrint('✅ Total courses loaded: ${items.length}');
    } catch (e) {
      debugPrint('❌ Error: $e');
      if (!mounted) return;
      setState(() {
        _error = 'Failed to load courses. Please try again.\n$e';
        _isLoading = false;
      });
    }
  }

  // ── Stats ──────────────────────────────────────────────────────────────────
  int get _totalCourses => _items.length;
  int get _completedCourses => 0;
  int get _unlockedCourses => _items.where((i) => i.hasAccess).length;
  int get _lockedCourses => _items.where((i) => !i.hasAccess).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F8),
      // ── FIX: SafeArea prevents content from going under the status bar ──
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _loadCourses,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Header ────────────────────────────────────────────────────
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
                              style:
                                  TextStyle(fontSize: 10, color: Colors.white),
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

                // ── Stats Row ─────────────────────────────────────────────────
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
                    _StatCard(
                      value: '$_lockedCourses',
                      label: 'LOCKED',
                      color: Colors.red.shade400,
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // ── Search Bar ────────────────────────────────────────────────
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search, color: Colors.grey.shade400, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          decoration: InputDecoration(
                            hintText: 'Search your courses...',
                            hintStyle: TextStyle(
                                color: Colors.grey.shade400, fontSize: 13),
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

                // ── Your Courses Label ────────────────────────────────────────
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
                      '$_totalCourses courses  •  $_unlockedCourses unlocked  •  $_lockedCourses locked',
                      style: const TextStyle(fontSize: 10, color: Colors.grey),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // ── Loading / Error / Cards ───────────────────────────────────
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
                                backgroundColor: const Color(0xFF3D1A6E)),
                            child: const Text('Retry',
                                style: TextStyle(color: Colors.white)),
                          ),
                        ],
                      ),
                    ),
                  )
                else if (_filtered.isEmpty)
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
                            style:
                                TextStyle(color: Colors.grey, fontSize: 16),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Ask your admin to enroll you in a course',
                            style:
                                TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  ..._filtered.map((item) => _CourseCard(item: item)),

                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// ENROLLED ITEM — wraps Course + access info
// ─────────────────────────────────────────────
class _EnrolledItem {
  final Course course;
  final bool isPaid;
  final bool isFree;
  final bool isExpired;
  final bool isLimitReached;
  final int? lectureLimit;
  final int accessedCount;
  final int? daysRemaining;
  final DateTime? endDate;

  const _EnrolledItem({
    required this.course,
    required this.isPaid,
    required this.isFree,
    required this.isExpired,
    required this.isLimitReached,
    this.lectureLimit,
    required this.accessedCount,
    this.daysRemaining,
    this.endDate,
  });

  bool get hasAccess {
    if (isFree) return true;
    if (!isPaid) return false;
    if (isExpired) return false;
    if (isLimitReached) return false;
    return true;
  }

  String get accessLabel {
    if (isFree) return 'Free';
    if (!isPaid) return 'Not Paid';
    if (isExpired) return 'Expired';
    if (isLimitReached) return 'Limit Reached';
    return 'Paid (Unlocked)';
  }

  Color get accessColor {
    if (isFree) return const Color(0xFF2E7D32);
    if (!isPaid) return Colors.red;
    if (isExpired) return Colors.orange;
    if (isLimitReached) return Colors.deepOrange;
    return const Color(0xFF1565C0);
  }

  IconData get accessIcon {
    if (hasAccess) return Icons.lock_open_rounded;
    return Icons.lock_rounded;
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
  final _EnrolledItem item;
  const _CourseCard({required this.item});

  void _continueLearning(BuildContext context) {
    if (item.course.id.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Course ID not found'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (!item.hasAccess) {
      String msg;
      if (item.isExpired) {
        msg = 'Your access has expired. Please contact admin to renew.';
      } else if (item.isLimitReached) {
        msg =
            'Lecture limit reached (${item.lectureLimit}). Contact admin to extend.';
      } else {
        msg = 'This course requires payment. Contact admin to unlock.';
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(msg),
          backgroundColor: Colors.orange.shade700,
          duration: const Duration(seconds: 4),
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      return;
    }

    debugPrint('📤 Navigating to CourseVideoScreen:');
    debugPrint('   courseId: ${item.course.id}');
    debugPrint('   courseTitle: ${item.course.title}');
    debugPrint('   thumbnailUrl: ${item.course.thumbnail}');

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CourseVideoScreen(
          courseId: item.course.id,
          courseTitle: item.course.title,
          thumbnailUrl: item.course.thumbnail,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final course = item.course;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
          // ── Thumbnail with lock overlay ──────────────────────────────────
          if (course.thumbnail.isNotEmpty)
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(14)),
              child: Stack(
                children: [
                  Image.network(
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
                  if (!item.hasAccess)
                    Container(
                      height: 140,
                      color: Colors.black.withOpacity(0.5),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.lock_rounded,
                                color: Colors.white, size: 32),
                            const SizedBox(height: 6),
                            Text(
                              item.accessLabel,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),

          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Badges ──────────────────────────────────────────────────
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
                        color: item.accessColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                            color: item.accessColor.withOpacity(0.4)),
                      ),
                      child: Row(
                        children: [
                          Icon(item.accessIcon,
                              size: 10, color: item.accessColor),
                          const SizedBox(width: 4),
                          Text(
                            item.accessLabel,
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                              color: item.accessColor,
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

                // ── Title ────────────────────────────────────────────────────
                Text(
                  course.title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A1035),
                  ),
                ),
                const SizedBox(height: 6),

                // ── Description ──────────────────────────────────────────────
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

                // ── Access info banner ───────────────────────────────────────
                _buildAccessBanner(),

                // ── Category ─────────────────────────────────────────────────
                if (course.category.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 4),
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
                ],
                const SizedBox(height: 12),

                // ── Button ────────────────────────────────────────────────────
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => _continueLearning(context),
                    icon: Icon(
                      item.hasAccess
                          ? Icons.play_arrow_rounded
                          : Icons.lock_rounded,
                      color: Colors.white,
                      size: 16,
                    ),
                    label: Text(
                      item.hasAccess
                          ? 'Continue Learning →'
                          : 'Access Restricted',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: item.hasAccess
                          ? const Color(0xFF3D1A6E)
                          : Colors.grey.shade500,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: item.hasAccess ? 2 : 0,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccessBanner() {
    if (item.isExpired) {
      return _banner(
        bg: Colors.orange.shade50,
        border: Colors.orange.shade200,
        icon: Icons.timer_off_outlined,
        color: Colors.orange.shade800,
        text: 'Access expired. Contact admin to renew.',
      );
    }

    if (item.isLimitReached) {
      return _banner(
        bg: Colors.red.shade50,
        border: Colors.red.shade200,
        icon: Icons.block_outlined,
        color: Colors.red.shade700,
        text:
            'Lecture limit reached (${item.lectureLimit}). Contact admin to extend.',
      );
    }

    if (item.daysRemaining != null &&
        item.daysRemaining! > 0 &&
        item.daysRemaining! <= 7) {
      return _banner(
        bg: Colors.amber.shade50,
        border: Colors.amber.shade300,
        icon: Icons.access_time_outlined,
        color: Colors.amber.shade800,
        text:
            '${item.daysRemaining} day${item.daysRemaining == 1 ? '' : 's'} of access remaining',
      );
    }

    if (item.lectureLimit != null && item.hasAccess) {
      final remaining = item.lectureLimit! - item.accessedCount;
      return _banner(
        bg: const Color(0xFFE8F5E9),
        border: const Color(0xFF81C784),
        icon: Icons.play_circle_outline,
        color: const Color(0xFF2E7D32),
        text:
            '${item.accessedCount}/${item.lectureLimit} lectures watched  •  $remaining remaining',
      );
    }

    return const SizedBox.shrink();
  }

  Widget _banner({
    required Color bg,
    required Color border,
    required IconData icon,
    required Color color,
    required String text,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: border),
      ),
      child: Row(
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 7),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 11,
                color: color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}