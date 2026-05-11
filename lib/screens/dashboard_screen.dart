// import 'package:flutter/material.dart';
// import 'package:itechskill_app/screens/coursevideo_screen.dart';
// import 'package:itechskill_app/screens/mockexam_screen.dart';
// import 'package:itechskill_app/screens/student_courses_screen.dart';
// import 'package:itechskill_app/services/api_service.dart';

// import 'package:itechskill_app/screens/messages_screen.dart';

// class DashboardScreen extends StatefulWidget {
//   final String? userEmail;
//   final String? userName;

//   const DashboardScreen({Key? key, this.userEmail, this.userName}) : super(key: key);

//   @override
//   State<DashboardScreen> createState() => _DashboardScreenState();
// }

// class _DashboardScreenState extends State<DashboardScreen> {
//   int _selectedIndex = 0;
//   late Future<Map<String, dynamic>?> _userDataFuture;
//   late Future<List<dynamic>> _enrolledCoursesFuture;

//   @override
//   void initState() {
//     super.initState();
//     _userDataFuture = ApiService.getUserData();
//     _enrolledCoursesFuture = ApiService.getEnrolledCourses();
//   }

//   static const List<Widget> _pages = [
//     DashboardContent(),
//     MyCoursesScreen(),
//     MockExamsScreen(),
//     MessagesScreen(),
//   ];

//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _pages[_selectedIndex],
//       bottomNavigationBar: Container(
//         decoration: BoxDecoration(
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.1),
//               blurRadius: 10,
//               offset: const Offset(0, -5),
//             ),
//           ],
//         ),
//         child: BottomNavigationBar(
//           type: BottomNavigationBarType.fixed,
//           backgroundColor: Colors.white,
//           selectedItemColor: const Color(0xFF3D1A6E),
//           unselectedItemColor: Colors.grey,
//           selectedFontSize: 12,
//           unselectedFontSize: 12,
//           currentIndex: _selectedIndex,
//           onTap: _onItemTapped,
//           items: const [
//             BottomNavigationBarItem(
//               icon: Icon(Icons.dashboard),
//               label: 'Dashboard',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.book),
//               label: 'My Courses',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.quiz),
//               label: 'Mock Exam',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.message),
//               label: 'Messages',
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ============================================================
// // Dashboard Content Widget
// // ============================================================
// class DashboardContent extends StatefulWidget {
//   const DashboardContent({Key? key}) : super(key: key);

//   @override
//   State<DashboardContent> createState() => _DashboardContentState();
// }

// class _DashboardContentState extends State<DashboardContent> {
//   late Future<Map<String, dynamic>?> _userDataFuture;
//   late Future<List<dynamic>> _enrolledCoursesFuture;

//   @override
//   void initState() {
//     super.initState();
//     _userDataFuture = ApiService.getUserData();
//     _enrolledCoursesFuture = ApiService.getEnrolledCourses();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//           colors: [Color(0xFFF5F0FF), Color(0xFFE8E0F5)],
//         ),
//       ),
//       child: SafeArea(
//         child: CustomScrollView(
//           slivers: [
//             // Header with greeting
//             SliverToBoxAdapter(
//               child: FutureBuilder<Map<String, dynamic>?>(
//                 future: _userDataFuture,
//                 builder: (context, snapshot) {
//                   String name = "Student";
//                   if (snapshot.hasData && snapshot.data != null) {
//                     name = snapshot.data!['name']?.split(' ')[0] ?? "Student";
//                   }
//                   return Padding(
//                     padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           "Hello, $name 👋",
//                           style: const TextStyle(
//                             fontSize: 28,
//                             fontWeight: FontWeight.bold,
//                             color: Color(0xFF3D1A6E),
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           "Let's continue your learning journey",
//                           style: TextStyle(
//                             fontSize: 14,
//                             color: Colors.grey[700],
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//             ),

//             // Stats cards row
//             SliverToBoxAdapter(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//                 child: Row(
//                   children: [
//                     _buildStatCard(Icons.book, "Total Courses", "12", Colors.blue),
//                     const SizedBox(width: 16),
//                     _buildStatCard(Icons.check_circle, "Completed", "5", Colors.green),
//                     const SizedBox(width: 16),
//                     _buildStatCard(Icons.timer, "In Progress", "7", Colors.orange),
//                   ],
//                 ),
//               ),
//             ),

//             // Continue Learning Section
//             const SliverToBoxAdapter(
//               child: Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
//                 child: Text(
//                   "Continue Learning",
//                   style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xFF3D1A6E),
//                   ),
//                 ),
//               ),
//             ),

//             // Enrolled Courses List
//             FutureBuilder<List<dynamic>>(
//               future: _enrolledCoursesFuture,
//               builder: (context, snapshot) {
//                 if (snapshot.connectionState == ConnectionState.waiting) {
//                   return const SliverToBoxAdapter(
//                     child: Center(child: CircularProgressIndicator()),
//                   );
//                 }
//                 if (!snapshot.hasData || snapshot.data!.isEmpty) {
//                   return const SliverToBoxAdapter(
//                     child: Padding(
//                       padding: EdgeInsets.all(40),
//                       child: Center(
//                         child: Text(
//                           "No courses enrolled yet.\nBrowse courses to get started!",
//                           textAlign: TextAlign.center,
//                           style: TextStyle(color: Colors.grey),
//                         ),
//                       ),
//                     ),
//                   );
//                 }
//                 final courses = snapshot.data!;
//                 return SliverList(
//                   delegate: SliverChildBuilderDelegate(
//                     (context, index) {
//                       final course = courses[index];
//                       return _buildCourseCard(course);
//                     },
//                     childCount: courses.length,
//                   ),
//                 );
//               },
//             ),

//             const SliverToBoxAdapter(
//               child: SizedBox(height: 20),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildStatCard(IconData icon, String label, String value, Color color) {
//     return Expanded(
//       child: Container(
//         padding: const EdgeInsets.all(12),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.05),
//               blurRadius: 8,
//               offset: const Offset(0, 2),
//             ),
//           ],
//         ),
//         child: Column(
//           children: [
//             Icon(icon, color: color, size: 28),
//             const SizedBox(height: 6),
//             Text(
//               value,
//               style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//                 color: color,
//               ),
//             ),
//             Text(
//               label,
//               style: TextStyle(fontSize: 11, color: Colors.grey[600]),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildCourseCard(dynamic course) {
//     final title = course['title'] ?? 'Untitled Course';
//     final progress = (course['progress'] ?? 0).toDouble();
//     final thumbnail = course['thumbnail'] ?? '';
//     final courseId = course['_id'] ?? '';

//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => CourseVideoScreen(
//               courseId: courseId,
//               courseTitle: title,
//               thumbnailUrl: thumbnail,
//             ),
//           ),
//         );
//       },
//       child: Container(
//         margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.05),
//               blurRadius: 8,
//               offset: const Offset(0, 2),
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             ClipRRect(
//               borderRadius: const BorderRadius.only(
//                 topLeft: Radius.circular(16),
//                 bottomLeft: Radius.circular(16),
//               ),
//               child: thumbnail.isNotEmpty
//                   ? Image.network(
//                       thumbnail,
//                       width: 80,
//                       height: 80,
//                       fit: BoxFit.cover,
//                       errorBuilder: (_, __, ___) => Container(
//                         width: 80,
//                         height: 80,
//                         color: Colors.grey[300],
//                         child: const Icon(Icons.broken_image, color: Colors.grey),
//                       ),
//                     )
//                   : Container(
//                       width: 80,
//                       height: 80,
//                       color: const Color(0xFF3D1A6E).withOpacity(0.1),
//                       child: const Icon(Icons.book, color: Color(0xFF3D1A6E)),
//                     ),
//             ),
//             Expanded(
//               child: Padding(
//                 padding: const EdgeInsets.all(12),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title,
//                       style: const TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w600,
//                         color: Color(0xFF1A1A1A),
//                       ),
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     const SizedBox(height: 8),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(10),
//                             child: LinearProgressIndicator(
//                               value: progress / 100,
//                               backgroundColor: Colors.grey[200],
//                               color: const Color(0xFF3D1A6E),
//                               minHeight: 6,
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 8),
//                         Text(
//                           "${progress.toInt()}%",
//                           style: const TextStyle(
//                             fontSize: 12,
//                             fontWeight: FontWeight.w600,
//                             color: Color(0xFF3D1A6E),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:itechskill_app/screens/mockexam_screen.dart';
import 'package:itechskill_app/screens/student_courses_screen.dart';
import 'package:itechskill_app/services/api_service.dart';
import 'package:itechskill_app/screens/messages_screen.dart';

// ============================================================
// DashboardScreen — bottom nav shell
// ============================================================
class DashboardScreen extends StatefulWidget {
  final String? userEmail;
  final String? userName;

  const DashboardScreen({Key? key, this.userEmail, this.userName})
      : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = [
    DashboardContent(),
    MyCoursesScreen(),
    MockExamsScreen(),
    MessagesScreen(),
  ];

  void _onItemTapped(int index) => setState(() => _selectedIndex = index);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          // ── FIX 1: Purple shadow to match the nav bar color ──
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF3D1A6E).withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          // ── FIX 1: Background changed to deep purple ──
          backgroundColor: const Color(0xFF3D1A6E),
          // ── Selected icon/label: bright white ──
          selectedItemColor: Colors.white,
          // ── Unselected icon/label: soft white/lavender ──
          unselectedItemColor: Colors.white.withOpacity(0.5),
          selectedFontSize: 12,
          unselectedFontSize: 12,
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          items: const [
            BottomNavigationBarItem(
                icon: Icon(Icons.dashboard), label: 'Dashboard'),
            BottomNavigationBarItem(
                icon: Icon(Icons.book), label: 'My Courses'),
            BottomNavigationBarItem(
                icon: Icon(Icons.quiz), label: 'Mock Exam'),
            BottomNavigationBarItem(
                icon: Icon(Icons.message), label: 'Messages'),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// DashboardContent
// ============================================================
class DashboardContent extends StatefulWidget {
  const DashboardContent({Key? key}) : super(key: key);

  @override
  State<DashboardContent> createState() => _DashboardContentState();
}

class _DashboardContentState extends State<DashboardContent> {
  /* ── Colors ── */
  static const Color _primary = Color(0xFF3D1A5B);
  static const Color _primaryLight = Color(0xFF5E427B);
  static const Color _gold = Color(0xFFF1D572);
  static const Color _goldDark = Color(0xFFA68A46);

  /* ── Contact info ── */
  static const Map<String, String> _contact = {
    'whatsapp': '+923309998880',
    'email': 'itechskill@gmail.com',
    'phone': '+92 330 9998880',
    'website': 'https://itechskill.com',
    'address':
        'Office No. S-10, Malikabad Shopping Mall, Rahmanabad, Rawalpindi, Pakistan',
    'hours': 'Monday - Saturday, 10 AM - 7 PM PKT',
  };

  /* ── State ── */
  bool _loading = true;
  Map<String, dynamic>? _userData;
  List<Map<String, dynamic>> _enrollments = [];
  String? _expandedId;
  bool _showContact = false;

  // ── FIX 2: Drawer open state ──
  bool _drawerOpen = false;

  String get _name =>
      _userData?['fullName'] ?? _userData?['name'] ?? 'Student';
  String get _email => _userData?['email'] ?? '';
  String get _uid => _userData?['_id'] ?? _userData?['id'] ?? '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final userData = await ApiService.getUserData();
    if (mounted) setState(() => _userData = userData);

    final id = userData?['_id'] ?? userData?['id'] ?? '';
    if (id.isNotEmpty) {
      try {
        final res = await ApiService.get('enrollments/student/$id');
        final List<dynamic> raw = res is List
            ? res
            : (res['enrollments'] ?? res['data'] ?? []);

        final processed = raw
            .where((e) => e['course'] != null)
            .map((e) {
              final m = Map<String, dynamic>.from(e as Map);
              m['subInfo'] = _calcSub(m);
              return m;
            })
            .toList()
            .cast<Map<String, dynamic>>();

        if (mounted) setState(() => _enrollments = processed);
      } catch (e) {
        debugPrint('Enrollment fetch error: $e');
      }
    }
    if (mounted) setState(() => _loading = false);
  }

  /* ── Subscription logic ── */
  Map<String, dynamic> _calcSub(Map<String, dynamic> e) {
    final course = e['course'];
    if (course == null) {
      return {
        'timeRemaining': 'No Access',
        'status': 'no_access',
        'accessType': 'none',
        'isPaid': false,
        'expiryDate': null,
        'lectureLimit': null,
      };
    }

    DateTime? expiry;
    int? daysLeft;
    String accessType = 'none', status = 'no_access', time = 'No Access';

    if (course['price'] == 0) {
      accessType = 'free';
      status = 'free';
      time = 'Free Course';
    } else if (e['isPaid'] == true) {
      accessType = 'purchased';
      if (e['endDate'] != null) {
        expiry = DateTime.tryParse(e['endDate'].toString());
        if (expiry != null) {
          daysLeft = expiry.difference(DateTime.now()).inDays + 1;
          if (daysLeft > 7) {
            status = 'active';
            time = '$daysLeft Days Remaining';
          } else if (daysLeft > 0) {
            status = 'expiring_soon';
            time = '$daysLeft Day${daysLeft != 1 ? 's' : ''} Remaining ⚠️';
          } else if (daysLeft == 0) {
            status = 'expired';
            time = 'Expires Today';
          } else {
            status = 'expired';
            time = 'Expired';
          }
        }
      } else {
        status = 'lifetime';
        time = 'Lifetime Access';
      }
    }

    Map<String, dynamic>? ll;
    if (e['lectureLimit'] != null) {
      final limit = e['lectureLimit'] as int;
      final used = (e['accessedLectures'] as List? ?? []).length;
      final rem = limit - used;
      ll = {'limit': limit, 'used': used, 'remaining': rem};
      if (status == 'expired' && rem > 0) {
        time = '$rem Lectures Left';
        status = 'lecture_limit';
      }
    }

    return {
      'timeRemaining': time,
      'daysRemaining': daysLeft,
      'expiryDate': expiry,
      'status': status,
      'lectureLimit': ll,
      'accessType': accessType,
      'isPaid': e['isPaid'] ?? false,
    };
  }

  /* ── Status helpers ── */
  Color _statusColor(String s) {
    switch (s) {
      case 'active':         return const Color(0xFF10b981);
      case 'expiring_soon':  return const Color(0xFFf59e0b);
      case 'expired':        return const Color(0xFFef4444);
      case 'lifetime':       return const Color(0xFF8b5cf6);
      case 'lecture_limit':  return const Color(0xFF3b82f6);
      case 'free':           return const Color(0xFF06b6d4);
      default:               return const Color(0xFF6b7280);
    }
  }

  IconData _statusIcon(String s, String a) {
    if (a == 'free')          return Icons.lock_open;
    if (s == 'active')        return Icons.check_circle;
    if (s == 'expiring_soon') return Icons.hourglass_bottom;
    if (s == 'expired')       return Icons.error;
    if (s == 'lifetime')      return Icons.calendar_today;
    if (s == 'lecture_limit') return Icons.book;
    if (a == 'purchased')     return Icons.currency_rupee;
    return Icons.lock;
  }

  String _statusText(String s, String a, bool paid) {
    if (a == 'free')          return 'Free Course';
    if (paid)                 return 'Purchased';
    if (s == 'active')        return 'Active';
    if (s == 'expiring_soon') return 'Expiring Soon';
    if (s == 'expired')       return 'Expired';
    if (s == 'lifetime')      return 'Lifetime Access';
    if (s == 'lecture_limit') return 'Lecture Limit';
    return 'No Access';
  }

  String _fmtDate(DateTime? d) {
    if (d == null) return 'Never (Lifetime)';
    const months = [
      'January','February','March','April','May','June',
      'July','August','September','October','November','December'
    ];
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }

  void _whatsapp([String? courseName]) {
    final msg = courseName != null
        ? 'Hello Admin,%0A%0AI am facing an issue with: *$courseName*.%0A%0AName: $_name%0AEmail: $_email%0AID: $_uid%0A%0AThank you!'
        : 'Hello Admin,%0A%0AI need help.%0A%0AName: $_name%0AEmail: $_email%0AID: $_uid%0A%0AThank you!';
    final n = _contact['whatsapp']!.replaceAll('+', '').replaceAll(' ', '');
    launchUrl(Uri.parse('https://wa.me/$n?text=$msg'),
        mode: LaunchMode.externalApplication);
  }

  /* ══════════════════════════════════════════════════════════
     BUILD
  ══════════════════════════════════════════════════════════ */
  @override
  Widget build(BuildContext context) {
    final time = TimeOfDay.now().format(context);

    return Scaffold(
      backgroundColor: const Color(0xFFf9fafb),
      // ── FIX 2: Side drawer with 3-line menu items ──
      drawer: _buildDrawer(),
      body: Stack(
        children: [
          SafeArea(
            child: _loading
                ? const Center(
                    child: CircularProgressIndicator(color: _primary))
                : SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 20, 16, 100),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ── Header with hamburger icon ──────────────────────────────
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // ── FIX 2: Hamburger (3-line) button on the LEFT ──
                            Builder(
                              builder: (ctx) => GestureDetector(
                                onTap: () => Scaffold.of(ctx).openDrawer(),
                                child: Container(
                                  margin: const EdgeInsets.only(right: 10, top: 2),
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: _primary.withOpacity(0.07),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                        color: _primary.withOpacity(0.2)),
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      _menuLine(),
                                      const SizedBox(height: 4),
                                      _menuLine(width: 14),
                                      const SizedBox(height: 4),
                                      _menuLine(),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Welcome back, $_name',
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700,
                                      color: _primary,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    "Here's your learning overview",
                                    style: TextStyle(
                                        fontSize: 13,
                                        color: Color(0xFF6b7280)),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 7),
                              decoration: BoxDecoration(
                                color: _primary.withOpacity(0.07),
                                border: Border.all(
                                    color: _primary.withOpacity(0.2)),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                'Live Data • $time',
                                style: const TextStyle(
                                    color: _primary,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 22),

                        // ── Overview ─────────────────────────────
                        _sectionLabel('Overview'),
                        const SizedBox(height: 14),

                        // ── Stat cards ───────────────────────────
                        IntrinsicHeight(
  child: Row(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Expanded(
        child: _StatCard(
          icon: Icons.book,
          title: 'MY COURSES',
          value: '${_enrollments.length}',
          subtitle: _enrollments.length == 1
              ? 'course enrolled'
              : 'courses enrolled',
          gradient: const LinearGradient(
              colors: [_primary, _primaryLight]),
        ),
      ),
      const SizedBox(width: 14),
      Expanded(
        child: _StatCard(
          icon: Icons.show_chart,
          title: 'TOTAL ENROLLED',
          value: '${_enrollments.length}',
          subtitle: 'Active subscriptions',
          gradient: const LinearGradient(
              colors: [_gold, _goldDark]),
        ),
      ),
    ],
  ),
),Row(
                          children: [
                            Expanded(
                              child: _StatCard(
                                icon: Icons.book,
                                title: 'MY COURSES',
                                value: '${_enrollments.length}',
                                subtitle: _enrollments.length == 1
                                    ? 'course enrolled'
                                    : 'courses enrolled',
                                gradient: const LinearGradient(
                                    colors: [_primary, _primaryLight]),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: _StatCard(
                                icon: Icons.show_chart,
                                title: 'TOTAL ENROLLED',
                                value: '${_enrollments.length}',
                                subtitle: 'Active subscriptions',
                                gradient: const LinearGradient(
                                    colors: [_gold, _goldDark]),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 22),

                        // ── Support banner ───────────────────────
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: _primary.withOpacity(0.05),
                            border: Border.all(
                                color: _primary.withOpacity(0.15)),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.headset_mic,
                                  color: _primary, size: 26),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: const [
                                    Text(
                                      'Need Help Accessing Lectures?',
                                      style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF1f2937)),
                                    ),
                                    SizedBox(height: 2),
                                    Text(
                                      "If you're having trouble viewing lectures or need assistance, contact our support team instantly.",
                                      style: TextStyle(
                                          fontSize: 11,
                                          color: Color(0xFF6b7280)),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _primary,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 9),
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(8)),
                                ),
                                onPressed: () =>
                                    setState(() => _showContact = true),
                                icon: const Icon(Icons.headset_mic,
                                    size: 15),
                                label: const Text('Contact Support',
                                    style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600)),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 22),

                        // ── Your Courses ─────────────────────────
                        if (_enrollments.isNotEmpty) ...[
                          _sectionLabel('Your Courses'),
                          const SizedBox(height: 14),
                          LayoutBuilder(builder: (ctx, constraints) {
                            final twoCol = constraints.maxWidth > 580;
                            if (twoCol) {
                              final rows =
                                  (_enrollments.length / 2).ceil();
                              return Column(
                                children: List.generate(rows, (r) {
                                  final a = r * 2;
                                  final b = a + 1;
                                  return Padding(
                                    padding: const EdgeInsets.only(
                                        bottom: 16),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                            child: _courseCard(
                                                _enrollments[a])),
                                        const SizedBox(width: 16),
                                        if (b < _enrollments.length)
                                          Expanded(
                                              child: _courseCard(
                                                  _enrollments[b]))
                                        else
                                          const Expanded(
                                              child: SizedBox()),
                                      ],
                                    ),
                                  );
                                }),
                              );
                            }
                            return Column(
                              children: _enrollments
                                  .map((e) => Padding(
                                        padding: const EdgeInsets.only(
                                            bottom: 16),
                                        child: _courseCard(e),
                                      ))
                                  .toList(),
                            );
                          }),
                        ] else
                          _emptyState(),
                      ],
                    ),
                  ),
          ),

          // ── Floating button ──────────────────────────────
          Positioned(
            bottom: 24,
            right: 24,
            child: FloatingActionButton(
              backgroundColor: _primary,
              onPressed: () => setState(() => _showContact = true),
              child: const Icon(Icons.headset_mic, color: Colors.white),
            ),
          ),

          // ── Contact modal ────────────────────────────────
          if (_showContact) _contactModal(),
        ],
      ),
    );
  }

  // ── FIX 2: Single hamburger line helper ──
  Widget _menuLine({double width = 18}) {
    return Container(
      width: width,
      height: 2,
      decoration: BoxDecoration(
        color: _primary,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }

  // ── FIX 2: Side Drawer with 3 nav lines ──
  Widget _buildDrawer() {
    return Drawer(
      child: Container(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Drawer header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 56, 20, 24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [_primary, _primaryLight],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.person,
                        color: Colors.white, size: 30),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _name,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _email,
                    style: TextStyle(
                        color: Colors.white.withOpacity(0.75),
                        fontSize: 12),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // ── The three navigation lines ──
            _drawerItem(
              icon: Icons.dashboard_rounded,
              label: 'Dashboard',
              onTap: () => Navigator.pop(context),
            ),
            _drawerItem(
              icon: Icons.book_rounded,
              label: 'My Courses',
              onTap: () => Navigator.pop(context),
            ),
            _drawerItem(
              icon: Icons.headset_mic_rounded,
              label: 'Contact Support',
              onTap: () {
                Navigator.pop(context);
                setState(() => _showContact = true);
              },
            ),

            const Spacer(),

            // Drawer footer
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Text(
                'iTech Skill © ${DateTime.now().year}',
                style: const TextStyle(
                    fontSize: 11, color: Color(0xFF9ca3af)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Single drawer item row ──
  Widget _drawerItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: _primary, size: 20),
            const SizedBox(width: 14),
            Text(
              label,
              style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF1f2937),
                  fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }

  /* ── Section label ── */
  Widget _sectionLabel(String title) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 20,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
                colors: [_primary, _gold],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Text(title,
            style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: Color(0xFF374151))),
      ],
    );
  }

  /* ── Course card ── */
  Widget _courseCard(Map<String, dynamic> enrollment) {
    final course = enrollment['course'] as Map<String, dynamic>;
    final sub = enrollment['subInfo'] as Map<String, dynamic>;
    final id = course['_id']?.toString() ?? '';
    final isExpanded = _expandedId == id;
    final status = sub['status'] as String;
    final accessType = sub['accessType'] as String;
    final isPaid = sub['isPaid'] as bool;
    final sc = _statusColor(status);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 2))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // title + status badge
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  course['title'] ?? 'Untitled Course',
                  style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1f2937)),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                    color: sc, borderRadius: BorderRadius.circular(20)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(_statusIcon(status, accessType),
                        size: 11, color: Colors.white),
                    const SizedBox(width: 4),
                    Text(
                      _statusText(status, accessType, isPaid),
                      style: const TextStyle(
                          fontSize: 11,
                          color: Colors.white,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Info box
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: const Color(0xFFf9fafb),
                borderRadius: BorderRadius.circular(8)),
            child: Column(
              children: [
                _infoRow(
                  Icon(_statusIcon(status, accessType),
                      size: 12, color: const Color(0xFF6b7280)),
                  sub['timeRemaining'] as String,
                ),
                if (sub['expiryDate'] != null && status != 'lifetime')
                  _infoRow(
                    const Icon(Icons.calendar_today,
                        size: 12, color: Color(0xFF6b7280)),
                    'Expires: ${_fmtDate(sub['expiryDate'] as DateTime?)}',
                  ),
                if (sub['lectureLimit'] != null)
                  Builder(builder: (_) {
                    final ll =
                        sub['lectureLimit'] as Map<String, dynamic>;
                    return _infoRow(
                      const Icon(Icons.book,
                          size: 12, color: Color(0xFF6b7280)),
                      'Lectures: ${ll['used']} / ${ll['limit']}'
                      '${ll['remaining'] > 0 ? ' (${ll['remaining']} left)' : ''}',
                    );
                  }),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // WhatsApp help button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                backgroundColor: const Color(0xFFf0fdf4),
                foregroundColor: const Color(0xFF166534),
                side: const BorderSide(color: Color(0xFFbbf7d0)),
                padding: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () => _whatsapp(course['title']?.toString()),
              icon: const Icon(Icons.chat_rounded, size: 16),
              label: const Text(
                'Having Issues? Get Help on WhatsApp',
                style:
                    TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
              ),
            ),
          ),

          // Expanded details
          if (isExpanded) ...[
            const SizedBox(height: 10),
            const Divider(height: 1),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Course Price:',
                    style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 12,
                        color: Color(0xFF374151))),
                Text(
                  course['price'] == 0
                      ? 'Free'
                      : 'Rs${course['price'] ?? 0}',
                  style: const TextStyle(
                      fontSize: 12, color: Color(0xFF6b7280)),
                ),
              ],
            ),
            if (isPaid) ...[
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('Access Type:',
                      style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                          color: Color(0xFF374151))),
                  Text('Purchased',
                      style: TextStyle(
                          fontSize: 12, color: Color(0xFF10b981))),
                ],
              ),
            ],
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: const Color(0xFFfef3c7),
                  borderRadius: BorderRadius.circular(6)),
              child: const Text(
                "⚠️ Can't access lectures? Click the WhatsApp button above to contact support instantly.",
                style:
                    TextStyle(fontSize: 11, color: Color(0xFF92400e)),
                textAlign: TextAlign.center,
              ),
            ),
          ],

          // Expand toggle
          GestureDetector(
            onTap: () =>
                setState(() => _expandedId = isExpanded ? null : id),
            child: Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Center(
                child: Text(
                  isExpanded ? '▲ Show Less' : '▼ Show Details',
                  style: const TextStyle(
                      fontSize: 11, color: Color(0xFF9ca3af)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(Widget icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(children: [
        icon,
        const SizedBox(width: 8),
        Expanded(
            child: Text(text,
                style: const TextStyle(
                    fontSize: 12, color: Color(0xFF374151)))),
      ]),
    );
  }

  Widget _emptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 20),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          const Icon(Icons.book, size: 48, color: Color(0xFFd1d5db)),
          const SizedBox(height: 16),
          const Text('No Courses Enrolled Yet',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF374151))),
          const SizedBox(height: 8),
          const Text(
              'Browse our courses and start your learning journey today!',
              style:
                  TextStyle(fontSize: 14, color: Color(0xFF9ca3af)),
              textAlign: TextAlign.center),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: _primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                  horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () => setState(() => _showContact = true),
            icon: const Icon(Icons.headset_mic, size: 18),
            label: const Text('Contact Support for Assistance',
                style: TextStyle(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  /* ── Contact modal ── */
  Widget _contactModal() {
    return GestureDetector(
      onTap: () => setState(() => _showContact = false),
      child: Container(
        color: Colors.black.withOpacity(0.7),
        child: Center(
          child: GestureDetector(
            onTap: () {},
            child: Container(
              margin: const EdgeInsets.all(20),
              constraints: const BoxConstraints(maxWidth: 860),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16)),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 18),
                    decoration: const BoxDecoration(
                        border: Border(
                            bottom: BorderSide(
                                color: Color(0xFFe5e7eb)))),
                    child: Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Get in Touch With Us',
                            style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: _primary)),
                        GestureDetector(
                          onTap: () =>
                              setState(() => _showContact = false),
                          child: const Icon(Icons.close,
                              color: Color(0xFF6b7280), size: 26),
                        ),
                      ],
                    ),
                  ),
                  Flexible(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: Wrap(
                        spacing: 14,
                        runSpacing: 14,
                        children: [
                          _cCard(
                            icon: Icons.email,
                            title: 'Email Us',
                            detail: _contact['email']!,
                            desc: 'General inquiries and course information',
                            btnLabel: 'Send Email',
                            btnColor: _primary,
                            onTap: () {
                              const subject =
                                  'Help Needed with Course Lectures';
                              final body =
                                  'Hello Admin,\n\nStudent: $_name\nEmail: $_email\nID: $_uid\n\nThank you!';
                              launchUrl(Uri.parse(
                                  'mailto:${_contact['email']}?subject=${Uri.encodeComponent(subject)}&body=${Uri.encodeComponent(body)}'));
                            },
                          ),
                          _cCard(
                            icon: Icons.phone,
                            title: 'Call Us',
                            detail: _contact['phone']!,
                            desc: 'Quick queries and instant support',
                            extra: _contact['hours'],
                            btnLabel: 'Call Now',
                            btnColor: _primary,
                            onTap: () => launchUrl(
                                Uri.parse('tel:${_contact['phone']}')),
                          ),
                          _cCard(
                            icon: Icons.chat_rounded,
                            title: 'WhatsApp',
                            detail: _contact['phone']!,
                            desc: 'Start Chat on WhatsApp',
                            btnLabel: 'Chat on WhatsApp',
                            btnColor: const Color(0xFF25D366),
                            iconColor: const Color(0xFF25D366),
                            onTap: () => _whatsapp(),
                          ),
                          _cCard(
                            icon: Icons.language,
                            title: 'Visit Website',
                            detail: _contact['website']!,
                            desc: 'Explore courses and resources',
                            btnLabel: 'Visit Website',
                            btnColor: _primary,
                            onTap: () => launchUrl(
                                Uri.parse(_contact['website']!),
                                mode: LaunchMode.externalApplication),
                          ),
                          _cCard(
                            icon: Icons.location_on,
                            title: 'Visit Us',
                            detail: _contact['address']!,
                            desc: 'Come visit us in person',
                            extra: _contact['hours'],
                            btnLabel: 'Get Directions',
                            btnColor: _primary,
                            onTap: () => launchUrl(
                                Uri.parse(
                                    'https://maps.google.com/?q=${Uri.encodeComponent(_contact['address']!)}'),
                                mode: LaunchMode.externalApplication),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _cCard({
    required IconData icon,
    required String title,
    required String detail,
    required String desc,
    String? extra,
    required String btnLabel,
    required Color btnColor,
    Color? iconColor,
    required VoidCallback onTap,
  }) {
    return Container(
      width: 240,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
          color: const Color(0xFFf9fafb),
          borderRadius: BorderRadius.circular(12)),
      child: Column(children: [
        Icon(icon, size: 32, color: iconColor ?? _primary),
        const SizedBox(height: 8),
        Text(title,
            style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1f2937))),
        const SizedBox(height: 6),
        Text(detail,
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0xFF374151)),
            textAlign: TextAlign.center),
        const SizedBox(height: 4),
        Text(desc,
            style: const TextStyle(
                fontSize: 11, color: Color(0xFF6b7280)),
            textAlign: TextAlign.center),
        if (extra != null) ...[
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.access_time,
                  size: 11, color: Color(0xFF9ca3af)),
              const SizedBox(width: 4),
              Flexible(
                child: Text(extra,
                    style: const TextStyle(
                        fontSize: 10, color: Color(0xFF9ca3af)),
                    textAlign: TextAlign.center),
              ),
            ],
          ),
        ],
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: btnColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: onTap,
            child: Text(btnLabel,
                style: const TextStyle(
                    fontSize: 12, fontWeight: FontWeight.w600)),
          ),
        ),
      ]),
    );
  }
}

/* ══════════════════════════════════════════════════════════
   _StatCard
══════════════════════════════════════════════════════════ */
class _StatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String subtitle;
  final LinearGradient gradient;

  const _StatCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 16,
              offset: const Offset(0, 6))
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 30),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 10,
                        color: Colors.white70,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.5)),
                const SizedBox(height: 4),
                Text(value,
                    style: const TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.w700)),
                Text(subtitle,
                    style: const TextStyle(
                        fontSize: 10, color: Colors.white70)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}