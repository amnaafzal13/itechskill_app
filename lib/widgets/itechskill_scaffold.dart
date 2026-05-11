import 'dart:async';
import 'package:flutter/material.dart';

// ─── CART MODEL (equivalent to CartContext) ───────────────────────────────────

class CartItem {
  final String id;
  final String title;
  final String instructor;
  final String price;
  final String? originalPrice;
  final String? thumbnail;
  final String? emoji;

  const CartItem({
    required this.id,
    required this.title,
    required this.instructor,
    required this.price,
    this.originalPrice,
    this.thumbnail,
    this.emoji,
  });
}

class CartNotifier extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);
  int get count => _items.length;

  double get total => _items.fold(0, (sum, item) {
        final p = double.tryParse(
                item.price.replaceAll('\$', '').trim()) ??
            0;
        return sum + p;
      });

  double get originalTotal => _items.fold(0, (sum, item) {
        final p = double.tryParse(
                (item.originalPrice ?? item.price)
                    .replaceAll('\$', '')
                    .trim()) ??
            0;
        return sum + p;
      });

  bool contains(String id) => _items.any((c) => c.id == id);

  void add(CartItem item) {
    if (!contains(item.id)) {
      _items.add(item);
      notifyListeners();
    }
  }

  void remove(String id) {
    _items.removeWhere((c) => c.id == id);
    notifyListeners();
  }
}

// Global instance — replace with Provider/Riverpod if you prefer
final CartNotifier globalCart = CartNotifier();

// ─── USER MODEL ───────────────────────────────────────────────────────────────

class AppUser {
  final String fullName;
  final String email;
  final bool isAdmin;

  const AppUser({
    required this.fullName,
    required this.email,
    this.isAdmin = false,
  });
}

// ─── iTechSkill SCAFFOLD (wraps every screen) ─────────────────────────────────
// Usage:
//   ITechSkillScaffold(
//     cart: globalCart,
//     user: currentUser,         // null = not logged in
//     onLogin: () => ...,
//     onSignup: () => ...,
//     onLogout: () => ...,
//     onSearch: (q) => ...,
//     body: HomeScreen(),
//   )

class ITechSkillScaffold extends StatefulWidget {
  final Widget body;
  final CartNotifier cart;
  final AppUser? user;
  final VoidCallback? onLogin;
  final VoidCallback? onSignup;
  final VoidCallback? onLogout;
  final ValueChanged<String>? onSearch;
  final int bottomNavIndex;
  final ValueChanged<int>? onBottomNavTap;

  const ITechSkillScaffold({
    super.key,
    required this.body,
    required this.cart,
    this.user,
    this.onLogin,
    this.onSignup,
    this.onLogout,
    this.onSearch,
    this.bottomNavIndex = 0,
    this.onBottomNavTap,
  });

  @override
  State<ITechSkillScaffold> createState() => _ITechSkillScaffoldState();
}

class _ITechSkillScaffoldState extends State<ITechSkillScaffold> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xFFF5F5F5),

      // ── Top bar ────────────────────────────────────────────────────────────
      appBar: _ITechAppBar(
        cart: widget.cart,
        user: widget.user,
        onLogin: widget.onLogin,
        onSignup: widget.onSignup,
        onLogout: widget.onLogout,
        onSearch: widget.onSearch,
        onMenuTap: () => _scaffoldKey.currentState?.openDrawer(),
      ),

      // ── Side drawer (mobile menu) ──────────────────────────────────────────
      drawer: _ITechDrawer(
        cart: widget.cart,
        user: widget.user,
        onLogin: widget.onLogin,
        onSignup: widget.onSignup,
        onLogout: widget.onLogout,
      ),

      // ── Body ──────────────────────────────────────────────────────────────
      body: widget.body,

      // ── Bottom navigation (replaces web nav links) ─────────────────────────
      bottomNavigationBar: _ITechBottomNav(
        currentIndex: widget.bottomNavIndex,
        cart: widget.cart,
        onTap: widget.onBottomNavTap ?? (_) {},
      ),
    );
  }
}

// ─── APP BAR ─────────────────────────────────────────────────────────────────

class _ITechAppBar extends StatefulWidget implements PreferredSizeWidget {
  final CartNotifier cart;
  final AppUser? user;
  final VoidCallback? onLogin;
  final VoidCallback? onSignup;
  final VoidCallback? onLogout;
  final ValueChanged<String>? onSearch;
  final VoidCallback? onMenuTap;

  const _ITechAppBar({
    required this.cart,
    required this.onMenuTap,
    this.user,
    this.onLogin,
    this.onSignup,
    this.onLogout,
    this.onSearch,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 52); // topbar + navbar

  @override
  State<_ITechAppBar> createState() => _ITechAppBarState();
}

class _ITechAppBarState extends State<_ITechAppBar> {
  bool _showCart = false;
  final _searchCtrl = TextEditingController();
  final _searchFocus = FocusNode();
  bool _searchActive = false;

  @override
  void dispose() {
    _searchCtrl.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: widget.preferredSize,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ── Top info bar (purple strip) ──────────────────────────────────
          _TopInfoBar(),

          // ── Main navbar ─────────────────────────────────────────────────
          Container(
            height: kToolbarHeight,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  // Logo
                  _Logo(),
                  const SizedBox(width: 12),

                  // Search bar — expands to fill space
                  Expanded(
                    child: _SearchBar(
                      controller: _searchCtrl,
                      focusNode: _searchFocus,
                      onSearch: (q) => widget.onSearch?.call(q),
                    ),
                  ),
                  const SizedBox(width: 8),

                  // Cart icon with badge
                  ListenableBuilder(
                    listenable: widget.cart,
                    builder: (_, __) => _CartIconButton(
                      count: widget.cart.count,
                      onTap: () => setState(() => _showCart = !_showCart),
                    ),
                  ),
                  const SizedBox(width: 4),

                  // Hamburger menu
                  IconButton(
                    icon: const Icon(Icons.menu, color: Color(0xFF13032E)),
                    onPressed: widget.onMenuTap,
                    tooltip: "Menu",
                  ),
                ],
              ),
            ),
          ),

          // Cart dropdown overlay (shown below appbar)
          if (_showCart)
            ListenableBuilder(
              listenable: widget.cart,
              builder: (_, __) => _CartDropdown(
                cart: widget.cart,
                onClose: () => setState(() => _showCart = false),
              ),
            ),
        ],
      ),
    );
  }
}

// ─── TOP INFO BAR ─────────────────────────────────────────────────────────────

class _TopInfoBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF22013A),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _topInfoItem(Icons.phone, "+92 3309998880"),
            const SizedBox(width: 20),
            _topInfoItem(Icons.email_outlined, "itechskill6@gmail.com"),
            const SizedBox(width: 20),
            // Promo pill
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFFFBBF24).withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                    color: const Color(0xFFFBBF24).withOpacity(0.4)),
              ),
              child: const Text(
                "🔥 Enroll Now",
                style: TextStyle(
                  color: Color(0xFFFBBF24),
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _topInfoItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFFC4B5D8), size: 12),
        const SizedBox(width: 5),
        Text(
          text,
          style: const TextStyle(
            color: Color(0xFFC4B5D8),
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}

// ─── LOGO ────────────────────────────────────────────────────────────────────

class _Logo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Logo circle
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            border: Border.all(color: const Color(0xFFF0F0F0), width: 2),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF13032E).withOpacity(0.15),
                blurRadius: 12,
              )
            ],
          ),
          child: ClipOval(
            child: Image.asset(
              'assets/images/logo.jpeg',
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => Container(
                color: const Color(0xFF22013A),
                child: const Center(
                  child: Text(
                    "IT",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        // Brand name with gradient
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Color(0xFF22013A), Color(0xFF8E5203)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ).createShader(bounds),
          child: const Text(
            "iTechSkill",
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              fontStyle: FontStyle.italic,
              letterSpacing: -0.5,
            ),
          ),
        ),
      ],
    );
  }
}

// ─── SEARCH BAR ──────────────────────────────────────────────────────────────

class _SearchBar extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onSearch;

  const _SearchBar({
    required this.controller,
    required this.focusNode,
    required this.onSearch,
  });

  @override
  State<_SearchBar> createState() => _SearchBarState();
}

class _SearchBarState extends State<_SearchBar> {
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    widget.focusNode.addListener(() {
      setState(() => _focused = widget.focusNode.hasFocus);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      height: 40,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: _focused
              ? const Color(0xFF22013A)
              : const Color(0xFFD1D5DB),
          width: 1.5,
        ),
        boxShadow: _focused
            ? [
                BoxShadow(
                  color: const Color(0xFF22013A).withOpacity(0.08),
                  blurRadius: 0,
                  spreadRadius: 3,
                )
              ]
            : [],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: widget.controller,
              focusNode: widget.focusNode,
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF1F2937),
              ),
              decoration: const InputDecoration(
                hintText: "Search anything...",
                hintStyle: TextStyle(
                  color: Color(0xFF9CA3AF),
                  fontSize: 13,
                ),
                border: InputBorder.none,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 14, vertical: 0),
                isDense: true,
              ),
              textInputAction: TextInputAction.search,
              onSubmitted: widget.onSearch,
            ),
          ),
          // Clear button
          if (widget.controller.text.isNotEmpty)
            GestureDetector(
              onTap: () {
                widget.controller.clear();
                setState(() {});
              },
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Icon(Icons.close,
                    size: 16, color: Color(0xFF9CA3AF)),
              ),
            ),
          // Search submit button
          GestureDetector(
            onTap: () => widget.onSearch(widget.controller.text),
            child: Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF13032E), Color(0xFF1A0440)],
                ),
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(8),
                  bottomRight: Radius.circular(8),
                ),
              ),
              child: const Icon(Icons.search, color: Colors.white, size: 18),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── CART ICON BUTTON ────────────────────────────────────────────────────────

class _CartIconButton extends StatelessWidget {
  final int count;
  final VoidCallback onTap;

  const _CartIconButton({required this.count, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFE5E7EB), width: 1.5),
        ),
        child: Stack(
          children: [
            const Center(
              child: Icon(Icons.shopping_cart_outlined,
                  size: 18, color: Color(0xFF13032E)),
            ),
            if (count > 0)
              Positioned(
                top: 4,
                right: 4,
                child: Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE11D48),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFE11D48).withOpacity(0.45),
                        blurRadius: 4,
                      )
                    ],
                  ),
                  child: Center(
                    child: Text(
                      count > 99 ? "99+" : count.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ─── CART DROPDOWN ───────────────────────────────────────────────────────────

class _CartDropdown extends StatelessWidget {
  final CartNotifier cart;
  final VoidCallback onClose;

  const _CartDropdown({required this.cart, required this.onClose});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxHeight: 420),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEDE9F8), width: 1.5),
        boxShadow: const [
          BoxShadow(
            color: Color(0x2E1A1228),
            blurRadius: 48,
            offset: Offset(0, 12),
          )
        ],
      ),
      child: cart.count == 0
          ? _emptyCart()
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Items list
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: cart.items.length,
                    itemBuilder: (_, i) =>
                        _CartDropdownItem(item: cart.items[i], cart: cart),
                  ),
                ),
                // Footer
                _CartDropdownFooter(cart: cart, onClose: onClose),
              ],
            ),
    );
  }

  Widget _emptyCart() {
    return const Padding(
      padding: EdgeInsets.all(32),
      child: Column(
        children: [
          Text("🛒", style: TextStyle(fontSize: 40)),
          SizedBox(height: 8),
          Text(
            "Your cart is empty",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1228),
            ),
          ),
          SizedBox(height: 4),
          Text(
            "Add courses to get started!",
            style: TextStyle(fontSize: 12, color: Color(0xFF9B8DB0)),
          ),
        ],
      ),
    );
  }
}

class _CartDropdownItem extends StatelessWidget {
  final CartItem item;
  final CartNotifier cart;

  const _CartDropdownItem({required this.item, required this.cart});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Thumbnail
          Container(
            width: 56,
            height: 42,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              gradient: const LinearGradient(
                colors: [Color(0xFF22013A), Color(0xFF5C3600)],
              ),
            ),
            child: item.thumbnail != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.network(item.thumbnail!, fit: BoxFit.cover),
                  )
                : Center(
                    child: Text(
                      item.emoji ?? "📚",
                      style: const TextStyle(fontSize: 20),
                    ),
                  ),
          ),
          const SizedBox(width: 10),

          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1A1228),
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.instructor,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: 10, color: Color(0xFF9B8DB0)),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      item.price,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1A1228),
                      ),
                    ),
                    if (item.originalPrice != null) ...[
                      const SizedBox(width: 6),
                      Text(
                        item.originalPrice!,
                        style: const TextStyle(
                          fontSize: 10,
                          color: Color(0xFFB0A0C8),
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),

          // Remove button
          GestureDetector(
            onTap: () => cart.remove(item.id),
            child: const Padding(
              padding: EdgeInsets.all(4),
              child: Icon(Icons.delete_outline,
                  size: 16, color: Color(0xFFC4B5D8)),
            ),
          ),
        ],
      ),
    );
  }
}

class _CartDropdownFooter extends StatelessWidget {
  final CartNotifier cart;
  final VoidCallback onClose;

  const _CartDropdownFooter({required this.cart, required this.onClose});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: const BoxDecoration(
        color: Color(0xFFFAF8FF),
        border: Border(
            top: BorderSide(color: Color(0xFFF0EBF9), width: 1.5)),
        borderRadius:
            BorderRadius.vertical(bottom: Radius.circular(14)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Total:",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF4B3F6B),
                ),
              ),
              Row(
                children: [
                  Text(
                    "\$${cart.total.toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF1A1228),
                    ),
                  ),
                  if (cart.originalTotal != cart.total) ...[
                    const SizedBox(width: 8),
                    Text(
                      "\$${cart.originalTotal.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFFB0A0C8),
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          // Go to cart button
          GestureDetector(
            onTap: () {
              onClose();
              // Navigate to cart screen
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 13),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF22013A),
                    Color(0xFF7C1ABD),
                    Color(0xFF8E5203),
                  ],
                ),
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF7C1ABD).withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 3),
                  )
                ],
              ),
              child: const Center(
                child: Text(
                  "Go to cart",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── SIDE DRAWER (mobile menu equivalent) ────────────────────────────────────

class _ITechDrawer extends StatelessWidget {
  final CartNotifier cart;
  final AppUser? user;
  final VoidCallback? onLogin;
  final VoidCallback? onSignup;
  final VoidCallback? onLogout;

  const _ITechDrawer({
    required this.cart,
    this.user,
    this.onLogin,
    this.onSignup,
    this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 300,
      child: Container(
        color: Colors.white,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Close + logo row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _Logo(),
                    IconButton(
                      icon: const Icon(Icons.close, color: Color(0xFF13032E)),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // User info (if logged in)
                if (user != null) ...[
                  _UserInfoTile(user: user!),
                  const SizedBox(height: 12),
                ],

                const Divider(color: Color(0xFFE5E7EB)),
                const SizedBox(height: 8),

                // Nav items
                _DrawerItem(
                  icon: Icons.home_outlined,
                  label: "Home",
                  onTap: () => Navigator.pop(context),
                ),
                _DrawerItem(
                  icon: Icons.menu_book_outlined,
                  label: "Courses",
                  color: const Color(0xFF13032E),
                  onTap: () => Navigator.pop(context),
                ),
                _DrawerItem(
                  icon: Icons.workspace_premium_outlined,
                  label: "Diplomas",
                  color: const Color(0xFF7C2D12),
                  iconColor: const Color(0xFFD97706),
                  bgColor: const Color(0xFFFFF7ED),
                  borderColor: const Color(0xFF7C2D12).withOpacity(0.15),
                  onTap: () => Navigator.pop(context),
                ),

                // Cart with badge
                ListenableBuilder(
                  listenable: cart,
                  builder: (_, __) => _DrawerItem(
                    icon: Icons.shopping_cart_outlined,
                    label: cart.count > 0
                        ? "Cart (${cart.count})"
                        : "Cart",
                    color: const Color(0xFF166534),
                    iconColor: const Color(0xFF16A34A),
                    bgColor: const Color(0xFFF0FDF4),
                    borderColor: const Color(0xFF166534).withOpacity(0.15),
                    onTap: () => Navigator.pop(context),
                  ),
                ),

                _DrawerItem(
                  icon: Icons.attach_money,
                  label: "Pricing",
                  onTap: () => Navigator.pop(context),
                ),
                _DrawerItem(
                  icon: Icons.work_outline,
                  label: "Careers",
                  onTap: () => Navigator.pop(context),
                ),

                const Divider(color: Color(0xFFE5E7EB)),
                const SizedBox(height: 8),

                // Auth buttons
                if (user != null)
                  _AuthButton(
                    label: "Logout",
                    icon: Icons.logout,
                    type: _AuthType.logout,
                    onTap: () {
                      Navigator.pop(context);
                      onLogout?.call();
                    },
                  )
                else ...[
                  _AuthButton(
                    label: "Login",
                    icon: Icons.login,
                    type: _AuthType.login,
                    onTap: () {
                      Navigator.pop(context);
                      onLogin?.call();
                    },
                  ),
                  const SizedBox(height: 8),
                  _AuthButton(
                    label: "Sign Up",
                    icon: Icons.person_add_alt_1,
                    type: _AuthType.signup,
                    onTap: () {
                      Navigator.pop(context);
                      onSignup?.call();
                    },
                  ),
                ],

                const SizedBox(height: 16),

                // Contact info
                _DrawerContactInfo(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── DRAWER HELPERS ───────────────────────────────────────────────────────────

class _UserInfoTile extends StatelessWidget {
  final AppUser user;
  const _UserInfoTile({required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFF3F4F6), Color(0xFFE5E7EB)],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 2),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Icon(Icons.person, color: Color(0xFF13032E), size: 24),
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Welcome back!",
                style: TextStyle(fontSize: 11, color: Color(0xFF6B7280)),
              ),
              Text(
                user.fullName,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF13032E),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DrawerItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;
  final Color? iconColor;
  final Color? bgColor;
  final Color? borderColor;

  const _DrawerItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color = const Color(0xFF4B5563),
    this.iconColor,
    this.bgColor,
    this.borderColor,
  });

  @override
  State<_DrawerItem> createState() => _DrawerItemState();
}

class _DrawerItemState extends State<_DrawerItem> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final bg = widget.bgColor ?? const Color(0xFFF9FAFB);
    final ic = widget.iconColor ?? widget.color;

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: _pressed
              ? const Color(0xFF13032E)
              : bg,
          borderRadius: BorderRadius.circular(12),
          border: widget.borderColor != null
              ? Border.all(color: widget.borderColor!, width: 1)
              : null,
        ),
        child: Row(
          children: [
            Icon(widget.icon,
                size: 20,
                color: _pressed ? Colors.white : ic),
            const SizedBox(width: 12),
            Text(
              widget.label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: _pressed ? Colors.white : widget.color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum _AuthType { login, signup, logout }

class _AuthButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final _AuthType type;
  final VoidCallback onTap;

  const _AuthButton({
    required this.label,
    required this.icon,
    required this.type,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final gradient = switch (type) {
      _AuthType.login => null,
      _AuthType.signup => const LinearGradient(
          colors: [Color(0xFF13032E), Color(0xFF1A0440)]),
      _AuthType.logout => const LinearGradient(
          colors: [Color(0xFFEF4444), Color(0xFFDC2626)]),
    };

    final bgColor =
        type == _AuthType.login ? Colors.transparent : null;
    final textColor =
        type == _AuthType.login ? const Color(0xFF4B5563) : Colors.white;
    final border = type == _AuthType.login
        ? Border.all(color: const Color(0xFFE5E7EB), width: 2)
        : null;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: bgColor,
          gradient: gradient,
          borderRadius: BorderRadius.circular(12),
          border: border,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 18, color: textColor),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerContactInfo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF22013A).withOpacity(0.05),
        borderRadius: BorderRadius.circular(10),
        border:
            Border.all(color: const Color(0xFF22013A).withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Contact Us",
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: Color(0xFF22013A),
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 8),
          _contactRow(Icons.phone, "+92 3309998880"),
          const SizedBox(height: 4),
          _contactRow(Icons.email_outlined, "itechskill6@gmail.com"),
        ],
      ),
    );
  }

  Widget _contactRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 12, color: const Color(0xFF6B7280)),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(
            fontSize: 11,
            color: Color(0xFF6B7280),
          ),
        ),
      ],
    );
  }
}

// ─── BOTTOM NAVIGATION BAR ───────────────────────────────────────────────────

class _ITechBottomNav extends StatelessWidget {
  final int currentIndex;
  final CartNotifier cart;
  final ValueChanged<int> onTap;

  const _ITechBottomNav({
    required this.currentIndex,
    required this.cart,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: cart,
      builder: (_, __) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 12,
              offset: Offset(0, -2),
            )
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: onTap,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFF22013A),
          unselectedItemColor: const Color(0xFF9CA3AF),
          selectedFontSize: 11,
          unselectedFontSize: 11,
          elevation: 0,
          items: [
            const BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: "Home",
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.menu_book_outlined),
              activeIcon: Icon(Icons.menu_book),
              label: "Courses",
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.workspace_premium_outlined),
              activeIcon: Icon(Icons.workspace_premium),
              label: "Diplomas",
            ),
            BottomNavigationBarItem(
              icon: Badge(
                isLabelVisible: cart.count > 0,
                label: Text(cart.count.toString()),
                child: const Icon(Icons.shopping_cart_outlined),
              ),
              activeIcon: Badge(
                isLabelVisible: cart.count > 0,
                label: Text(cart.count.toString()),
                child: const Icon(Icons.shopping_cart),
              ),
              label: "Cart",
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}

// ─── HOW TO USE ───────────────────────────────────────────────────────────────
//
// 1. Place at:  lib/widgets/itechskill_scaffold.dart
//
// 2. Wrap every screen with ITechSkillScaffold:
//
//   ITechSkillScaffold(
//     cart: globalCart,
//     user: currentUser,          // AppUser? — null if not logged in
//     onLogin:  () => Navigator.pushNamed(context, '/login'),
//     onSignup: () => Navigator.pushNamed(context, '/register'),
//     onLogout: () { /* clear auth */ },
//     onSearch: (q) => Navigator.pushNamed(context, '/search?q=$q'),
//     bottomNavIndex: 0,
//     onBottomNavTap: (i) { /* switch screens */ },
//     body: const HomeScreen(),
//   )
//
// 3. Add your logo asset:  assets/images/logo.jpeg