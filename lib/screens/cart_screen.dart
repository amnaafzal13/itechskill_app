import 'package:flutter/material.dart';
import 'package:itechskill_app/screens/checkout_screen.dart';
import 'package:itechskill_app/widgets/trending_courses.dart' as trending;
export 'checkout_screen.dart' show CourseItem;
// REMOVE the CourseItem class definition from here - it's already in checkout_screen.dart

class CartScreen extends StatelessWidget {
  const CartScreen({Key? key}) : super(key: key);

  void _proceedToCheckout(BuildContext context) {
    final List<CourseItem> cartItems = trending.globalCart.items.map((course) {
      return CourseItem(
        id: course.id,
        title: course.title,
        price: course.price,
        thumbnail: course.thumbnail,
        instructor: course.instructor,
      );
    }).toList();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CheckoutPage(
          cartItems: cartItems,
          cartTotal: trending.globalCart.total,
          cartOriginalTotal: trending.globalCart.originalTotal,
          clearCart: () {
            trending.globalCart.clear();
          },
        ),
      ),
    );
  }

  void _addToCart(RecommendedCourse course, BuildContext context) {
    final newCourse = trending.Course(
      id: course.id,
      courseRef: course.courseRef,
      title: course.title,
      description: course.description,
      thumbnail: course.thumbnail,
      instructor: course.instructor,
      rating: course.rating,
      ratingCount: course.ratingCount,
      price: course.price,
      originalPrice: course.originalPrice,
      hours: course.hours,
      level: course.level,
      points: course.points,
      emoji: course.emoji,
    );
    trending.globalCart.add(newCourse);
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${course.title} added to cart'),
        duration: const Duration(seconds: 1),
        backgroundColor: const Color(0xFF059669),
        behavior: SnackBarBehavior.floating,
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
          if (trending.globalCart.items.isNotEmpty)
            TextButton(
              onPressed: () {
                trending.globalCart.clear();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Cart cleared')),
                );
              },
              child: const Text('Clear All', style: TextStyle(color: Colors.white70)),
            ),
        ],
      ),
      body: trending.globalCart.items.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_cart_outlined, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('Your cart is empty', style: TextStyle(fontSize: 16, color: Colors.grey)),
                  SizedBox(height: 8),
                  Text('Add courses to get started', style: TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: trending.globalCart.items.length,
                    itemBuilder: (context, index) {
                      final course = trending.globalCart.items[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Container(
                                  width: 70,
                                  height: 60,
                                  color: const Color(0xFF22013A),
                                  child: course.thumbnail.isNotEmpty
                                      ? Image.network(
                                          course.thumbnail,
                                          fit: BoxFit.cover,
                                          errorBuilder: (_, __, ___) => Center(
                                            child: Text(course.emoji, style: const TextStyle(fontSize: 24)),
                                          ),
                                        )
                                      : Center(
                                          child: Text(course.emoji, style: const TextStyle(fontSize: 24)),
                                        ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      course.title,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      course.instructor,
                                      style: const TextStyle(fontSize: 11, color: Colors.grey),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      course.price,
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF22013A)),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: () => trending.globalCart.remove(course.id),
                                icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                // You might also like section
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  color: Colors.grey.shade50,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: Text(
                          'You might also like',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1A1228),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 280,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: _recommendedCourses.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 12),
                          itemBuilder: (context, index) {
                            final course = _recommendedCourses[index];
                            return SizedBox(
                              width: 220,
                              child: Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      height: 110,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                                        gradient: const LinearGradient(
                                          colors: [Color(0xFF22013A), Color(0xFF5C3600)],
                                        ),
                                        image: course.thumbnail.isNotEmpty
                                            ? DecorationImage(
                                                image: NetworkImage(course.thumbnail),
                                                fit: BoxFit.cover,
                                              )
                                            : null,
                                      ),
                                      child: course.thumbnail.isEmpty
                                          ? Center(
                                              child: Text(
                                                course.emoji,
                                                style: const TextStyle(fontSize: 40),
                                              ),
                                            )
                                          : null,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(10),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            course.title,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFF1A1228),
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            children: [
                                              Text(
                                                course.rating.toStringAsFixed(1),
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w700,
                                                  color: Color(0xFFB45309),
                                                ),
                                              ),
                                              const SizedBox(width: 4),
                                              Row(
                                                children: List.generate(5, (i) {
                                                  return Icon(
                                                    i < course.rating.floor() ? Icons.star : Icons.star_border,
                                                    size: 12,
                                                    color: const Color(0xFFF59E0B),
                                                  );
                                                }),
                                              ),
                                              const SizedBox(width: 4),
                                              Text(
                                                '(${_formatCount(course.ratingCount)})',
                                                style: const TextStyle(
                                                  fontSize: 10,
                                                  color: Color(0xFF9B8DB0),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 6),
                                          Row(
                                            children: [
                                              Text(
                                                course.price,
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.bold,
                                                  color: Color(0xFF22013A),
                                                ),
                                              ),
                                              if (course.originalPrice != null) ...[
                                                const SizedBox(width: 6),
                                                Text(
                                                  course.originalPrice!,
                                                  style: const TextStyle(
                                                    fontSize: 11,
                                                    color: Color(0xFFB0A0C8),
                                                    decoration: TextDecoration.lineThrough,
                                                  ),
                                                ),
                                              ],
                                              const Spacer(),
                                              TextButton(
                                                onPressed: () {
                                                  _addToCart(course, context);
                                                },
                                                style: TextButton.styleFrom(
                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                  backgroundColor: const Color(0xFFF59E0B),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.circular(6),
                                                  ),
                                                ),
                                                child: const Text(
                                                  'Add to Cart',
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.w600,
                                                    color: Color(0xFF1A1228),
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
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                // Checkout bottom bar
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 8,
                        offset: const Offset(0, -2),
                      ),
                    ],
                  ),
                  child: SafeArea(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Total:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                            Text(
                              '\$${trending.globalCart.total.toStringAsFixed(2)}',
                              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF22013A)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => _proceedToCheckout(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFF59E0B),
                              foregroundColor: const Color(0xFF1A1228),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              elevation: 3,
                              shadowColor: const Color(0xFFF59E0B).withOpacity(0.3),
                            ),
                            child: const Text(
                              'Proceed to Checkout →',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

String _formatCount(int n) {
  if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
  if (n >= 1000) return '${(n / 1000).toStringAsFixed(0)}k';
  return n.toString();
}

// Recommended courses data
class RecommendedCourse {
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

  RecommendedCourse({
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
}

final List<RecommendedCourse> _recommendedCourses = [
  RecommendedCourse(
    id: 'rec1',
    courseRef: 'wp2025',
    title: '2025 FULL COURSE WordPress',
    description: 'Complete WordPress development course for 2025',
    thumbnail: '',
    instructor: 'Web Expert',
    rating: 4.8,
    ratingCount: 34200,
    price: '\$87',
    originalPrice: '\$199',
    hours: '30',
    level: 'All Levels',
    points: ['WordPress themes', 'Plugins development', 'Site optimization'],
    emoji: '📱',
  ),
  RecommendedCourse(
    id: 'rec2',
    courseRef: 'gd2025',
    title: 'Graphic Designing',
    description: 'The principles of graphic design and tools to make exquisite creations.',
    thumbnail: '',
    instructor: 'Design Pro',
    rating: 4.5,
    ratingCount: 12800,
    price: '\$162',
    originalPrice: '\$199',
    hours: '16',
    level: 'Beginner',
    points: ['Adobe Photoshop', 'Illustrator', 'Design principles'],
    emoji: '🎨',
  ),
  RecommendedCourse(
    id: 'rec3',
    courseRef: 'dm2025',
    title: 'Digital Marketing',
    description: 'Learn online marketing strategies that you don\'t want to miss out on.',
    thumbnail: '',
    instructor: 'Marketing Guru',
    rating: 4.6,
    ratingCount: 15300,
    price: '\$87',
    originalPrice: '\$199',
    hours: '20',
    level: 'All Levels',
    points: ['SEO', 'Social Media', 'Email marketing'],
    emoji: '📊',
  ),
  RecommendedCourse(
    id: 'rec4',
    courseRef: 'seo2025',
    title: 'What IS SEO? SEO Strategies for Your Website',
    description: 'Use SEO techniques to raise your website\'s search engine rankings.',
    thumbnail: '',
    instructor: 'SEO Expert',
    rating: 4.5,
    ratingCount: 9700,
    price: '\$100',
    originalPrice: '\$117',
    hours: '14',
    level: 'Beginner',
    points: ['Keyword research', 'On-page SEO', 'Link building'],
    emoji: '🔍',
  ),
];