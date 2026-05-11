import 'package:flutter/material.dart';
import 'dart:async';
import 'package:itechskill_app/screens/checkout_screen.dart';

// ==================== DATA MODEL ====================
class Course {
  final String id;
  final String courseRef;
  final String title;
  final String description;
  final String thumbnail;
  final String instructor;
  final double rating;
  final int ratingCount;
  final String price;
  final String? originalPrice;
  final String hours;
  final String level;
  final List<String> points;
  final String emoji;

  Course({
    required this.id,
    required this.courseRef,
    required this.title,
    required this.description,
    required this.thumbnail,
    required this.instructor,
    required this.rating,
    required this.ratingCount,
    required this.price,
    this.originalPrice,
    required this.hours,
    required this.level,
    required this.points,
    this.emoji = '📚',
  });

  double get parsedPrice =>
      double.tryParse(price.replaceAll(RegExp(r'[^\d.]'), '')) ?? 0.0;

  double get parsedOriginalPrice {
    if (originalPrice == null) return parsedPrice;
    return double.tryParse(
            originalPrice!.replaceAll(RegExp(r'[^\d.]'), '')) ??
        parsedPrice;
  }

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['_id'] ?? json['id'].toString(),
      courseRef: json['courseRef'] ?? '',
      title: json['title'],
      description: json['description'],
      thumbnail: json['thumbnail'],
      instructor: json['instructor'],
      rating: (json['rating'] as num).toDouble(),
      ratingCount: json['ratingCount'],
      price: json['price'],
      originalPrice: json['originalPrice'],
      hours: json['hours'],
      level: json['level'],
      points: List<String>.from(json['points']),
      emoji: json['emoji'] ?? '📚',
    );
  }
}

// ==================== TRENDING COURSES DATA ====================
final List<Course> trendingCoursesData = [
  Course(
    id: 's1',
    courseRef: '69abc2818583f8f6ac056c09',
    title: 'AI Artificial Intelligence',
    description:
        'Get the fundamentals of AI and how this field is being transformed',
    thumbnail: 'https://i.ytimg.com/vi/oTnR5x2KME0/hqdefault.jpg',
    instructor: 'Various Instructors',
    rating: 4.7,
    ratingCount: 21000,
    price: '\$270',
    originalPrice: '\$288',
    hours: '18',
    level: 'All Levels',
    points: [
      'Understand core AI concepts and terminology',
      'Explore machine learning and neural networks',
      'See how AI is transforming industries today',
      'Hands-on demos and real-world examples',
    ],
  ),
  Course(
    id: 's2',
    courseRef: '69abc1638583f8f6ac056bfe',
    title: 'Data Science and Engineering',
    description:
        "Start out on a data scientist's journey with this full introductory course.",
    thumbnail: 'https://i.ytimg.com/vi/e3LZNYqsJ_Q/hqdefault.jpg',
    instructor: 'Various Instructors',
    rating: 4.6,
    ratingCount: 18500,
    price: '\$270',
    originalPrice: '\$288',
    hours: '22',
    level: 'Beginner',
    points: [
      'Learn Python for data analysis and visualization',
      'Master pandas, NumPy and Matplotlib',
      'Build end-to-end data pipelines',
      'Work with real datasets and case studies',
    ],
  ),
  Course(
    id: 's3',
    courseRef: '69abd7318583f8f6ac056c77',
    title: 'Web Development',
    description:
        'Build responsive web sites from scratch using modern technology',
    thumbnail: 'https://i.ytimg.com/vi/nSRCJGvRJ-o/hqdefault.jpg',
    instructor: 'Various Instructors',
    rating: 4.8,
    ratingCount: 34200,
    price: '\$87',
    originalPrice: '\$100',
    hours: '30',
    level: 'All Levels',
    points: [
      'Build websites with HTML, CSS and JavaScript',
      'Learn responsive design and Flexbox/Grid',
      'Intro to React and modern frontend tooling',
      'Deploy your site to the web',
    ],
  ),
  Course(
    id: 's4',
    courseRef: '69abda968583f8f6ac056c8a',
    title: 'Graphic Designing',
    description:
        'The principles of graphic design and tools to make exquisite creations.',
    thumbnail: 'https://i.ytimg.com/vi/h7CTU2NxJ6A/hqdefault.jpg',
    instructor: 'Various Instructors',
    rating: 4.5,
    ratingCount: 12800,
    price: '\$162',
    originalPrice: '\$180',
    hours: '16',
    level: 'Beginner',
    points: [
      'Master design principles: color, typography, layout',
      'Work with Adobe Photoshop and Illustrator',
      'Create logos, posters and social media graphics',
      'Build a professional design portfolio',
    ],
  ),
  Course(
    id: 's5',
    courseRef: '69abd7ba8583f8f6ac056c7a',
    title: 'Digital Marketing',
    description:
        "Learn online marketing strategies that you don't want to miss out on.",
    thumbnail: 'https://i.ytimg.com/vi/QGdYlqEc0s8/hqdefault.jpg',
    instructor: 'Various Instructors',
    rating: 4.6,
    ratingCount: 15300,
    price: '\$87',
    originalPrice: '\$100',
    hours: '20',
    level: 'All Levels',
    points: [
      'Run effective social media marketing campaigns',
      'Master Google Ads and Facebook Ads',
      'Learn email marketing and sales funnels',
      'Measure and optimize your marketing ROI',
    ],
  ),
  Course(
    id: 's6',
    courseRef: '69abd9258583f8f6ac056c84',
    title: 'Search Engine Optimization',
    description:
        "Use SEO techniques to raise your website's search engine rankings.",
    thumbnail: 'https://i.ytimg.com/vi/vTJXbtQ9odY/hqdefault.jpg',
    instructor: 'Various Instructors',
    rating: 4.5,
    ratingCount: 9700,
    price: '\$100',
    originalPrice: '\$117',
    hours: '14',
    level: 'Beginner',
    points: [
      'Understand how search engines rank content',
      'Do keyword research and on-page optimization',
      'Build backlinks and domain authority',
      'Track rankings with Google Search Console',
    ],
  ),
];

// ==================== CART NOTIFIER ====================
class CartNotifier extends ChangeNotifier {
  final List<Course> _items = [];

  List<Course> get items => List.unmodifiable(_items);
  int get count => _items.length;

  double get total =>
      _items.fold(0.0, (sum, item) => sum + item.parsedPrice);
  double get originalTotal =>
      _items.fold(0.0, (sum, item) => sum + item.parsedOriginalPrice);

  bool contains(String id) => _items.any((c) => c.id == id);

  void add(Course course) {
    if (!contains(course.id)) {
      _items.add(course);
      notifyListeners();
    }
  }

  void remove(String id) {
    _items.removeWhere((c) => c.id == id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

// ✅ Single global cart instance — shared across the whole app
final CartNotifier globalCart = CartNotifier();

// ==================== HELPER: Convert Course → CourseItem ====================
// checkout_screen.dart uses CourseItem, cart stores Course — this bridges them
List<CourseItem> cartToCourseItems(List<Course> courses) {
  return courses
      .map((c) => CourseItem(
            id: c.id,
            title: c.title,
            price: c.parsedPrice.toStringAsFixed(2),
            thumbnail: c.thumbnail.isNotEmpty ? c.thumbnail : null,
            instructor: c.instructor,
          ))
      .toList();
}

// ==================== STAR RATING WIDGET ====================
class Stars extends StatelessWidget {
  final double rating;
  final double size;

  const Stars({super.key, required this.rating, this.size = 11});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        final filled = i + 1 <= rating.floor();
        final half = !filled && (i + 1 - rating) < 1;
        return Text(
          filled ? '★' : (half ? '⯨' : '☆'),
          style: TextStyle(
              fontSize: size, color: const Color(0xFFF59E0B), height: 1),
        );
      }),
    );
  }
}

// ==================== CART SCREEN ====================
class CartScreen extends StatelessWidget {
  final CartNotifier cart;

  const CartScreen({super.key, required this.cart});

  // ✅ KEY FIX: Navigates to REAL CheckoutPage from checkout_screen.dart
  // and converts Course objects → CourseItem objects correctly
  void _proceedToCheckout(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CheckoutPage(
          cartItems: cartToCourseItems(cart.items),
          cartTotal: cart.total,
          cartOriginalTotal: cart.originalTotal,
          clearCart: cart.clear,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
        backgroundColor: const Color(0xFF2D1B4E),
        foregroundColor: Colors.white,
        actions: [
          if (cart.items.isNotEmpty)
            TextButton(
              onPressed: () {
                cart.clear();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Cart cleared')),
                );
              },
              child: const Text('Clear All',
                  style: TextStyle(color: Colors.white70)),
            ),
        ],
      ),
      body: ListenableBuilder(
        listenable: cart,
        builder: (context, _) {
          return cart.items.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.shopping_cart_outlined,
                          size: 64, color: Colors.grey),
                      SizedBox(height: 16),
                      Text('Your cart is empty',
                          style: TextStyle(
                              fontSize: 16, color: Colors.grey)),
                      SizedBox(height: 8),
                      Text('Add courses to get started',
                          style: TextStyle(
                              fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                )
              : Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.all(12),
                        itemCount: cart.items.length,
                        itemBuilder: (context, index) {
                          final course = cart.items[index];
                          return Card(
                            margin: const EdgeInsets.only(bottom: 12),
                            shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(12)),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Row(
                                children: [
                                  ClipRRect(
                                    borderRadius:
                                        BorderRadius.circular(8),
                                    child: Container(
                                      width: 80,
                                      height: 60,
                                      color: const Color(0xFF22013A),
                                      child: course.thumbnail
                                              .isNotEmpty
                                          ? Image.network(
                                              course.thumbnail,
                                              fit: BoxFit.cover,
                                              errorBuilder: (_, __,
                                                      ___) =>
                                                  Center(
                                                    child: Text(
                                                        course.emoji,
                                                        style: const TextStyle(
                                                            fontSize:
                                                                24)),
                                                  ),
                                            )
                                          : Center(
                                              child: Text(
                                                  course.emoji,
                                                  style: const TextStyle(
                                                      fontSize: 24)),
                                            ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          course.title,
                                          maxLines: 2,
                                          overflow:
                                              TextOverflow.ellipsis,
                                          style: const TextStyle(
                                              fontWeight:
                                                  FontWeight.w600,
                                              fontSize: 13),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          course.instructor,
                                          style: const TextStyle(
                                              fontSize: 11,
                                              color: Colors.grey),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          course.price,
                                          style: const TextStyle(
                                              fontWeight:
                                                  FontWeight.bold,
                                              fontSize: 14,
                                              color:
                                                  Color(0xFF22013A)),
                                        ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () =>
                                        cart.remove(course.id),
                                    icon: const Icon(
                                        Icons.delete_outline,
                                        color: Colors.red,
                                        size: 20),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    // Bottom bar — total + Proceed to Checkout
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 8,
                              offset: const Offset(0, -2)),
                        ],
                      ),
                      child: SafeArea(
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Total:',
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600)),
                                Text(
                                  '\$${cart.total.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF22013A)),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () =>
                                    _proceedToCheckout(context),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      const Color(0xFFF59E0B),
                                  foregroundColor:
                                      const Color(0xFF1A1228),
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 14),
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(8)),
                                  elevation: 3,
                                ),
                                child: const Text(
                                  'Proceed to Checkout →',
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
        },
      ),
    );
  }
}

// ==================== COURSE POPUP (Overlay-based) ====================
class _CoursePopupOverlay {
  OverlayEntry? _entry;

  void show({
    required BuildContext context,
    required Course course,
    required Offset cardPosition,
    required Size cardSize,
    required VoidCallback onAddToCart,
    required bool alreadyInCart,
    required bool isWishlisted,
    required Function(bool) onWishlistChanged,
    required VoidCallback onEnter,
    required VoidCallback onLeave,
  }) {
    remove();

    final screenSize = MediaQuery.of(context).size;
    const popupWidth = 280.0;
    const margin = 10.0;
    const popupMaxHeight = 460.0;

    double left;

    if (cardPosition.dx + cardSize.width + margin + popupWidth <
        screenSize.width) {
      left = cardPosition.dx + cardSize.width + margin;
    } else if (cardPosition.dx - popupWidth - margin >= 0) {
      left = cardPosition.dx - popupWidth - margin;
    } else {
      left = (screenSize.width - popupWidth) / 2;
    }

    left = left.clamp(8.0, screenSize.width - popupWidth - 8);
    double top = cardPosition.dy;
    top = top.clamp(8.0, screenSize.height - popupMaxHeight - 8);

    _entry = OverlayEntry(
      builder: (_) => Positioned(
        left: left,
        top: top,
        child: MouseRegion(
          onEnter: (_) => onEnter(),
          onExit: (_) => onLeave(),
          child: Material(
            elevation: 10,
            borderRadius: BorderRadius.circular(14),
            child: Container(
              width: popupWidth,
              constraints:
                  const BoxConstraints(maxHeight: popupMaxHeight),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                    color: const Color(0xFFEDE9F8), width: 1.5),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF3C7),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text('Bestseller',
                          style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF92400E))),
                    ),
                    const SizedBox(height: 7),
                    Text(course.title,
                        style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1A1228))),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(Icons.access_time,
                            size: 11, color: Color(0xFF9B8DB0)),
                        const SizedBox(width: 2),
                        Flexible(
                          child: Text(
                              '${course.hours}h · ${course.level}',
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontSize: 10,
                                  color: Color(0xFF9B8DB0))),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Divider(color: Color(0xFFF0EBF9), height: 1),
                    const SizedBox(height: 10),
                    const Text("WHAT YOU'LL LEARN",
                        style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.8,
                            color: Color(0xFF1A1228))),
                    const SizedBox(height: 8),
                    ...course.points.map((point) => Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 14,
                                height: 14,
                                margin:
                                    const EdgeInsets.only(top: 1),
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(colors: [
                                    Color(0xFF22013A),
                                    Color(0xFF8E5203)
                                  ]),
                                ),
                                child: const Center(
                                  child: Text('✓',
                                      style: TextStyle(
                                          fontSize: 7,
                                          color: Color(0xFFFCD34D),
                                          fontWeight:
                                              FontWeight.w900)),
                                ),
                              ),
                              const SizedBox(width: 7),
                              Expanded(
                                child: Text(point,
                                    style: const TextStyle(
                                        fontSize: 11,
                                        color: Color(0xFF4B3F6B))),
                              ),
                            ],
                          ),
                        )),
                    const SizedBox(height: 10),
                    const Divider(color: Color(0xFFF0EBF9), height: 1),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(course.price,
                                style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF1A1228))),
                            if (course.originalPrice != null)
                              Text(course.originalPrice!,
                                  style: const TextStyle(
                                      fontSize: 10,
                                      color: Color(0xFFB0A0C8),
                                      decoration:
                                          TextDecoration.lineThrough)),
                          ],
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: GestureDetector(
                            onTap: alreadyInCart ? null : onAddToCart,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 10),
                              decoration: BoxDecoration(
                                gradient: alreadyInCart
                                    ? const LinearGradient(colors: [
                                        Color(0xFF065F46),
                                        Color(0xFF047857)
                                      ])
                                    : const LinearGradient(colors: [
                                        Color(0xFF22013A),
                                        Color(0xFF7C1ABD),
                                        Color(0xFF8E5203)
                                      ]),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: Text(
                                  alreadyInCart
                                      ? '✓ In Cart'
                                      : '🛒 Add',
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        GestureDetector(
                          onTap: () =>
                              onWishlistChanged(!isWishlisted),
                          child: Container(
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              color: isWishlisted
                                  ? const Color(0xFFFFF1F2)
                                  : const Color(0xFFFAF8FF),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: isWishlisted
                                    ? const Color(0xFFE11D48)
                                    : const Color(0xFFEDE9F8),
                                width: 1.5,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                  isWishlisted ? '❤️' : '🤍',
                                  style: const TextStyle(
                                      fontSize: 14)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );

    Overlay.of(context).insert(_entry!);
  }

  void remove() {
    _entry?.remove();
    _entry = null;
  }
}

// ==================== MAIN TRENDING COURSES WIDGET ====================
class TrendingCourses extends StatefulWidget {
  final List<Course> courses;
  final CartNotifier? cart;

  const TrendingCourses({
    super.key,
    this.courses = const [],
    this.cart,
  });

  @override
  State<TrendingCourses> createState() => _TrendingCoursesState();
}

class _TrendingCoursesState extends State<TrendingCourses> {
  late List<Course> _courses;
  final Set<String> _wishlist = {};
  String? _toastMessage;
  Timer? _toastTimer;
  Timer? _hoverTimer;
  Timer? _closeTimer;

  final _CoursePopupOverlay _popup = _CoursePopupOverlay();
  Course? _activeCourse;

  CartNotifier get _cart => widget.cart ?? globalCart;

  @override
  void initState() {
    super.initState();
    _courses =
        widget.courses.isNotEmpty ? widget.courses : trendingCoursesData;
  }

  @override
  void dispose() {
    _popup.remove();
    _hoverTimer?.cancel();
    _closeTimer?.cancel();
    _toastTimer?.cancel();
    super.dispose();
  }

  void _handleMouseEnter(GlobalKey cardKey, Course course) {
    _hoverTimer?.cancel();
    _closeTimer?.cancel();

    _hoverTimer = Timer(const Duration(milliseconds: 280), () {
      final renderBox =
          cardKey.currentContext?.findRenderObject() as RenderBox?;
      if (renderBox != null && mounted) {
        final position = renderBox.localToGlobal(Offset.zero);
        final size = renderBox.size;
        setState(() => _activeCourse = course);
        _popup.show(
          context: context,
          course: course,
          cardPosition: position,
          cardSize: size,
          alreadyInCart: _cart.contains(course.id),
          isWishlisted: _wishlist.contains(course.id),
          onAddToCart: () => _handleAddToCart(course),
          onWishlistChanged: (v) => _handleWishlist(course.id, v),
          onEnter: _handlePopupEnter,
          onLeave: _handlePopupLeave,
        );
      }
    });
  }

  void _handleMouseLeave() {
    _hoverTimer?.cancel();
    _closeTimer = Timer(const Duration(milliseconds: 160), () {
      if (mounted) {
        _popup.remove();
        setState(() => _activeCourse = null);
      }
    });
  }

  void _handlePopupEnter() => _closeTimer?.cancel();

  void _handlePopupLeave() {
    _closeTimer = Timer(const Duration(milliseconds: 160), () {
      if (mounted) {
        _popup.remove();
        setState(() => _activeCourse = null);
      }
    });
  }

  void _handleAddToCart(Course course) {
    _cart.add(course);
    _popup.remove();
    setState(() {
      _activeCourse = null;
      _toastMessage =
          '"${course.title.length > 28 ? '${course.title.substring(0, 28)}…' : course.title}" added to cart';
    });
    _toastTimer?.cancel();
    _toastTimer = Timer(const Duration(seconds: 2), () {
      if (mounted) setState(() => _toastMessage = null);
    });
  }

  void _handleWishlist(String id, bool isWishlisted) {
    setState(() {
      isWishlisted ? _wishlist.add(id) : _wishlist.remove(id);
    });
  }

  String _formatCount(int n) {
    if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(0)}k';
    return n.toString();
  }

  void _navigateToCart() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => CartScreen(cart: _cart)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _cart,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: const Color(0xFF2D1B4E),
            elevation: 0,
              iconTheme: const IconThemeData(color: Colors.white),
            title: const Text(
              'Trending Courses',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white),
            ),
            actions: [
              Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart_outlined,
                        color: Colors.white),
                    onPressed: _navigateToCart,
                  ),
                  if (_cart.count > 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: const BoxDecoration(
                          color: Color(0xFFE11D48),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            '${_cart.count}',
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 9,
                                fontWeight: FontWeight.w800),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
          body: SafeArea(
            child: Stack(
              children: [
                SingleChildScrollView(
                  padding:
                      const EdgeInsets.fromLTRB(12, 16, 12, 24),
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final cols =
                              constraints.maxWidth >= 560 ? 3 : 2;
                          const gap = 10.0;
                          final cardW =
                              (constraints.maxWidth -
                                      gap * (cols - 1)) /
                                  cols;
                          return Wrap(
                            spacing: gap,
                            runSpacing: gap,
                            children: _courses
                                .asMap()
                                .entries
                                .map((entry) {
                              final course = entry.value;
                              final cardKey = GlobalKey();
                              final bool isInCart =
                                  _cart.contains(course.id);
                              return MouseRegion(
                                onEnter: (_) => _handleMouseEnter(
                                    cardKey, course),
                                onExit: (_) => _handleMouseLeave(),
                                child: SizedBox(
                                  width: cardW,
                                  child: _CourseCard(
                                    key: cardKey,
                                    course: course,
                                    formatCount: _formatCount,
                                    isInCart: isInCart,
                                    onAddToCart: () =>
                                        _handleAddToCart(course),
                                  ),
                                ),
                              );
                            }).toList(),
                          );
                        },
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
                if (_toastMessage != null)
                  Positioned(
                    bottom: 16,
                    left: 12,
                    right: 12,
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 10),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A1228),
                          borderRadius: BorderRadius.circular(50),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              blurRadius: 16,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text('🛒',
                                style: TextStyle(fontSize: 14)),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                _toastMessage!,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600),
                              ),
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
      },
    );
  }
}

// ==================== COURSE CARD ====================
class _CourseCard extends StatelessWidget {
  final Course course;
  final String Function(int) formatCount;
  final bool isInCart;
  final VoidCallback onAddToCart;

  const _CourseCard({
    super.key,
    required this.course,
    required this.formatCount,
    this.isInCart = false,
    required this.onAddToCart,
  });

  Widget _fallbackThumb() => Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF22013A), Color(0xFF5C3600)],
          ),
        ),
        child: Center(
          child: Text(course.emoji,
              style: const TextStyle(fontSize: 30)),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
            color: const Color(0xFFEDE9F8), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(9)),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: course.thumbnail.isNotEmpty
                  ? Image.network(
                      course.thumbnail,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          _fallbackThumb(),
                    )
                  : _fallbackThumb(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF3C7),
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: const Text('Bestseller',
                      style: TextStyle(
                          fontSize: 8,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF92400E))),
                ),
                const SizedBox(height: 4),
                Text(
                  course.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1A1228),
                      height: 1.35),
                ),
                const SizedBox(height: 2),
                Text(
                  course.instructor,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: 9, color: Color(0xFF8B7DB0)),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Text(
                      course.rating.toStringAsFixed(1),
                      style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFFB45309)),
                    ),
                    const SizedBox(width: 2),
                    Stars(rating: course.rating, size: 9),
                    const SizedBox(width: 2),
                    Flexible(
                      child: Text(
                        '(${formatCount(course.ratingCount)})',
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontSize: 9,
                            color: Color(0xFF9B8DB0)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Wrap(
                        alignment: WrapAlignment.start,
                        crossAxisAlignment:
                            WrapCrossAlignment.center,
                        spacing: 5,
                        children: [
                          Text(
                            course.price,
                            style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF1A1228)),
                          ),
                          if (course.originalPrice != null)
                            Text(
                              course.originalPrice!,
                              style: const TextStyle(
                                  fontSize: 9,
                                  color: Color(0xFFB0A0C8),
                                  decoration:
                                      TextDecoration.lineThrough),
                            ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: isInCart ? null : onAddToCart,
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          gradient: isInCart
                              ? const LinearGradient(colors: [
                                  Color(0xFF065F46),
                                  Color(0xFF047857)
                                ])
                              : const LinearGradient(colors: [
                                  Color(0xFF22013A),
                                  Color(0xFF7C1ABD),
                                  Color(0xFF8E5203),
                                ]),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Center(
                          child: Text(
                            isInCart ? '✓' : '🛒',
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}