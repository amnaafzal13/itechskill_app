import 'package:flutter/material.dart';
import 'package:itechskill_app/services/api_service.dart';

class StudentSidebar extends StatefulWidget {
  final bool isMobile;
  final bool isOpen;
  final VoidCallback onClose;

  const StudentSidebar({
    Key? key,
    required this.isMobile,
    required this.isOpen,
    required this.onClose,
  }) : super(key: key);

  @override
  State<StudentSidebar> createState() => _StudentSidebarState();
}

class _StudentSidebarState extends State<StudentSidebar> {
  static const Color _primary = Color(0xFF3D1A5B);
  static const Color _primaryLight = Color(0xFF5E427B);
  static const Color _gold = Color(0xFFF1D572);

  Map<String, dynamic>? _userData;
  int _selectedIndex = 0;

  final List<_SidebarItem> _items = [
    _SidebarItem(icon: Icons.dashboard_rounded, label: 'Dashboard', route: '/dashboard'),
    _SidebarItem(icon: Icons.book_rounded, label: 'My Courses', route: '/my-courses'),
    _SidebarItem(icon: Icons.play_circle_rounded, label: 'Continue Learning', route: '/learning'),
    _SidebarItem(icon: Icons.receipt_long_rounded, label: 'My Orders', route: '/orders'),
    _SidebarItem(icon: Icons.person_rounded, label: 'Profile', route: '/profile'),
    _SidebarItem(icon: Icons.settings_rounded, label: 'Settings', route: '/settings'),
  ];

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final data = await ApiService.getUserData();
    if (mounted) setState(() => _userData = data);
  }

  Future<void> _handleLogout() async {
    await ApiService.clearUserData();
    if (mounted) {
      Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
    }
  }

  String get _userName =>
      _userData?['fullName'] ?? _userData?['name'] ?? 'Student';
  String get _userEmail => _userData?['email'] ?? '';
  String get _avatarLetter =>
      _userName.isNotEmpty ? _userName[0].toUpperCase() : 'S';

  Widget _buildSidebarContent() {
    return Container(
      width: 260,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [_primary, Color(0xFF2A0F42)],
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // ── Logo / Brand ──
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Colors.white.withOpacity(0.1)),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        'assets/images/itechlogo.png',
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => const Center(
                          child: Text('iTS',
                              style: TextStyle(
                                  color: _primary,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13)),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'iTech Skill',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                  if (widget.isMobile) ...[
                    const Spacer(),
                    GestureDetector(
                      onTap: widget.onClose,
                      child: Icon(Icons.close,
                          color: Colors.white.withOpacity(0.7), size: 22),
                    ),
                  ],
                ],
              ),
            ),

            // ── User Info ──
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white.withOpacity(0.1)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                          colors: [_gold, Color(0xFFA68A46)]),
                      borderRadius: BorderRadius.circular(21),
                    ),
                    child: Center(
                      child: Text(
                        _avatarLetter,
                        style: const TextStyle(
                            color: _primary,
                            fontWeight: FontWeight.w800,
                            fontSize: 18),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _userName,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 14),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _userEmail,
                          style: TextStyle(
                              color: Colors.white.withOpacity(0.6),
                              fontSize: 11),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ── Nav Items ──
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                itemCount: _items.length,
                itemBuilder: (context, index) {
                  final item = _items[index];
                  final isSelected = _selectedIndex == index;
                  return GestureDetector(
                    onTap: () {
                      setState(() => _selectedIndex = index);
                      if (widget.isMobile) widget.onClose();
                      Navigator.of(context).pushNamed(item.route);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(bottom: 4),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 12),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.white.withOpacity(0.15)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                        border: isSelected
                            ? Border.all(color: Colors.white.withOpacity(0.2))
                            : null,
                      ),
                      child: Row(
                        children: [
                          Icon(item.icon,
                              color: isSelected
                                  ? _gold
                                  : Colors.white.withOpacity(0.6),
                              size: 20),
                          const SizedBox(width: 12),
                          Text(
                            item.label,
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : Colors.white.withOpacity(0.7),
                              fontSize: 14,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                            ),
                          ),
                          if (isSelected) ...[
                            const Spacer(),
                            Container(
                              width: 6,
                              height: 6,
                              decoration: const BoxDecoration(
                                color: _gold,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // ── Logout ──
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: Colors.white.withOpacity(0.1)),
                ),
              ),
              child: GestureDetector(
                onTap: _handleLogout,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                    border:
                        Border.all(color: Colors.red.withOpacity(0.2)),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.logout_rounded,
                          color: Colors.red.shade300, size: 20),
                      const SizedBox(width: 12),
                      Text(
                        'Logout',
                        style: TextStyle(
                            color: Colors.red.shade300,
                            fontSize: 14,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // On desktop — render inline as a fixed left column
    if (!widget.isMobile) {
      return _buildSidebarContent();
    }

    // On mobile — render as a full-screen overlay drawer
    if (!widget.isOpen) return const SizedBox.shrink();

    return Positioned(
      top: 0,
      left: 0,
      bottom: 0,
      child: GestureDetector(
        onTap: widget.onClose,
        child: Container(
          width: MediaQuery.of(context).size.width,
          color: Colors.black.withOpacity(0.5),
          child: GestureDetector(
            onTap: () {}, // prevent close when tapping sidebar itself
            child: _buildSidebarContent(),
          ),
        ),
      ),
    );
  }
}

class _SidebarItem {
  final IconData icon;
  final String label;
  final String route;
  const _SidebarItem(
      {required this.icon, required this.label, required this.route});
}