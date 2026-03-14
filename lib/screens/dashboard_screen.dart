import 'package:flutter/material.dart';
import 'package:itechskill_app/screens/courses_screen.dart';
import 'package:itechskill_app/screens/loginscreen.dart';
import 'package:itechskill_app/screens/messages_screen.dart';
import 'package:itechskill_app/screens/mockexam_screen.dart';
import '../services/api_service.dart';

class NavItem {
  final IconData icon;
  final String label;
  const NavItem(this.icon, this.label);
}

class DashboardScreen extends StatefulWidget {
  final String userEmail;
  final String userName;

  const DashboardScreen({
    super.key,
    required this.userEmail,
    required this.userName,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  // ✅ FIX: resolvedName loads from prefs if widget.userName is empty
  String _resolvedName = '';

  final List<NavItem> _navItems = const [
    NavItem(Icons.dashboard_rounded, 'Dashboard'),
    NavItem(Icons.menu_book_rounded, 'My Courses'),
    NavItem(Icons.assignment_rounded, 'Mock Exams'),
    NavItem(Icons.chat_bubble_rounded, 'Messages'),
  ];

  @override
  void initState() {
    super.initState();
    _loadUserName();
  }

  // ✅ FIX: Load name from widget first, fallback to saved prefs
  Future<void> _loadUserName() async {
    if (widget.userName.isNotEmpty) {
      setState(() => _resolvedName = widget.userName);
      return;
    }
    // Fallback: read from saved user data
    final userData = await ApiService.getUserData();
    if (userData != null && mounted) {
      final name = (userData['name'] ?? userData['fullName'] ?? '').toString();
      setState(() => _resolvedName = name);
    }
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            'Logout',
            style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1A1035)),
          ),
          content: const Text('Are you sure you want to logout?', style: TextStyle(fontSize: 14)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              style: TextButton.styleFrom(foregroundColor: Colors.grey.shade700),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.of(context).pop();
                await ApiService.clearUserData();
                if (!context.mounted) return;
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFB71C1C),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F8),
      drawer: _buildDrawer(context),
      appBar: _buildAppBar(context),
      body: _selectedIndex == 0
          ? _DashboardBody(
              userName: _resolvedName.isNotEmpty ? _resolvedName : widget.userName,
              userEmail: widget.userEmail,
            )
          : _selectedIndex == 1
              ? const MyCoursesScreen()
              : _selectedIndex == 2
                  ? const MockExamsScreen()
                  : _selectedIndex == 3
                      ? const MessagesScreen()
                      : _PlaceholderBody(label: _navItems[_selectedIndex].label),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF1A1035),
      foregroundColor: Colors.white,
      toolbarHeight: 52,
      title: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(6)),
            child: const Center(
              child: Text('ITS', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Color(0xFF3D1A6E))),
            ),
          ),
          const SizedBox(width: 8),
          const Text('ITechSkill LMS', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        ],
      ),
      actions: [
        Container(
          margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(color: const Color(0xFF3D1A6E), borderRadius: BorderRadius.circular(20)),
          child: Row(
            children: [
              Container(
                width: 6, height: 6,
                decoration: const BoxDecoration(color: Color(0xFF4CAF50), shape: BoxShape.circle),
              ),
              const SizedBox(width: 4),
              const Text('Live', style: TextStyle(fontSize: 10, color: Colors.white)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDrawer(BuildContext context) {
    // ✅ FIX: Use _resolvedName (loaded from prefs) instead of widget.userName
    final String displayName = _resolvedName.isNotEmpty ? _resolvedName : widget.userName;
    final String firstName = displayName.isNotEmpty ? displayName.split(' ').first : 'User';
    final String initial = firstName.isNotEmpty ? firstName[0].toUpperCase() : 'U';

    return Drawer(
      backgroundColor: const Color(0xFF1A1035),
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),

            // ✅ Avatar circle with correct user initial
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 10),
                ],
              ),
              child: Center(
                child: Text(
                  initial, // ✅ Shows 'H' for Hina, 'A' for Ali, etc.
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF3D1A6E),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),

            // ✅ Full name
            Text(
              displayName.isNotEmpty ? displayName : widget.userEmail,
              style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
            ),

            // ✅ Email
            Text(
              widget.userEmail,
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),

            const SizedBox(height: 24),

            // ✅ Nav items
            ..._navItems.asMap().entries.map((entry) {
              final i = entry.key;
              final item = entry.value;
              final selected = _selectedIndex == i;
              return GestureDetector(
                onTap: () {
                  setState(() => _selectedIndex = i);
                  Navigator.pop(context);
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: selected ? const Color(0xFF3D1A6E) : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Icon(item.icon, color: selected ? const Color(0xFFD4A017) : Colors.white70, size: 18),
                      const SizedBox(width: 12),
                      Text(
                        item.label,
                        style: TextStyle(
                          color: selected ? Colors.white : Colors.white70,
                          fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),

            const Spacer(),

            // ✅ Logout button
            GestureDetector(
              onTap: () => _showLogoutDialog(context),
              child: Container(
                margin: const EdgeInsets.all(12),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFB71C1C),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.logout_rounded, color: Colors.white, size: 16),
                    SizedBox(width: 8),
                    Text('Logout', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1A1035),
        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 6)],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: _navItems.asMap().entries.map((entry) {
              final i = entry.key;
              final item = entry.value;
              final selected = _selectedIndex == i;
              return GestureDetector(
                onTap: () => setState(() => _selectedIndex = i),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: selected ? const Color(0xFF3D1A6E) : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(item.icon, color: selected ? const Color(0xFFD4A017) : Colors.white54, size: 20),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.label,
                      style: TextStyle(
                        fontSize: 9,
                        color: selected ? const Color(0xFFD4A017) : Colors.white54,
                        fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// DASHBOARD BODY
// ─────────────────────────────────────────────
class _DashboardBody extends StatefulWidget {
  final String userName;
  final String userEmail;

  const _DashboardBody({required this.userName, required this.userEmail});

  @override
  State<_DashboardBody> createState() => _DashboardBodyState();
}

class _DashboardBodyState extends State<_DashboardBody> {
  int _totalCourses = 0;
  bool _isLoading = true;
  String _displayName = '';

  @override
  void initState() {
    super.initState();
    _loadDashboardData();
  }

  Future<void> _loadDashboardData() async {
    setState(() => _isLoading = true);

    try {
      final userData = await ApiService.getUserData();
      if (userData == null) return;

      // ✅ Load name from saved data too
      final savedName = (userData['name'] ?? userData['fullName'] ?? '').toString();
      final String studentId = (userData['id'] ?? userData['_id'] ?? '').toString();

      debugPrint('👤 Dashboard - Student ID: $studentId');
      debugPrint('👤 Dashboard - Name: $savedName');

      if (studentId.isEmpty) return;

      final dynamic response = await ApiService.get('enrollments/student/$studentId');

      List<dynamic> enrollmentList = [];
      if (response is List) {
        enrollmentList = response;
      } else if (response is Map) {
        enrollmentList = (response['data'] ?? response['enrollments'] ?? response['result'] ?? []) as List;
      }

      debugPrint('📦 Dashboard enrollments: ${enrollmentList.length}');

      if (!mounted) return;
      setState(() {
        _totalCourses = enrollmentList.length;
        _isLoading = false;
        // ✅ Use saved name if widget.userName is empty
        _displayName = widget.userName.isNotEmpty ? widget.userName : savedName;
      });
    } catch (e) {
      debugPrint('❌ Dashboard load error: $e');
      if (!mounted) return;
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    // ✅ FIX: Use _displayName (loaded from prefs) as fallback
    final String nameToShow = _displayName.isNotEmpty ? _displayName : widget.userName;
    final String firstName = nameToShow.isNotEmpty ? nameToShow.split(' ').first : '';

    return RefreshIndicator(
      onRefresh: _loadDashboardData,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Welcome ──
            Row(
              children: [
                Text(
                  firstName.isNotEmpty ? 'Welcome back, $firstName ' : 'Welcome back ',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1A1035)),
                ),
                const Text('👋', style: TextStyle(fontSize: 16)),
              ],
            ),
            const SizedBox(height: 2),
            const Text("Here's your learning overview and progress", style: TextStyle(fontSize: 11, color: Colors.grey)),
            const SizedBox(height: 14),

            const _SectionLabel(label: 'Overview'),
            const SizedBox(height: 8),

            _isLoading
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: CircularProgressIndicator(color: Color(0xFF3D1A6E)),
                    ),
                  )
                : Row(
                    children: [
                      Expanded(
                        child: _OverviewCard(
                          color: const Color(0xFF3D1A6E),
                          icon: Icons.menu_book_rounded,
                          label: 'MY COURSES',
                          value: '$_totalCourses',
                          subtitle: '$_totalCourses courses enrolled',
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: _OverviewCard(
                          color: Color(0xFFD4A017),
                          icon: Icons.access_time_rounded,
                          label: 'SUBSCRIPTION TIME',
                          value: 'N/A',
                          subtitle: 'Until your access expires',
                        ),
                      ),
                    ],
                  ),

            const SizedBox(height: 16),
            const _SectionLabel(label: 'Enroll in a New Course'),
            const SizedBox(height: 8),

            _EnrollmentForm(
              userName: nameToShow,
              userEmail: widget.userEmail,
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 3, height: 15,
          decoration: BoxDecoration(color: const Color(0xFF3D1A6E), borderRadius: BorderRadius.circular(2)),
        ),
        const SizedBox(width: 7),
        Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF1A1035))),
      ],
    );
  }
}

class _OverviewCard extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String label;
  final String value;
  final String subtitle;

  const _OverviewCard({
    required this.color,
    required this.icon,
    required this.label,
    required this.value,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(icon, color: Colors.white, size: 14),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 9, letterSpacing: 0.6, fontWeight: FontWeight.w600)),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 2),
          Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 10)),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// ENROLLMENT FORM
// ─────────────────────────────────────────────
class _EnrollmentForm extends StatefulWidget {
  final String userName;
  final String userEmail;

  const _EnrollmentForm({required this.userName, required this.userEmail});

  @override
  State<_EnrollmentForm> createState() => _EnrollmentFormState();
}

class _EnrollmentFormState extends State<_EnrollmentForm> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedGender;
  bool _agreedToTerms = false;
  final _dateController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 3))],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Course Enrollment', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF1A1035))),
            const SizedBox(height: 2),
            const Text('Fill out the form below to enroll in your desired course', style: TextStyle(fontSize: 11, color: Colors.grey)),
            const SizedBox(height: 14),

            _CompactField(label: 'Full Name', initialValue: widget.userName, required: true),
            const SizedBox(height: 10),
            _CompactField(label: 'Email Address', initialValue: widget.userEmail, required: true, keyboardType: TextInputType.emailAddress),
            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(child: _CompactField(label: 'Phone', required: true, keyboardType: TextInputType.phone)),
                const SizedBox(width: 8),
                Expanded(child: _CompactField(label: 'Country', required: true)),
              ],
            ),
            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _FieldLabel(label: 'Date of Birth', required: true),
                      const SizedBox(height: 4),
                      GestureDetector(
                        onTap: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: DateTime(2000),
                            firstDate: DateTime(1950),
                            lastDate: DateTime.now(),
                          );
                          if (picked != null) {
                            setState(() {
                              _dateController.text =
                                  '${picked.month.toString().padLeft(2, '0')}/${picked.day.toString().padLeft(2, '0')}/${picked.year}';
                            });
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF5F5F5),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  _dateController.text.isEmpty ? 'mm/dd/yyyy' : _dateController.text,
                                  style: TextStyle(color: _dateController.text.isEmpty ? Colors.grey : Colors.black87, fontSize: 12),
                                ),
                              ),
                              const Icon(Icons.calendar_today_rounded, size: 13, color: Colors.grey),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _FieldLabel(label: 'Gender', required: true),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF5F5F5),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _selectedGender,
                            hint: const Text('Select', style: TextStyle(fontSize: 12, color: Colors.grey)),
                            isExpanded: true,
                            isDense: true,
                            style: const TextStyle(fontSize: 12, color: Colors.black87),
                            items: ['Male', 'Female', 'Other']
                                .map((g) => DropdownMenuItem(value: g, child: Text(g, style: const TextStyle(fontSize: 12))))
                                .toList(),
                            onChanged: (val) => setState(() => _selectedGender = val),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            const Text('Message (Optional)', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF333333))),
            const SizedBox(height: 4),
            TextFormField(
              maxLines: 3,
              style: const TextStyle(fontSize: 12),
              decoration: InputDecoration(
                hintText: 'Add any additional information...',
                hintStyle: const TextStyle(color: Colors.grey, fontSize: 12),
                filled: true,
                fillColor: const Color(0xFFF5F5F5),
                isDense: true,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade300)),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade300)),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFF3D1A6E))),
                contentPadding: const EdgeInsets.all(10),
              ),
            ),
            const SizedBox(height: 10),

            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF8E1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFFFD54F)),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline_rounded, color: Color(0xFFF57F17), size: 14),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Lectures downloads, screenshots, recordings, and sharing are strictly prohibited.',
                      style: TextStyle(color: Color(0xFFF57F17), fontSize: 11, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            Row(
              children: [
                SizedBox(
                  width: 20, height: 20,
                  child: Checkbox(
                    value: _agreedToTerms,
                    activeColor: const Color(0xFF3D1A6E),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
                    onChanged: (val) => setState(() => _agreedToTerms = val ?? false),
                  ),
                ),
                const SizedBox(width: 8),
                const Expanded(child: Text('I agree to the terms and rules stated above', style: TextStyle(fontSize: 11, color: Color(0xFF333333)))),
              ],
            ),
            const SizedBox(height: 14),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  if (!_agreedToTerms) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please agree to the terms first.'), backgroundColor: Color(0xFF3D1A6E)),
                    );
                    return;
                  }
                },
                icon: const Icon(Icons.check_circle_outline_rounded, color: Colors.white, size: 16),
                label: const Text('Submit & Proceed to Payment', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3D1A6E),
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  elevation: 3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String label;
  final bool required;
  const _FieldLabel({required this.label, this.required = false});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: label,
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF333333)),
        children: required ? const [TextSpan(text: ' *', style: TextStyle(color: Colors.red))] : [],
      ),
    );
  }
}

class _CompactField extends StatelessWidget {
  final String label;
  final String? initialValue;
  final bool required;
  final TextInputType keyboardType;

  const _CompactField({
    required this.label,
    this.initialValue,
    this.required = false,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _FieldLabel(label: label, required: required),
        const SizedBox(height: 4),
        TextFormField(
          initialValue: initialValue,
          keyboardType: keyboardType,
          style: const TextStyle(fontSize: 12),
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xFFF5F5F5),
            isDense: true,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade300)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade300)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFF3D1A6E))),
            contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          ),
        ),
      ],
    );
  }
}

class _PlaceholderBody extends StatelessWidget {
  final String label;
  const _PlaceholderBody({required this.label});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.construction_rounded, size: 50, color: Color(0xFF3D1A6E)),
          const SizedBox(height: 12),
          Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1A1035))),
          const SizedBox(height: 6),
          const Text('Coming soon...', style: TextStyle(fontSize: 13, color: Colors.grey)),
        ],
      ),
    );
  }
}