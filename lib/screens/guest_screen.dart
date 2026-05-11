
// // import 'dart:async';
// // import 'package:flutter/material.dart';
// // import 'package:itechskill_app/screens/aboutus_screen.dart';
// // import 'package:itechskill_app/screens/browser_screen.dart';
// // import 'package:itechskill_app/screens/careers_screen.dart';
// // import 'package:itechskill_app/screens/categories_screen.dart';
// // import 'package:itechskill_app/screens/certification_screen.dart';
// // import 'package:itechskill_app/screens/diploma_screen.dart';
// // import 'package:itechskill_app/screens/contact_us.dart';
// // import 'package:itechskill_app/screens/faq_screen.dart';
// // import 'package:itechskill_app/screens/helpcenter_screen.dart';
// // import 'package:itechskill_app/screens/learning_reminder_screen.dart';
// // import 'package:itechskill_app/screens/privacy_screen.dart';
// // import 'package:itechskill_app/screens/terms_screen.dart';
// // import 'package:itechskill_app/services/api_service.dart';
// // import 'package:itechskill_app/screens/loginscreen.dart';
// // import 'package:itechskill_app/screens/courses_screen.dart';
// // import 'package:itechskill_app/widgets/plan_price.dart';
// // import 'package:itechskill_app/widgets/trending_courses.dart' as trending;
// // import 'package:url_launcher/url_launcher.dart';
// // import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// // import 'package:share_plus/share_plus.dart';
// // import 'package:itechskill_app/screens/dashboard_screen.dart';
// // import 'package:itechskill_app/screens/course_detail_screen.dart';

// // // ══════════════════════════════════════════════════════════════════════════════
// // // GUEST SCREEN
// // // ══════════════════════════════════════════════════════════════════════════════

// // class GuestScreen extends StatefulWidget {
// //   @override
// //   _GuestScreenState createState() => _GuestScreenState();
// // }

// // class _GuestScreenState extends State<GuestScreen> {
// //   int _currentIndex = 0;

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: IndexedStack(
// //         index: _currentIndex,
// //         children: [
// //           const HomeTab(),
// //           const MenuTab(),
// //           const _SearchScreen(),
// //           const AccountTab(),
// //         ],
// //       ),
// //       bottomNavigationBar: BottomNavigationBar(
// //         currentIndex: _currentIndex,
// //         onTap: (i) => setState(() => _currentIndex = i),
// //         selectedItemColor: Colors.white,
// //          unselectedItemColor: Colors.white54,
// //         backgroundColor: const Color(0xFF22013A),
// //         type: BottomNavigationBarType.fixed,
// //         items: const [
// //           BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
// //           BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'Menu'),
// //           BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
// //           BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Account'),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // ══════════════════════════════════════════════════════════════════════════════
// // // CUSTOM SEARCH SCREEN
// // // ══════════════════════════════════════════════════════════════════════════════

// // class _SearchScreen extends StatelessWidget {
// //   const _SearchScreen();

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       appBar: AppBar(
// //         backgroundColor: const Color(0xFF2D1B4E),
// //         automaticallyImplyLeading: false,
// //         title: const Text(
// //           'Search Courses',
// //           style: TextStyle(
// //             color: Colors.white,
// //             fontWeight: FontWeight.bold,
// //             fontSize: 18,
// //           ),
// //         ),
// //         centerTitle: false,
// //         elevation: 0,
// //       ),
// //       body: const BrowseScreen(initialCategory: 'All'),
// //     );
// //   }
// // }

// // // ══════════════════════════════════════════════════════════════════════════════
// // // THEME CONSTANTS
// // // ══════════════════════════════════════════════════════════════════════════════

// // const _hPurple = Color(0xFF22013A);
// // const _hPurpleMid = Color(0xFF4A0870);
// // const _hDarkPurple = Color(0xFF2D1B4E);
// // const _hGold = Color(0xFF8E5203);
// // const _hYellow = Color(0xFFF9F493);
// // const _hGrey = Color(0xFF6A6F73);
// // const _hWhite = Colors.white;

// // // ══════════════════════════════════════════════════════════════════════════════
// // // HERO SLIDE DATA
// // // ══════════════════════════════════════════════════════════════════════════════

// // class _HeroSlide {
// //   final String badge, title, subtitle, cta, floatTag;
// //   const _HeroSlide({
// //     required this.badge,
// //     required this.title,
// //     required this.subtitle,
// //     required this.cta,
// //     required this.floatTag,
// //   });
// // }

// // const _heroSlides = [
// //   _HeroSlide(
// //     badge: '🎓 Industry-Led Training',
// //     title: 'Master data analysis in your own way',
// //     subtitle:
// //         'Learn from leading figures in the industry — turn your career around! Start at the starter stage and culminate at the ultimate expert level.',
// //     cta: 'Explore Courses',
// //     floatTag: '⭐ 4.9 Rated Instructors',
// //   ),
// //   _HeroSlide(
// //     badge: '📜 1-Year Diploma Program',
// //     title: 'Earn a Professional Diploma in 12 Months',
// //     subtitle:
// //         'Our 1-Year Diploma covers Data Science, AI, Web Development & more — with live mentorship, real projects, and a globally recognized certificate.',
// //     cta: 'View Diploma Programs',
// //     floatTag: '🏅 Globally Recognized',
// //   ),
// //   _HeroSlide(
// //     badge: '👥 Group Discount Available',
// //     title: 'Learn Together, Save Together',
// //     subtitle:
// //         'Enroll your team or friends and unlock exclusive group discounts of up to 30%. Perfect for corporate training, universities, and study groups.',
// //     cta: 'Get Group Pricing',
// //     floatTag: '💰 Up to 30% Off',
// //   ),
// // ];

// // // ══════════════════════════════════════════════════════════════════════════════
// // // SKILLS DATA
// // // ══════════════════════════════════════════════════════════════════════════════

// // class _SkillItem {
// //   final String title, description, coursesCount;
// //   final IconData icon;
// //   final Color color;
// //   const _SkillItem({
// //     required this.title,
// //     required this.description,
// //     required this.coursesCount,
// //     required this.icon,
// //     required this.color,
// //   });
// // }

// // const _skillsData = [
// //   _SkillItem(
// //     title: 'AI Generation',
// //     description:
// //         'Get to grips with cutting-edge AI tools like ChatGPT and DALL-E, build your own AI models from scratch.',
// //     coursesCount: '12+ courses',
// //     icon: Icons.smart_toy_outlined,
// //     color: _hPurple,
// //   ),
// //   _SkillItem(
// //     title: 'Data Science',
// //     description:
// //         'Become an expert in machine learning, statistical analysis, and predictive modeling.',
// //     coursesCount: '18+ courses',
// //     icon: Icons.bar_chart,
// //     color: _hPurple,
// //   ),
// //   _SkillItem(
// //     title: 'SEO Optimization',
// //     description:
// //         'Become a master at on-page, off-page, and technical SEO. Master keyword research.',
// //     coursesCount: '8+ courses',
// //     icon: Icons.search,
// //     color: _hPurple,
// //   ),
// //   _SkillItem(
// //     title: 'Digital Marketing',
// //     description:
// //         'Learn SEO, social media marketing, and digital advertising strategies.',
// //     coursesCount: '9+ courses',
// //     icon: Icons.trending_up,
// //     color: _hGold,
// //   ),
// //   _SkillItem(
// //     title: 'Data Analytics',
// //     description: 'Study data analysis, machine learning and visualization.',
// //     coursesCount: '15+ courses',
// //     icon: Icons.analytics_outlined,
// //     color: _hPurple,
// //   ),
// //   _SkillItem(
// //     title: 'Web Development',
// //     description:
// //         'Full stack development using the latest frameworks. Build responsive websites.',
// //     coursesCount: '10+ courses',
// //     icon: Icons.laptop_outlined,
// //     color: _hGold,
// //   ),
// //   _SkillItem(
// //     title: 'Cloud Computing',
// //     description:
// //         'Master the cloud and get skilled in Amazon AWS! Study deployment and management.',
// //     coursesCount: '7+ courses',
// //     icon: Icons.cloud_outlined,
// //     color: _hPurple,
// //   ),
// //   _SkillItem(
// //     title: 'Database Management',
// //     description:
// //         'SQL, NoSQL, data modeling and administration. Essential skills for backend developers.',
// //     coursesCount: '5+ courses',
// //     icon: Icons.storage_outlined,
// //     color: _hGold,
// //   ),
// //   _SkillItem(
// //     title: 'Mobile App Dev',
// //     description:
// //         'Build native and cross-platform mobile apps for iOS and Android.',
// //     coursesCount: '6+ courses',
// //     icon: Icons.phone_android_outlined,
// //     color: _hPurple,
// //   ),
// //   _SkillItem(
// //     title: 'IT Certifications',
// //     description:
// //         'Get qualified in Amazon Web Services, Google Cloud, Cisco and more.',
// //     coursesCount: '8+ certifications',
// //     icon: Icons.card_membership_outlined,
// //     color: _hGold,
// //   ),
// // ];

// // // ══════════════════════════════════════════════════════════════════════════════
// // // DEMO DATA
// // // ══════════════════════════════════════════════════════════════════════════════

// // class _DemoItem {
// //   final String title, description, thumbnail, videoUrl;
// //   const _DemoItem({
// //     required this.title,
// //     required this.description,
// //     required this.thumbnail,
// //     required this.videoUrl,
// //   });
// // }

// // const _demoData = [
// //   _DemoItem(
// //     title: 'AI Artificial Intelligence',
// //     description:
// //         'Get the fundamentals of AI and how this field is being transformed',
// //     thumbnail: 'https://i.ytimg.com/vi/oTnR5x2KME0/hqdefault.jpg',
// //     videoUrl: 'https://youtu.be/oTnR5x2KME0',
// //   ),
// //   _DemoItem(
// //     title: 'Data Science and Engineering',
// //     description:
// //         "Start out on a data scientist's journey with this full introductory course.",
// //     thumbnail: 'https://i.ytimg.com/vi/e3LZNYqsJ_Q/hqdefault.jpg',
// //     videoUrl: 'https://youtu.be/e3LZNYqsJ_Q',
// //   ),
// //   _DemoItem(
// //     title: 'Web Development',
// //     description:
// //         'Build responsive web sites from scratch using modern technology',
// //     thumbnail: 'https://i.ytimg.com/vi/nSRCJGvRJ-o/hqdefault.jpg',
// //     videoUrl: 'https://youtu.be/nSRCJGvRJ-o',
// //   ),
// //   _DemoItem(
// //     title: 'Graphic Designing',
// //     description:
// //         'The principles of graphic design and tools to make exquisite creations.',
// //     thumbnail: 'https://i.ytimg.com/vi/h7CTU2NxJ6A/hqdefault.jpg',
// //     videoUrl: 'https://youtu.be/h7CTU2NxJ6A',
// //   ),
// //   _DemoItem(
// //     title: 'Digital Marketing',
// //     description:
// //         "Learn online marketing strategies that you don't want to miss out on.",
// //     thumbnail: 'https://i.ytimg.com/vi/QGdYlqEc0s8/hqdefault.jpg',
// //     videoUrl: 'https://youtu.be/QGdYlqEc0s8',
// //   ),
// //   _DemoItem(
// //     title: 'Search Engine Optimization',
// //     description:
// //         "Use SEO techniques to raise your website's search engine rankings.",
// //     thumbnail: 'https://i.ytimg.com/vi/vTJXbtQ9odY/hqdefault.jpg',
// //     videoUrl: 'https://youtu.be/vTJXbtQ9odY',
// //   ),
// // ];

// // // ══════════════════════════════════════════════════════════════════════════════
// // //  POPULAR SKILLS DATA (UPDATED WITH COURSE SLUGS)
// // // ══════════════════════════════════════════════════════════════════════════════
// // import 'package:flutter/material.dart';
// // import 'package:itechskill_app/screens/course_detail_screen.dart';

// // // ─── Static skill data (includes slug for each skill) ────────────────────
// // const _popularSkillsData = [
// //   {
// //     'title': 'AI',
// //     'skills': [
// //       {'name': 'ChatGPT', 'learners': '5,462,840 learners', 'slug': 'chatgpt-mastery-course'},
// //       {'name': 'Prompt Engineering', 'learners': '3,210,500 learners', 'slug': 'prompt-engineering-essentials'},
// //       {'name': 'AI Agents', 'learners': '1,890,320 learners', 'slug': 'ai-agents-development'},
// //     ],
// //   },
// //   {
// //     'title': 'Data Science',
// //     'skills': [
// //       {'name': 'Python', 'learners': '50,176,801 learners', 'slug': 'python-for-data-science'},
// //       {'name': 'Machine Learning', 'learners': '12,340,210 learners', 'slug': 'machine-learning-fundamentals'},
// //       {'name': 'Data Analysis', 'learners': '7,654,320 learners', 'slug': 'data-analysis-with-python'},
// //     ],
// //   },
// //   {
// //     'title': 'Development',
// //     'skills': [
// //       {'name': 'Web Development', 'learners': '14,475,692 learners', 'slug': 'full-stack-web-development'},
// //       {'name': 'Mobile App Dev', 'learners': '8,338,020 learners', 'slug': 'mobile-app-development'},
// //       {'name': 'Software Dev', 'learners': '50,176,801 learners', 'slug': 'software-development-bootcamp'},
// //     ],
// //   },
// //   {
// //     'title': 'Design',
// //     'skills': [
// //       {'name': 'Graphic Design', 'learners': '4,687,243 learners', 'slug': 'graphic-design-masterclass'},
// //       {'name': 'UX Design', 'learners': '2,150,373 learners', 'slug': 'ux-design-fundamentals'},
// //       {'name': 'Blender', 'learners': '3,108,331 learners', 'slug': 'blender-3d-modeling'},
// //     ],
// //   },
// // ];

// // // Helper function to navigate to course detail using slug
// // void _navigateToCourseDetail(BuildContext context, String courseName, String slug) {
// //   Navigator.push(
// //     context,
// //     MaterialPageRoute(
// //       builder: (_) => CourseDetailScreen(slug: slug, title: courseName),
// //     ),
// //   );
// // }

// // // ─── Popular Skills Section Widget ────────────────────────────────────────
// // class PopularSkillsSection extends StatelessWidget {
// //   const PopularSkillsSection({super.key});

// //   void _onSkillTap(BuildContext context, Map<String, dynamic> skill) {
// //     final name = skill['name'] as String;
// //     final slug = skill['slug'] as String;
// //     _navigateToCourseDetail(context, name, slug);
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       color: Colors.white,
// //       padding: const EdgeInsets.fromLTRB(20, 28, 20, 28),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           // Header
// //           Row(
// //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: const [
// //               Expanded(
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     Text(
// //                       'Popular Skills',
// //                       style: TextStyle(
// //                         fontSize: 20,
// //                         fontWeight: FontWeight.bold,
// //                         color: Color(0xFF1A1035),
// //                       ),
// //                     ),
// //                     SizedBox(height: 2),
// //                     Text(
// //                       'ChatGPT is a top skill',
// //                       style: TextStyle(
// //                         fontSize: 13,
// //                         fontWeight: FontWeight.w600,
// //                         color: Color(0xFF1A1035),
// //                       ),
// //                     ),
// //                     SizedBox(height: 1),
// //                     Text(
// //                       '5,462,840 learners',
// //                       style: TextStyle(fontSize: 11, color: Colors.grey),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ],
// //           ),
// //           const SizedBox(height: 18),

// //           // Category columns
// //           ..._popularSkillsData.map((category) {
// //             final catTitle = category['title'] as String;
// //             final skills = category['skills'] as List<dynamic>;

// //             return Padding(
// //               padding: const EdgeInsets.only(bottom: 20),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Text(
// //                     catTitle,
// //                     style: const TextStyle(
// //                       fontSize: 15,
// //                       fontWeight: FontWeight.bold,
// //                       color: Color(0xFF1A1035),
// //                     ),
// //                   ),
// //                   const SizedBox(height: 6),

// //                   // Skill rows
// //                   ...skills.map((s) {
// //                     final skill = s as Map<String, dynamic>;
// //                     final name = skill['name'] as String;
// //                     final learners = skill['learners'] as String;

// //                     return InkWell(
// //                       onTap: () => _onSkillTap(context, skill),
// //                       borderRadius: BorderRadius.circular(8),
// //                       child: Padding(
// //                         padding: const EdgeInsets.symmetric(vertical: 7),
// //                         child: Row(
// //                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                           children: [
// //                             Flexible(
// //                               child: Text(
// //                                 name,
// //                                 style: const TextStyle(
// //                                   fontSize: 13,
// //                                   fontWeight: FontWeight.w500,
// //                                   color: Color(0xFF3D1A6E),
// //                                   decoration: TextDecoration.underline,
// //                                   decorationColor: Color(0xFF3D1A6E),
// //                                 ),
// //                                 overflow: TextOverflow.ellipsis,
// //                               ),
// //                             ),
// //                             const SizedBox(width: 8),
// //                             Text(
// //                               learners,
// //                               style: TextStyle(
// //                                 fontSize: 10,
// //                                 color: Colors.grey.shade500,
// //                               ),
// //                             ),
// //                           ],
// //                         ),
// //                       ),
// //                     );
// //                   }),

// //                   const Divider(height: 1, color: Color(0xFFEEEEEE)),
// //                 ],
// //               ),
// //             );
// //           }),

// //           const SizedBox(height: 4),
// //           GestureDetector(
// //             onTap: () => Navigator.pushNamed(context, '/trainings'),
// //             child: Container(
// //               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
// //               decoration: BoxDecoration(
// //                 color: const Color(0xFF1A1035),
// //                 borderRadius: BorderRadius.circular(8),
// //               ),
// //               child: const Text(
// //                 'Show all trending skills ⤴',
// //                 style: TextStyle(
// //                   color: Colors.white,
// //                   fontSize: 12,
// //                   fontWeight: FontWeight.bold,
// //                 ),
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // ══════════════════════════════════════════════════════════════════════════════
// // // REVIEWS DATA
// // // ══════════════════════════════════════════════════════════════════════════════

// // class _ReviewItem {
// //   final String review, name, role, initials;
// //   const _ReviewItem({
// //     required this.review,
// //     required this.name,
// //     required this.role,
// //     required this.initials,
// //   });
// // }

// // const _reviewsData = [
// //   _ReviewItem(
// //     review:
// //         'iTechSkill was rated in our 2025 graduate survey as one of the most comprehensive and practical online learning platforms for mastering AI, Data Science, and emerging technologies in general.',
// //     name: 'iTechSkill Alumni',
// //     role: '45,320 responses collected',
// //     initials: 'IA',
// //   ),
// //   _ReviewItem(
// //     review:
// //         'iTechSkill has revolutionized my career path completely. After finishing the AI Mastery course, I got a machine learning job with a 60% raise. The projects were the game-changers for me!',
// //     name: 'Sarah Zulfiqar',
// //     role: 'Senior ML Engineer at Microsoft',
// //     initials: 'SZ',
// //   ),
// //   _ReviewItem(
// //     review:
// //         'The practical learning and updated syllabus at iTechSkill have prepared me ideally for my current position. The trainers are practical experts, not mere lecturers. The best return on investment in education that I have ever had.',
// //     name: 'Jamshaid Ali',
// //     role: 'Cloud Solutions Architect at Amazon Web Services',
// //     initials: 'JA',
// //   ),
// //   _ReviewItem(
// //     review:
// //         'Through iTechSkill, we were able to fill the gap between innovative technology and necessary soft skills. The tool has played a pivotal role in speeding up our digital transformation journey.',
// //     name: 'Bakhtawar Waraich',
// //     role: 'Head of Learning & Development, North America at Deloitte Digital',
// //     initials: 'BW',
// //   ),
// // ];

// // // ══════════════════════════════════════════════════════════════════════════════
// // // HOME TAB
// // // ══════════════════════════════════════════════════════════════════════════════

// // class HomeTab extends StatefulWidget {
// //   const HomeTab({Key? key}) : super(key: key);

// //   @override
// //   State<HomeTab> createState() => _HomeTabState();
// // }

// // class _HomeTabState extends State<HomeTab> {
// //   Widget _notifTile(String emoji, String title, String body, String time) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 6),
// //       child: Row(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Text(emoji, style: const TextStyle(fontSize: 20)),
// //           const SizedBox(width: 10),
// //           Expanded(
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Text(
// //                   title,
// //                   style: const TextStyle(
// //                     fontSize: 13,
// //                     fontWeight: FontWeight.w700,
// //                     color: Color(0xFF22013A),
// //                   ),
// //                 ),
// //                 const SizedBox(height: 2),
// //                 Text(
// //                   body,
// //                   style: const TextStyle(fontSize: 11, color: Colors.grey),
// //                 ),
// //                 const SizedBox(height: 2),
// //                 Text(
// //                   time,
// //                   style: const TextStyle(
// //                     fontSize: 10,
// //                     color: Color(0xFF9B8DB0),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   PreferredSizeWidget _buildAppBar() {
// //     return AppBar(
// //       backgroundColor: _hDarkPurple,
// //       automaticallyImplyLeading: false,
// //       title: Row(
// //         children: [
// //           Container(
// //             width: 32,
// //             height: 32,
// //             decoration: BoxDecoration(
// //               color: _hWhite,
// //               borderRadius: BorderRadius.circular(6),
// //             ),
// //             child: const Center(
// //               child: Text(
// //                 'iTS',
// //                 style: TextStyle(
// //                   color: Color(0xFF3D1A6E),
// //                   fontSize: 10,
// //                   fontWeight: FontWeight.bold,
// //                 ),
// //               ),
// //             ),
// //           ),
// //           const SizedBox(width: 8),
// //           const Text(
// //             'iTechSkill',
// //             style: TextStyle(
// //               color: _hWhite,
// //               fontWeight: FontWeight.bold,
// //               fontSize: 18,
// //             ),
// //           ),
// //         ],
// //       ),
// //       actions: [
// //         IconButton(
// //           icon: const Icon(Icons.headset_mic_outlined, color: _hWhite),
// //           tooltip: 'Contact Us',
// //           onPressed: () {
// //             Navigator.push(
// //               context,
// //               MaterialPageRoute(builder: (_) => ContactScreen()),
// //             );
// //           },
// //         ),
// //         IconButton(
// //           icon: const Icon(Icons.notifications_none, color: _hWhite),
// //           onPressed: () {
// //             showDialog(
// //               context: context,
// //               builder: (context) => Dialog(
// //                 shape: RoundedRectangleBorder(
// //                   borderRadius: BorderRadius.circular(16),
// //                 ),
// //                 insetPadding: const EdgeInsets.symmetric(
// //                   horizontal: 20,
// //                   vertical: 40,
// //                 ),
// //                 child: ConstrainedBox(
// //                   constraints: BoxConstraints(
// //                     maxHeight: MediaQuery.of(context).size.height * 0.55,
// //                   ),
// //                   child: Column(
// //                     mainAxisSize: MainAxisSize.min,
// //                     children: [
// //                       Padding(
// //                         padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
// //                         child: Row(
// //                           children: const [
// //                             Icon(
// //                               Icons.notifications,
// //                               color: Color(0xFF4B0082),
// //                               size: 22,
// //                             ),
// //                             SizedBox(width: 8),
// //                             Text(
// //                               'Notifications',
// //                               style: TextStyle(
// //                                 fontSize: 16,
// //                                 fontWeight: FontWeight.bold,
// //                                 color: Color(0xFF22013A),
// //                               ),
// //                             ),
// //                           ],
// //                         ),
// //                       ),
// //                       const Divider(height: 1),
// //                       Flexible(
// //                         child: SingleChildScrollView(
// //                           padding: const EdgeInsets.symmetric(horizontal: 20),
// //                           child: Column(
// //                             mainAxisSize: MainAxisSize.min,
// //                             children: [
// //                               _notifTile(
// //                                 '🎉',
// //                                 'Welcome to iTechSkill!',
// //                                 'Start exploring our courses today.',
// //                                 '2 min ago',
// //                               ),
// //                               const Divider(),
// //                               _notifTile(
// //                                 '📚',
// //                                 'New Course Available',
// //                                 'AI Engineer Agentic Track is now live!',
// //                                 '1 hour ago',
// //                               ),
// //                               const Divider(),
// //                               _notifTile(
// //                                 '💰',
// //                                 'Special Offer!',
// //                                 'Get 50% off on all courses this week.',
// //                                 '3 hours ago',
// //                               ),
// //                               const Divider(),
// //                               _notifTile(
// //                                 '🏆',
// //                                 'Course Completed',
// //                                 'You earned a certificate!',
// //                                 'Yesterday',
// //                               ),
// //                             ],
// //                           ),
// //                         ),
// //                       ),
// //                       const Divider(height: 1),
// //                       TextButton(
// //                         onPressed: () => Navigator.pop(context),
// //                         child: const Text(
// //                           'Close',
// //                           style: TextStyle(
// //                             color: Color(0xFF4B0082),
// //                             fontWeight: FontWeight.w600,
// //                           ),
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //               ),
// //             );
// //           },
// //         ),
// //       ],
// //       bottom: PreferredSize(
// //         preferredSize: const Size.fromHeight(48),
// //         child: Container(
// //           color: _hDarkPurple,
// //           padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
// //           child: TextField(
// //             decoration: InputDecoration(
// //               hintText: 'Search Anything...',
// //               hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
// //               prefixIcon: const Icon(
// //                 Icons.search,
// //                 size: 18,
// //                 color: Colors.grey,
// //               ),
// //               filled: true,
// //               fillColor: _hWhite,
// //               contentPadding: const EdgeInsets.symmetric(vertical: 0),
// //               border: OutlineInputBorder(
// //                 borderRadius: BorderRadius.circular(24),
// //                 borderSide: BorderSide.none,
// //               ),
// //             ),
// //             onTap: () {
// //               Navigator.push(
// //                 context,
// //                 MaterialPageRoute(builder: (_) => const BrowseScreen(initialCategory: 'All')),
// //               );
// //             },
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: _hWhite,
// //       appBar: _buildAppBar(),
// //       body: SingleChildScrollView(
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.stretch,
// //           children: [
// //             const _HeroSlider(),
// //             const _SkillsSection(),
// //             const _AIEraSection(),
// //             const _DemoSection(),
// //             const _TrustedSection(),
// //             const _ReviewsSection(),
// //             const _CertSection(),
// //             const _TrendsSection(),
// //             const _PopularSkillsSection(), // FIXED: Updated section name
// //             const SizedBox(height: 40),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // ══════════════════════════════════════════════════════════════════════════════
// // // SECTION 1 — HERO SLIDER
// // // ══════════════════════════════════════════════════════════════════════════════

// // class _HeroSlider extends StatefulWidget {
// //   const _HeroSlider();
// //   @override
// //   State<_HeroSlider> createState() => _HeroSliderState();
// // }

// // class _HeroSliderState extends State<_HeroSlider> {
// //   int _i = 0;
// //   Timer? _t;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _t = Timer.periodic(
// //       const Duration(seconds: 3),
// //       (_) => setState(() => _i = (_i + 1) % _heroSlides.length),
// //     );
// //   }

// //   @override
// //   void dispose() {
// //     _t?.cancel();
// //     super.dispose();
// //   }

// //   void _go(int i) => setState(() => _i = i);

// //   @override
// //   Widget build(BuildContext context) {
// //     final s = _heroSlides[_i];
// //     return Container(
// //       decoration: const BoxDecoration(
// //         gradient: LinearGradient(
// //           begin: Alignment.topLeft,
// //           end: Alignment.bottomRight,
// //           colors: [Color(0xFF2A043B), Color(0xFF4A0870), Color(0xFF868528)],
// //           stops: [0.0, 0.5, 1.0],
// //         ),
// //       ),
// //       child: Stack(
// //         children: [
// //           Positioned(
// //             top: -70,
// //             right: -50,
// //             child: Container(
// //               width: 240,
// //               height: 240,
// //               decoration: BoxDecoration(
// //                 shape: BoxShape.circle,
// //                 border: Border.all(color: _hYellow.withOpacity(0.15), width: 2),
// //               ),
// //             ),
// //           ),
// //           Padding(
// //             padding: const EdgeInsets.fromLTRB(16, 20, 16, 56),
// //             child: AnimatedSwitcher(
// //               duration: const Duration(milliseconds: 480),
// //               transitionBuilder: (child, anim) => SlideTransition(
// //                 position: Tween<Offset>(
// //                   begin: const Offset(-0.25, 0),
// //                   end: Offset.zero,
// //                 ).animate(anim),
// //                 child: FadeTransition(opacity: anim, child: child),
// //               ),
// //               child: _HeroCard(slide: s, key: ValueKey(_i)),
// //             ),
// //           ),
// //           Positioned(
// //             left: 0,
// //             bottom: 60,
// //             child: Center(
// //               child: _HArrow(
// //                 onTap: () =>
// //                     _go((_i - 1 + _heroSlides.length) % _heroSlides.length),
// //                 icon: Icons.chevron_left,
// //               ),
// //             ),
// //           ),
// //           Positioned(
// //             right: 0,
// //             bottom: 60,
// //             child: Center(
// //               child: _HArrow(
// //                 onTap: () => _go((_i + 1) % _heroSlides.length),
// //                 icon: Icons.chevron_right,
// //               ),
// //             ),
// //           ),
// //           Positioned(
// //             bottom: 12,
// //             left: 0,
// //             right: 0,
// //             child: Row(
// //               mainAxisAlignment: MainAxisAlignment.center,
// //               children: [
// //                 ...List.generate(
// //                   _heroSlides.length,
// //                   (i) => GestureDetector(
// //                     onTap: () => _go(i),
// //                     child: AnimatedContainer(
// //                       duration: const Duration(milliseconds: 300),
// //                       margin: const EdgeInsets.symmetric(horizontal: 4),
// //                       width: i == _i ? 24 : 8,
// //                       height: 8,
// //                       decoration: BoxDecoration(
// //                         color: i == _i ? _hYellow : _hWhite.withOpacity(0.35),
// //                         borderRadius: BorderRadius.circular(4),
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //                 const SizedBox(width: 10),
// //                 Text(
// //                   '${_i + 1} / ${_heroSlides.length}',
// //                   style: TextStyle(
// //                     fontSize: 11,
// //                     fontWeight: FontWeight.w600,
// //                     color: _hWhite.withOpacity(0.7),
// //                     letterSpacing: 1,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class _HeroCard extends StatelessWidget {
// //   final _HeroSlide slide;
// //   const _HeroCard({required this.slide, super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
// //       decoration: BoxDecoration(
// //         color: _hWhite.withOpacity(0.97),
// //         borderRadius: BorderRadius.circular(16),
// //         boxShadow: [
// //           BoxShadow(
// //             color: Colors.black.withOpacity(0.28),
// //             blurRadius: 28,
// //             offset: const Offset(0, 8),
// //           ),
// //         ],
// //       ),
// //       child: Column(
// //         mainAxisSize: MainAxisSize.min,
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Container(
// //             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
// //             decoration: BoxDecoration(
// //               color: _hYellow,
// //               borderRadius: BorderRadius.circular(30),
// //             ),
// //             child: Text(
// //               slide.badge,
// //               style: const TextStyle(
// //                 fontSize: 11,
// //                 fontWeight: FontWeight.w700,
// //                 color: _hPurple,
// //                 letterSpacing: 0.4,
// //               ),
// //             ),
// //           ),
// //           const SizedBox(height: 12),
// //           Text(
// //             slide.title,
// //             style: const TextStyle(
// //               fontSize: 20,
// //               fontWeight: FontWeight.w800,
// //               color: Color(0xFF1A1A2E),
// //               height: 1.25,
// //               letterSpacing: -0.5,
// //             ),
// //           ),
// //           const SizedBox(height: 10),
// //           Text(
// //             slide.subtitle,
// //             style: const TextStyle(
// //               fontSize: 13,
// //               color: Color(0xFF555555),
// //               height: 1.6,
// //             ),
// //           ),
// //           const SizedBox(height: 16),
// //           GestureDetector(
// //             onTap: () {
// //               Navigator.push(
// //                 context,
// //                 MaterialPageRoute(builder: (_) => const BrowseScreen(initialCategory: 'All')),
// //               );
// //             },
// //             child: Container(
// //               padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
// //               decoration: BoxDecoration(
// //                 color: _hYellow,
// //                 borderRadius: BorderRadius.circular(8),
// //               ),
// //               child: Text(
// //                 slide.cta,
// //                 style: const TextStyle(
// //                   fontSize: 14,
// //                   fontWeight: FontWeight.w700,
// //                   color: _hPurple,
// //                 ),
// //               ),
// //             ),
// //           ),
// //           const SizedBox(height: 10),
// //           Container(
// //             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
// //             decoration: BoxDecoration(
// //               color: _hYellow,
// //               borderRadius: BorderRadius.circular(8),
// //               boxShadow: [
// //                 BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 6),
// //               ],
// //             ),
// //             child: Text(
// //               slide.floatTag,
// //               style: const TextStyle(
// //                 fontSize: 11,
// //                 fontWeight: FontWeight.w700,
// //                 color: _hPurple,
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class _HArrow extends StatelessWidget {
// //   final VoidCallback onTap;
// //   final IconData icon;
// //   const _HArrow({required this.onTap, required this.icon});

// //   @override
// //   Widget build(BuildContext context) => GestureDetector(
// //     onTap: onTap,
// //     child: Container(
// //       width: 40,
// //       height: 40,
// //       margin: const EdgeInsets.symmetric(horizontal: 4),
// //       decoration: BoxDecoration(
// //         color: _hWhite.withOpacity(0.9),
// //         shape: BoxShape.circle,
// //         border: Border.all(color: _hPurple, width: 2),
// //         boxShadow: [
// //           BoxShadow(
// //             color: Colors.black.withOpacity(0.2),
// //             blurRadius: 8,
// //             offset: const Offset(0, 2),
// //           ),
// //         ],
// //       ),
// //       child: Icon(icon, color: _hPurple, size: 24),
// //     ),
// //   );
// // }

// // // ══════════════════════════════════════════════════════════════════════════════
// // // SECTION 2 — SKILLS CAROUSEL
// // // ══════════════════════════════════════════════════════════════════════════════

// // class _SkillsSection extends StatefulWidget {
// //   const _SkillsSection();
// //   @override
// //   State<_SkillsSection> createState() => _SkillsSectionState();
// // }

// // class _SkillsSectionState extends State<_SkillsSection> {
// //   int _page = 0;
// //   static const int _perPage = 2;
// //   int get _maxPage => (_skillsData.length / _perPage).ceil() - 1;

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       margin: const EdgeInsets.fromLTRB(12, 16, 12, 8),
// //       padding: const EdgeInsets.all(16),
// //       decoration: BoxDecoration(
// //         gradient: const LinearGradient(
// //           begin: Alignment.topLeft,
// //           end: Alignment.bottomRight,
// //           colors: [Color(0xFFF8F9FF), Color(0xFFF0F2FF)],
// //         ),
// //         borderRadius: BorderRadius.circular(20),
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         mainAxisSize: MainAxisSize.min,
// //         children: [
// //           ShaderMask(
// //             shaderCallback: (b) => const LinearGradient(
// //               colors: [_hPurple, _hGold],
// //             ).createShader(b),
// //             child: const Text(
// //               'Future-proof your career with top skills training',
// //               style: TextStyle(
// //                 fontSize: 18,
// //                 fontWeight: FontWeight.w700,
// //                 color: _hWhite,
// //                 height: 1.25,
// //                 fontStyle: FontStyle.italic,
// //               ),
// //             ),
// //           ),
// //           const SizedBox(height: 8),
// //           const Text(
// //             'iTechSkill: Where ambition meets expertise. We train professionals to face tomorrow\'s challenges well-equipped.',
// //             style: TextStyle(
// //               fontSize: 12,
// //               color: Color(0xFF555555),
// //               height: 1.6,
// //             ),
// //           ),
// //           const SizedBox(height: 16),
// //           AnimatedSwitcher(
// //             duration: const Duration(milliseconds: 350),
// //             child: IntrinsicHeight(
// //               key: ValueKey(_page),
// //               child: Row(
// //                 crossAxisAlignment: CrossAxisAlignment.stretch,
// //                 children: List.generate(_perPage, (i) {
// //                   final idx = _page * _perPage + i;
// //                   if (idx >= _skillsData.length)
// //                     return const Expanded(child: SizedBox());
// //                   return Expanded(
// //                     child: Padding(
// //                       padding: EdgeInsets.only(left: i == 0 ? 0 : 10),
// //                       child: _SkillCard(skill: _skillsData[idx]),
// //                     ),
// //                   );
// //                 }),
// //               ),
// //             ),
// //           ),
// //           const SizedBox(height: 14),
// //           Row(
// //             mainAxisAlignment: MainAxisAlignment.center,
// //             children: [
// //               if (_page > 0)
// //                 _CarouselBtn(
// //                   onTap: () => setState(() => _page--),
// //                   icon: Icons.chevron_left,
// //                 ),
// //               const SizedBox(width: 8),
// //               ...List.generate(
// //                 _maxPage + 1,
// //                 (i) => GestureDetector(
// //                   onTap: () => setState(() => _page = i),
// //                   child: AnimatedContainer(
// //                     duration: const Duration(milliseconds: 250),
// //                     margin: const EdgeInsets.symmetric(horizontal: 4),
// //                     width: i == _page ? 22 : 8,
// //                     height: 8,
// //                     decoration: BoxDecoration(
// //                       color: i == _page ? _hPurple : const Color(0xFFDDDDDD),
// //                       borderRadius: BorderRadius.circular(4),
// //                     ),
// //                   ),
// //                 ),
// //               ),
// //               const SizedBox(width: 8),
// //               if (_page < _maxPage)
// //                 _CarouselBtn(
// //                   onTap: () => setState(() => _page++),
// //                   icon: Icons.chevron_right,
// //                 ),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // ══════════════════════════════════════════════════════════════════════════════
// // // SKILL CARD
// // // ══════════════════════════════════════════════════════════════════════════════

// // class _SkillCard extends StatelessWidget {
// //   final _SkillItem skill;
// //   const _SkillCard({required this.skill});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       decoration: BoxDecoration(
// //         color: _hWhite,
// //         borderRadius: BorderRadius.circular(16),
// //         boxShadow: [
// //           BoxShadow(color: Colors.black.withOpacity(0.07), blurRadius: 16),
// //         ],
// //       ),
// //       child: Column(
// //         mainAxisSize: MainAxisSize.min,
// //         children: [
// //           Container(
// //             width: double.infinity,
// //             padding: const EdgeInsets.symmetric(vertical: 18),
// //             decoration: BoxDecoration(
// //               color: skill.color,
// //               borderRadius: const BorderRadius.vertical(
// //                 top: Radius.circular(16),
// //               ),
// //             ),
// //             child: Center(
// //               child: Container(
// //                 width: 48,
// //                 height: 48,
// //                 decoration: BoxDecoration(
// //                   color: _hWhite.withOpacity(0.2),
// //                   shape: BoxShape.circle,
// //                 ),
// //                 child: Icon(skill.icon, color: _hWhite, size: 22),
// //               ),
// //             ),
// //           ),
// //           Padding(
// //             padding: const EdgeInsets.all(12),
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               mainAxisSize: MainAxisSize.min,
// //               children: [
// //                 Text(
// //                   skill.title,
// //                   style: const TextStyle(
// //                     fontSize: 13,
// //                     fontWeight: FontWeight.w700,
// //                     color: _hPurple,
// //                   ),
// //                 ),
// //                 const SizedBox(height: 5),
// //                 Text(
// //                   skill.description,
// //                   maxLines: 3,
// //                   overflow: TextOverflow.ellipsis,
// //                   style: const TextStyle(
// //                     fontSize: 10,
// //                     color: _hGrey,
// //                     height: 1.5,
// //                   ),
// //                 ),
// //                 const SizedBox(height: 8),
// //                 Container(
// //                   padding: const EdgeInsets.symmetric(
// //                     horizontal: 8,
// //                     vertical: 3,
// //                   ),
// //                   decoration: BoxDecoration(
// //                     color: _hPurple.withOpacity(0.1),
// //                     borderRadius: BorderRadius.circular(20),
// //                   ),
// //                   child: Text(
// //                     skill.coursesCount,
// //                     style: const TextStyle(
// //                       fontSize: 10,
// //                       fontWeight: FontWeight.w600,
// //                       color: _hPurple,
// //                     ),
// //                   ),
// //                 ),
// //                 const SizedBox(height: 10),
// //                 GestureDetector(
// //                   onTap: () {
// //                     Navigator.push(
// //                       context,
// //                       MaterialPageRoute(
// //                         builder: (_) =>
// //                             BrowseScreen(initialCategory: skill.title),
// //                       ),
// //                     );
// //                   },
// //                   child: Container(
// //                     width: double.infinity,
// //                     padding: const EdgeInsets.symmetric(vertical: 9),
// //                     decoration: BoxDecoration(
// //                       color: skill.color,
// //                       borderRadius: BorderRadius.circular(6),
// //                     ),
// //                     child: const Text(
// //                       'Explore',
// //                       textAlign: TextAlign.center,
// //                       style: TextStyle(
// //                         color: _hWhite,
// //                         fontWeight: FontWeight.w600,
// //                         fontSize: 13,
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class _CarouselBtn extends StatelessWidget {
// //   final VoidCallback onTap;
// //   final IconData icon;
// //   const _CarouselBtn({required this.onTap, required this.icon});

// //   @override
// //   Widget build(BuildContext context) => GestureDetector(
// //     onTap: onTap,
// //     child: Container(
// //       width: 40,
// //       height: 40,
// //       decoration: BoxDecoration(
// //         color: _hWhite,
// //         shape: BoxShape.circle,
// //         border: Border.all(color: const Color(0xFFE0E0E0), width: 1.5),
// //         boxShadow: [
// //           BoxShadow(color: Colors.black.withOpacity(0.07), blurRadius: 8),
// //         ],
// //       ),
// //       child: Icon(icon, size: 20, color: _hPurple),
// //     ),
// //   );
// // }

// // // ══════════════════════════════════════════════════════════════════════════════
// // // SECTION 3 — AI ERA
// // // ══════════════════════════════════════════════════════════════════════════════

// // class _AIEraSection extends StatelessWidget {
// //   const _AIEraSection();

// //   static const _features = [
// //     'Master Cutting-Edge AI Technologies',
// //     'Pass the Qualifying Tests of IT Industry',
// //     'Target AI Mentors with a Brain',
// //     'Accelerate Your Career Climbs in Technology',
// //   ];

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       margin: const EdgeInsets.fromLTRB(12, 8, 12, 8),
// //       padding: const EdgeInsets.all(20),
// //       decoration: BoxDecoration(
// //         color: _hPurple,
// //         borderRadius: BorderRadius.circular(20),
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         mainAxisSize: MainAxisSize.min,
// //         children: [
// //           const Text(
// //             'Reward your industry with a Self-paced AI Master from iTechSkill',
// //             style: TextStyle(
// //               fontSize: 17,
// //               fontWeight: FontWeight.w700,
// //               color: _hWhite,
// //               height: 1.3,
// //             ),
// //           ),
// //           const SizedBox(height: 10),
// //           Text(
// //             "From iTechSkill very personal Pro Plan — you can take sensitively exclusive content, created by AI's industry leader!",
// //             style: TextStyle(
// //               fontSize: 13,
// //               color: _hWhite.withOpacity(0.9),
// //               height: 1.6,
// //             ),
// //           ),
// //           const SizedBox(height: 14),
// //           ..._features.map(
// //             (f) => Padding(
// //               padding: const EdgeInsets.only(bottom: 9),
// //               child: Row(
// //                 children: [
// //                   const Icon(
// //                     Icons.check_circle_outline,
// //                     color: _hYellow,
// //                     size: 16,
// //                   ),
// //                   const SizedBox(width: 10),
// //                   Expanded(
// //                     child: Text(
// //                       f,
// //                       style: const TextStyle(fontSize: 13, color: _hWhite),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ),
// //           const SizedBox(height: 16),
// //           GestureDetector(
// //             onTap: () {
// //               Navigator.push(
// //                 context,
// //                 MaterialPageRoute(builder: (_) => const PlansTab()),
// //               );
// //             },
// //             child: Container(
// //               padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 13),
// //               decoration: BoxDecoration(
// //                 gradient: const LinearGradient(
// //                   colors: [Color(0xFFF9F493), Color(0xFFFFDD57)],
// //                 ),
// //                 borderRadius: BorderRadius.circular(12),
// //                 boxShadow: [
// //                   BoxShadow(
// //                     color: _hYellow.withOpacity(0.3),
// //                     blurRadius: 12,
// //                     offset: const Offset(0, 4),
// //                   ),
// //                 ],
// //               ),
// //               child: const Text(
// //                 'Start Your Journey',
// //                 style: TextStyle(
// //                   fontSize: 14,
// //                   fontWeight: FontWeight.w700,
// //                   color: _hPurple,
// //                 ),
// //               ),
// //             ),
// //           ),
// //           const SizedBox(height: 12),
// //           RichText(
// //             text: TextSpan(
// //               text: 'Starting at ',
// //               style: TextStyle(fontSize: 13, color: _hWhite.withOpacity(0.9)),
// //               children: const [
// //                 TextSpan(
// //                   text: '\$9.00',
// //                   style: TextStyle(
// //                     fontSize: 22,
// //                     fontWeight: FontWeight.w700,
// //                     color: _hYellow,
// //                   ),
// //                 ),
// //                 TextSpan(text: '/month'),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // ══════════════════════════════════════════════════════════════════════════════
// // // SECTION 4 — FREE DEMO CLASSES
// // // ══════════════════════════════════════════════════════════════════════════════

// // class _DemoSection extends StatefulWidget {
// //   const _DemoSection();

// //   @override
// //   State<_DemoSection> createState() => _DemoSectionState();
// // }

// // class _DemoSectionState extends State<_DemoSection> {
// //   int _currentIndex = 0;

// //   void _nextVideo() {
// //     if (_currentIndex < _demoData.length - 1) setState(() => _currentIndex++);
// //   }

// //   void _previousVideo() {
// //     if (_currentIndex > 0) setState(() => _currentIndex--);
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.fromLTRB(12, 16, 12, 8),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         mainAxisSize: MainAxisSize.min,
// //         children: [
// //           Row(
// //             children: const [
// //               Icon(Icons.play_circle_filled, color: Colors.red, size: 24),
// //               SizedBox(width: 8),
// //               Text(
// //                 'Free Demo Classes',
// //                 style: TextStyle(
// //                   fontSize: 18,
// //                   fontWeight: FontWeight.bold,
// //                   color: Color(0xFF1A1A2E),
// //                 ),
// //               ),
// //             ],
// //           ),
// //           const SizedBox(height: 6),
// //           const Text(
// //             'No obligations involved — see for yourself what some of our courses are like!',
// //             style: TextStyle(fontSize: 12, color: _hGrey, height: 1.5),
// //           ),
// //           const SizedBox(height: 12),
// //           InkWell(
// //             onTap: () async {
// //               final Uri url = Uri.parse(
// //                 'https://www.youtube.com/@ArteAnalytics/playlists',
// //               );
// //               if (await canLaunchUrl(url))
// //                 await launchUrl(url, mode: LaunchMode.platformDefault);
// //             },
// //             child: Container(
// //               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
// //               decoration: BoxDecoration(
// //                 color: Colors.red,
// //                 borderRadius: BorderRadius.circular(20),
// //               ),
// //               child: const Row(
// //                 mainAxisSize: MainAxisSize.min,
// //                 children: [
// //                   Icon(Icons.play_circle_fill, color: _hWhite, size: 16),
// //                   SizedBox(width: 6),
// //                   Text(
// //                     'See All Free Demo Classes on YouTube',
// //                     style: TextStyle(
// //                       color: _hWhite,
// //                       fontSize: 12,
// //                       fontWeight: FontWeight.w600,
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ),
// //           const SizedBox(height: 16),
// //           Stack(
// //             children: [
// //               SizedBox(
// //                 width: double.infinity,
// //                 child: _DemoCard(demo: _demoData[_currentIndex]),
// //               ),
// //               Positioned(
// //                 left: 0,
// //                 top: 0,
// //                 bottom: 0,
// //                 child: Center(
// //                   child: GestureDetector(
// //                     onTap: _previousVideo,
// //                     child: Container(
// //                       width: 40,
// //                       height: 40,
// //                       decoration: BoxDecoration(
// //                         color: _hWhite.withOpacity(0.9),
// //                         shape: BoxShape.circle,
// //                         border: Border.all(color: _hPurple, width: 1.5),
// //                         boxShadow: [
// //                           BoxShadow(
// //                             color: Colors.black.withOpacity(0.1),
// //                             blurRadius: 8,
// //                             offset: const Offset(0, 2),
// //                           ),
// //                         ],
// //                       ),
// //                       child: const Icon(
// //                         Icons.chevron_left,
// //                         color: _hPurple,
// //                         size: 24,
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //               ),
// //               Positioned(
// //                 right: 0,
// //                 top: 0,
// //                 bottom: 0,
// //                 child: Center(
// //                   child: GestureDetector(
// //                     onTap: _nextVideo,
// //                     child: Container(
// //                       width: 40,
// //                       height: 40,
// //                       decoration: BoxDecoration(
// //                         color: _hWhite.withOpacity(0.9),
// //                         shape: BoxShape.circle,
// //                         border: Border.all(color: _hPurple, width: 1.5),
// //                         boxShadow: [
// //                           BoxShadow(
// //                             color: Colors.black.withOpacity(0.1),
// //                             blurRadius: 8,
// //                             offset: const Offset(0, 2),
// //                           ),
// //                         ],
// //                       ),
// //                       child: const Icon(
// //                         Icons.chevron_right,
// //                         color: _hPurple,
// //                         size: 24,
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //               ),
// //             ],
// //           ),
// //           const SizedBox(height: 12),
// //           Row(
// //             mainAxisAlignment: MainAxisAlignment.center,
// //             children: List.generate(_demoData.length, (index) {
// //               return GestureDetector(
// //                 onTap: () => setState(() => _currentIndex = index),
// //                 child: AnimatedContainer(
// //                   duration: const Duration(milliseconds: 300),
// //                   margin: const EdgeInsets.symmetric(horizontal: 4),
// //                   width: _currentIndex == index ? 24 : 8,
// //                   height: 8,
// //                   decoration: BoxDecoration(
// //                     color: _currentIndex == index
// //                         ? _hPurple
// //                         : _hGrey.withOpacity(0.5),
// //                     borderRadius: BorderRadius.circular(4),
// //                   ),
// //                 ),
// //               );
// //             }),
// //           ),
// //           const SizedBox(height: 8),
// //           Center(
// //             child: Text(
// //               '${_currentIndex + 1} / ${_demoData.length}',
// //               style: const TextStyle(
// //                 fontSize: 12,
// //                 color: _hGrey,
// //                 fontWeight: FontWeight.w500,
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class _DemoCard extends StatelessWidget {
// //   final _DemoItem demo;
// //   const _DemoCard({required this.demo});

// //   Future<void> _launch() async {
// //     final Uri url = Uri.parse(demo.videoUrl);
// //     if (await canLaunchUrl(url))
// //       await launchUrl(url, mode: LaunchMode.platformDefault);
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return InkWell(
// //       onTap: _launch,
// //       child: Container(
// //         width: double.infinity,
// //         decoration: BoxDecoration(
// //           color: _hWhite,
// //           borderRadius: BorderRadius.circular(10),
// //           border: Border.all(color: const Color(0xFFD1D7DC)),
// //           boxShadow: [
// //             BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 6),
// //           ],
// //         ),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             ClipRRect(
// //               borderRadius: const BorderRadius.vertical(
// //                 top: Radius.circular(10),
// //               ),
// //               child: Stack(
// //                 children: [
// //                   Image.network(
// //                     demo.thumbnail,
// //                     width: double.infinity,
// //                     height: 200,
// //                     fit: BoxFit.cover,
// //                     errorBuilder: (_, __, ___) => Container(
// //                       width: double.infinity,
// //                       height: 200,
// //                       color: _hPurple,
// //                       child: const Center(
// //                         child: Icon(
// //                           Icons.play_circle_outline,
// //                           color: _hWhite,
// //                           size: 50,
// //                         ),
// //                       ),
// //                     ),
// //                   ),
// //                   Positioned.fill(
// //                     child: Container(
// //                       color: Colors.black.withOpacity(0.22),
// //                       child: const Center(
// //                         child: Icon(Icons.play_arrow, color: _hWhite, size: 48),
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //             Padding(
// //               padding: const EdgeInsets.all(12),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 mainAxisSize: MainAxisSize.min,
// //                 children: [
// //                   Text(
// //                     demo.title,
// //                     maxLines: 2,
// //                     overflow: TextOverflow.ellipsis,
// //                     style: const TextStyle(
// //                       fontSize: 14,
// //                       fontWeight: FontWeight.bold,
// //                       color: Color(0xFF1C1D1F),
// //                       height: 1.4,
// //                     ),
// //                   ),
// //                   const SizedBox(height: 6),
// //                   Text(
// //                     demo.description,
// //                     maxLines: 2,
// //                     overflow: TextOverflow.ellipsis,
// //                     style: const TextStyle(
// //                       fontSize: 12,
// //                       color: _hGrey,
// //                       height: 1.4,
// //                     ),
// //                   ),
// //                   const SizedBox(height: 12),
// //                   InkWell(
// //                     onTap: _launch,
// //                     child: Container(
// //                       width: double.infinity,
// //                       padding: const EdgeInsets.symmetric(vertical: 10),
// //                       decoration: BoxDecoration(
// //                         color: _hPurple,
// //                         borderRadius: BorderRadius.circular(6),
// //                       ),
// //                       child: const Text(
// //                         'Watch Now',
// //                         textAlign: TextAlign.center,
// //                         style: TextStyle(
// //                           color: _hWhite,
// //                           fontSize: 13,
// //                           fontWeight: FontWeight.w600,
// //                         ),
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // class _TrustedSection extends StatelessWidget {
// //   const _TrustedSection();

// //   static const _companies = [
// //     {'name': 'EDUCATION', 'icon': Icons.menu_book},
// //     {'name': 'Enlighten', 'icon': Icons.lightbulb_outline},
// //     {'name': 'EDUCATON', 'icon': Icons.school},
// //     {'name': 'BrightMind\nAcademy', 'icon': Icons.psychology_outlined},
// //     {'name': 'SMART EDU', 'icon': Icons.auto_awesome_outlined},
// //   ];

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       margin: const EdgeInsets.fromLTRB(12, 8, 12, 8),
// //       padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
// //       decoration: BoxDecoration(
// //         color: const Color(0xFFF5EDB0),
// //         borderRadius: BorderRadius.circular(16),
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.center,
// //         children: [
// //           const Text(
// //             "Trusted by the Industry's Elite",
// //             textAlign: TextAlign.center,
// //             style: TextStyle(
// //               fontSize: 20,
// //               fontWeight: FontWeight.w800,
// //               fontStyle: FontStyle.italic,
// //               color: Color(0xFF22013A),
// //             ),
// //           ),
// //           const SizedBox(height: 8),
// //           const Text(
// //             'Join thousands of professionals and companies who have made iTechSkill their partner in corporate change.',
// //             textAlign: TextAlign.center,
// //             style: TextStyle(
// //               fontSize: 12,
// //               color: Color(0xFF555555),
// //               height: 1.6,
// //             ),
// //           ),
// //           const SizedBox(height: 20),
// //           Row(
// //             mainAxisAlignment: MainAxisAlignment.spaceAround,
// //             children: _companies
// //                 .map(
// //                   (c) => Column(
// //                     mainAxisSize: MainAxisSize.min,
// //                     children: [
// //                       Container(
// //                         width: 48,
// //                         height: 48,
// //                         decoration: BoxDecoration(
// //                           color: Colors.white.withOpacity(0.6),
// //                           shape: BoxShape.circle,
// //                         ),
// //                         child: Icon(
// //                           c['icon'] as IconData,
// //                           color: const Color(0xFF22013A),
// //                           size: 24,
// //                         ),
// //                       ),
// //                       const SizedBox(height: 6),
// //                       Text(
// //                         c['name'] as String,
// //                         textAlign: TextAlign.center,
// //                         style: const TextStyle(
// //                           fontSize: 9,
// //                           fontWeight: FontWeight.w600,
// //                           color: Color(0xFF22013A),
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                 )
// //                 .toList(),
// //           ),
// //           const SizedBox(height: 16),
// //           const Text(
// //             'Trusted by over multiple companies and hundreds of learners around the world',
// //             textAlign: TextAlign.center,
// //             style: TextStyle(
// //               fontSize: 11,
// //               fontWeight: FontWeight.w600,
// //               color: Color(0xFF22013A),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // ══════════════════════════════════════════════════════════════════════════════
// // // REVIEWS SECTION
// // // ══════════════════════════════════════════════════════════════════════════════

// // class _ReviewsSection extends StatefulWidget {
// //   const _ReviewsSection();

// //   @override
// //   State<_ReviewsSection> createState() => _ReviewsSectionState();
// // }

// // class _ReviewsSectionState extends State<_ReviewsSection> {
// //   int _currentIndex = 0;

// //   void _prev() {
// //     if (_currentIndex > 0) setState(() => _currentIndex--);
// //   }

// //   void _next() {
// //     if (_currentIndex < _reviewsData.length - 1)
// //       setState(() => _currentIndex++);
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       margin: const EdgeInsets.fromLTRB(12, 8, 12, 8),
// //       padding: const EdgeInsets.fromLTRB(16, 22, 16, 18),
// //       decoration: BoxDecoration(
// //         color: const Color(0xFFF8F9FF),
// //         borderRadius: BorderRadius.circular(16),
// //         border: Border.all(color: const Color(0xFFE8E8F0)),
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         mainAxisSize: MainAxisSize.min,
// //         children: [
// //           const Text(
// //             'What Our Learners Say',
// //             style: TextStyle(
// //               fontSize: 18,
// //               fontWeight: FontWeight.w800,
// //               color: Color(0xFF22013A),
// //             ),
// //           ),
// //           const SizedBox(height: 4),
// //           const Text(
// //             'Hear from professionals who transformed their careers with iTechSkill.',
// //             style: TextStyle(
// //               fontSize: 12,
// //               color: _hGrey,
// //               height: 1.5,
// //             ),
// //           ),
// //           const SizedBox(height: 16),
// //           AnimatedSwitcher(
// //             duration: const Duration(milliseconds: 350),
// //             transitionBuilder: (child, anim) => FadeTransition(
// //               opacity: anim,
// //               child: SlideTransition(
// //                 position: Tween<Offset>(
// //                   begin: const Offset(0.1, 0),
// //                   end: Offset.zero,
// //                 ).animate(anim),
// //                 child: child,
// //               ),
// //             ),
// //             child: _ReviewCard(
// //               key: ValueKey(_currentIndex),
// //               review: _reviewsData[_currentIndex],
// //             ),
// //           ),
// //           const SizedBox(height: 14),
// //           Row(
// //             mainAxisAlignment: MainAxisAlignment.center,
// //             children: [
// //               GestureDetector(
// //                 onTap: _prev,
// //                 child: Container(
// //                   width: 36,
// //                   height: 36,
// //                   decoration: BoxDecoration(
// //                     color: _currentIndex > 0 ? _hPurple : const Color(0xFFDDDDDD),
// //                     shape: BoxShape.circle,
// //                   ),
// //                   child: const Icon(Icons.chevron_left, color: _hWhite, size: 22),
// //                 ),
// //               ),
// //               const SizedBox(width: 12),
// //               ...List.generate(
// //                 _reviewsData.length,
// //                 (i) => GestureDetector(
// //                   onTap: () => setState(() => _currentIndex = i),
// //                   child: AnimatedContainer(
// //                     duration: const Duration(milliseconds: 250),
// //                     margin: const EdgeInsets.symmetric(horizontal: 4),
// //                     width: i == _currentIndex ? 22 : 8,
// //                     height: 8,
// //                     decoration: BoxDecoration(
// //                       color: i == _currentIndex
// //                           ? _hPurple
// //                           : const Color(0xFFCCCCCC),
// //                       borderRadius: BorderRadius.circular(4),
// //                     ),
// //                   ),
// //                 ),
// //               ),
// //               const SizedBox(width: 12),
// //               GestureDetector(
// //                 onTap: _next,
// //                 child: Container(
// //                   width: 36,
// //                   height: 36,
// //                   decoration: BoxDecoration(
// //                     color: _currentIndex < _reviewsData.length - 1
// //                         ? _hPurple
// //                         : const Color(0xFFDDDDDD),
// //                     shape: BoxShape.circle,
// //                   ),
// //                   child: const Icon(Icons.chevron_right, color: _hWhite, size: 22),
// //                 ),
// //               ),
// //             ],
// //           ),
// //           const SizedBox(height: 6),
// //           Center(
// //             child: Text(
// //               '${_currentIndex + 1} / ${_reviewsData.length}',
// //               style: const TextStyle(
// //                 fontSize: 11,
// //                 color: _hGrey,
// //                 fontWeight: FontWeight.w500,
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class _ReviewCard extends StatelessWidget {
// //   final _ReviewItem review;
// //   const _ReviewCard({required this.review, super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       width: double.infinity,
// //       padding: const EdgeInsets.all(16),
// //       decoration: BoxDecoration(
// //         color: _hWhite,
// //         borderRadius: BorderRadius.circular(12),
// //         border: Border.all(color: const Color(0xFFE8E8F0)),
// //         boxShadow: [
// //           BoxShadow(
// //             color: Colors.black.withOpacity(0.05),
// //             blurRadius: 12,
// //             offset: const Offset(0, 4),
// //           ),
// //         ],
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         mainAxisSize: MainAxisSize.min,
// //         children: [
// //           const Text(
// //             '\u201C\u201C',
// //             style: TextStyle(
// //               fontSize: 32,
// //               fontWeight: FontWeight.w900,
// //               color: Color(0xFF22013A),
// //               height: 0.8,
// //             ),
// //           ),
// //           const SizedBox(height: 10),
// //           Text(
// //             review.review,
// //             style: const TextStyle(
// //               fontSize: 13,
// //               color: Color(0xFF333333),
// //               height: 1.6,
// //             ),
// //           ),
// //           const SizedBox(height: 16),
// //           Row(
// //             children: [
// //               CircleAvatar(
// //                 radius: 20,
// //                 backgroundColor: _hPurple,
// //                 child: Text(
// //                   review.initials,
// //                   style: const TextStyle(
// //                     color: _hWhite,
// //                     fontSize: 12,
// //                     fontWeight: FontWeight.w700,
// //                   ),
// //                 ),
// //               ),
// //               const SizedBox(width: 12),
// //               Expanded(
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     Text(
// //                       review.name,
// //                       style: const TextStyle(
// //                         fontSize: 13,
// //                         fontWeight: FontWeight.w700,
// //                         color: Color(0xFF22013A),
// //                       ),
// //                     ),
// //                     const SizedBox(height: 2),
// //                     Text(
// //                       review.role,
// //                       style: const TextStyle(
// //                         fontSize: 11,
// //                         color: _hGrey,
// //                         height: 1.4,
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // ══════════════════════════════════════════════════════════════════════════════
// // // SECTION 5 — CERTIFICATIONS
// // // ══════════════════════════════════════════════════════════════════════════════

// // class _CertSection extends StatelessWidget {
// //   const _CertSection();

// //   static const _certs = [
// //     {'name': 'Microsoft', 'sub': 'Cloud, Networking, Cybersecurity'},
// //     {'name': 'AWS', 'sub': 'Cloud, AI, Coding, Networking'},
// //     {'name': 'PMI', 'sub': 'Project & Program Management'},
// //   ];

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       margin: const EdgeInsets.fromLTRB(12, 8, 12, 8),
// //       padding: const EdgeInsets.all(18),
// //       decoration: BoxDecoration(
// //         gradient: const LinearGradient(
// //           begin: Alignment.centerLeft,
// //           end: Alignment.centerRight,
// //           colors: [Color(0xFF2A043B), Color(0xFF868528)],
// //           stops: [0.2, 1.0],
// //         ),
// //         borderRadius: BorderRadius.circular(12),
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         mainAxisSize: MainAxisSize.min,
// //         children: [
// //           const Text(
// //             'Get certified and advance your career',
// //             style: TextStyle(
// //               fontSize: 16,
// //               fontWeight: FontWeight.bold,
// //               color: _hWhite,
// //             ),
// //           ),
// //           const SizedBox(height: 6),
// //           Text(
// //             'Perform well in certifications with expert training, in-depth practice tests, and special deals on certification vouchers.',
// //             style: TextStyle(
// //               fontSize: 12,
// //               color: _hWhite.withOpacity(0.88),
// //               height: 1.5,
// //             ),
// //           ),
// //           const SizedBox(height: 16),
// //           Row(
// //             children: _certs
// //                 .map(
// //                   (c) => Expanded(
// //                     child: Container(
// //                       margin: const EdgeInsets.symmetric(horizontal: 4),
// //                       padding: const EdgeInsets.all(12),
// //                       decoration: BoxDecoration(
// //                         color: _hWhite,
// //                         borderRadius: BorderRadius.circular(10),
// //                       ),
// //                       child: Column(
// //                         mainAxisSize: MainAxisSize.min,
// //                         children: [
// //                           Text(
// //                             c['name']!,
// //                             style: const TextStyle(
// //                               fontWeight: FontWeight.bold,
// //                               fontSize: 13,
// //                               color: Color(0xFF3D1A6E),
// //                             ),
// //                           ),
// //                           const SizedBox(height: 4),
// //                           Text(
// //                             c['sub']!,
// //                             textAlign: TextAlign.center,
// //                             style: const TextStyle(
// //                               fontSize: 9,
// //                               color: Colors.grey,
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                   ),
// //                 )
// //                 .toList(),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // ══════════════════════════════════════════════════════════════════════════════
// // // SECTION 6 — TRENDS REPORT
// // // ══════════════════════════════════════════════════════════════════════════════

// // class _TrendsSection extends StatelessWidget {
// //   const _TrendsSection();

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         mainAxisSize: MainAxisSize.min,
// //         children: [
// //           const Text(
// //             'Get Global Learning & Skills Trends Report 2026',
// //             style: TextStyle(
// //               fontSize: 19,
// //               fontWeight: FontWeight.w700,
// //               color: Color(0xFF1C1D1F),
// //               height: 1.25,
// //             ),
// //           ),
// //           const SizedBox(height: 10),
// //           const Text(
// //             'If you or your company are in need of assistance with change and AI transformation, you will find a guide in our annual report.',
// //             style: TextStyle(fontSize: 13, color: _hGrey, height: 1.6),
// //           ),
// //           const SizedBox(height: 14),
// //           GestureDetector(
// //             onTap: () async {
// //               final Uri url = Uri.parse(
// //                 'https://www.youtube.com/@ArteAnalytics/playlists',
// //               );
// //               if (await canLaunchUrl(url))
// //                 await launchUrl(url, mode: LaunchMode.platformDefault);
// //             },
// //             child: Container(
// //               padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
// //               decoration: BoxDecoration(
// //                 color: const Color(0xFF2A043B),
// //                 borderRadius: BorderRadius.circular(4),
// //               ),
// //               child: const Text(
// //                 'Download now →',
// //                 style: TextStyle(
// //                   color: _hWhite,
// //                   fontWeight: FontWeight.w600,
// //                   fontSize: 14,
// //                 ),
// //               ),
// //             ),
// //           ),
// //           const SizedBox(height: 14),
// //           Container(
// //             width: double.infinity,
// //             height: 150,
// //             decoration: BoxDecoration(
// //               gradient: const LinearGradient(
// //                 colors: [Color(0xFF2A043B), Color(0xFF7C1ABD)],
// //               ),
// //               borderRadius: BorderRadius.circular(8),
// //             ),
// //             child: const Center(
// //               child: Column(
// //                 mainAxisSize: MainAxisSize.min,
// //                 children: [
// //                   Icon(Icons.description_outlined, color: _hWhite, size: 36),
// //                   SizedBox(height: 8),
// //                   Text(
// //                     '2026 Global Learning & Skills\nTrends Report',
// //                     textAlign: TextAlign.center,
// //                     style: TextStyle(
// //                       color: _hWhite,
// //                       fontWeight: FontWeight.w600,
// //                       fontSize: 14,
// //                       height: 1.4,
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // ══════════════════════════════════════════════════════════════════════════════
// // // SECTION 7 — POPULAR SKILLS SECTION (FIXED WITH COURSE DETAIL NAVIGATION)
// // // ══════════════════════════════════════════════════════════════════════════════

// // class _PopularSkillsSection extends StatelessWidget {
// //   const _PopularSkillsSection();

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       margin: const EdgeInsets.fromLTRB(12, 8, 12, 8),
// //       padding: const EdgeInsets.fromLTRB(16, 22, 16, 22),
// //       decoration: BoxDecoration(
// //         color: const Color(0xFFE6ECF0),
// //         borderRadius: BorderRadius.circular(12),
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         mainAxisSize: MainAxisSize.min,
// //         children: [
// //           const Text(
// //             'Popular Skills',
// //             style: TextStyle(
// //               fontSize: 20,
// //               fontWeight: FontWeight.w600,
// //               color: _hPurple,
// //             ),
// //           ),
// //           const SizedBox(height: 14),
// //           const Text(
// //             'ChatGPT is a top skill',
// //             style: TextStyle(
// //               fontSize: 17,
// //               fontWeight: FontWeight.w600,
// //               color: Color(0xFF868528),
// //             ),
// //           ),
// //           const SizedBox(height: 5),
// //           GestureDetector(
// //             onTap: () {
// //               // Navigate to ChatGPT course detail
// //               _navigateToCourseDetail(context, 'ChatGPT Mastery Course', 'chatgpt-mastery-course');
// //             },
// //             child: const Text(
// //               'See ChatGPT courses ›',
// //               style: TextStyle(
// //                 fontSize: 13,
// //                 fontWeight: FontWeight.w600,
// //                 color: _hPurple,
// //               ),
// //             ),
// //           ),
// //           const SizedBox(height: 3),
// //           const Text(
// //             '5,462,840 learners',
// //             style: TextStyle(fontSize: 12, color: _hGrey),
// //           ),
// //           const SizedBox(height: 14),
// //           GestureDetector(
// //             onTap: () {
// //               Navigator.push(
// //                 context,
// //                 MaterialPageRoute(builder: (_) => const CategoriesScreen()),
// //               );
// //             },
// //             child: Container(
// //               padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
// //               decoration: BoxDecoration(
// //                 color: _hWhite,
// //                 borderRadius: BorderRadius.circular(4),
// //                 border: Border.all(color: _hPurple),
// //               ),
// //               child: const Text(
// //                 'Show all trending skills ⤴',
// //                 style: TextStyle(
// //                   fontSize: 13,
// //                   fontWeight: FontWeight.w700,
// //                   color: _hPurple,
// //                 ),
// //               ),
// //             ),
// //           ),
// //           const SizedBox(height: 22),
// //           ...List.generate((_popularSkillsData.length / 2).ceil(), (row) {
// //             final left = _popularSkillsData[row * 2];
// //             final right = row * 2 + 1 < _popularSkillsData.length
// //                 ? _popularSkillsData[row * 2 + 1]
// //                 : null;
// //             return Padding(
// //               padding: const EdgeInsets.only(bottom: 22),
// //               child: Row(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Expanded(child: _SkillCol(data: left)),
// //                   const SizedBox(width: 16),
// //                   Expanded(
// //                     child: right != null
// //                         ? _SkillCol(data: right)
// //                         : const SizedBox(),
// //                   ),
// //                 ],
// //               ),
// //             );
// //           }),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class _SkillCol extends StatelessWidget {
// //   final Map<String, dynamic> data;
// //   const _SkillCol({required this.data});

// //   @override
// //   Widget build(BuildContext context) {
// //     final skills = data['skills'] as List<Map<String, dynamic>>;
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       mainAxisSize: MainAxisSize.min,
// //       children: [
// //         Text(
// //           data['title'] as String,
// //           style: const TextStyle(
// //             fontSize: 15,
// //             fontWeight: FontWeight.w600,
// //             color: Color(0xFF868528),
// //           ),
// //         ),
// //         const SizedBox(height: 10),
// //         ...skills.map(
// //           (s) => Padding(
// //             padding: const EdgeInsets.only(bottom: 12),
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 GestureDetector(
// //                   onTap: () {
// //                     // Navigate to course detail screen with the slug
// //                     final slug = s['slug'] as String;
// //                     final courseName = s['name'] as String;
// //                     _navigateToCourseDetail(context, courseName, slug);
// //                   },
// //                   child: Text(
// //                     '${s['name']} ›',
// //                     style: const TextStyle(
// //                       fontSize: 13,
// //                       fontWeight: FontWeight.w700,
// //                       color: _hPurple,
// //                     ),
// //                   ),
// //                 ),
// //                 const SizedBox(height: 2),
// //                 Text(
// //                   s['learners']!,
// //                   style: const TextStyle(fontSize: 11, color: _hGrey),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }

// // // Helper function to navigate to course detail
// // // void _navigateToCourseDetail(BuildContext context, String courseName, String slug) {
// // //   Navigator.push(
// // //     context,
// // //     MaterialPageRoute(
// // //       builder: (_) => CourseDetailScreen(
// // //         slug: slug,
// // //       ),
// // //     ),
// // //   );
// // // }

// // // ══════════════════════════════════════════════════════════════════════════════
// // // DEMOS SCREEN
// // // ══════════════════════════════════════════════════════════════════════════════

// // class _DemosScreen extends StatefulWidget {
// //   const _DemosScreen();

// //   @override
// //   State<_DemosScreen> createState() => _DemosScreenState();
// // }

// // class _DemosScreenState extends State<_DemosScreen> {
// //   int _currentIndex = 0;

// //   void _next() {
// //     if (_currentIndex < _demoData.length - 1) setState(() => _currentIndex++);
// //   }

// //   void _prev() {
// //     if (_currentIndex > 0) setState(() => _currentIndex--);
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: const Color(0xFFF5F5F5),
// //       appBar: AppBar(
// //         backgroundColor: const Color(0xFF22013A),
// //         foregroundColor: Colors.white,
// //         elevation: 0,
// //         title: const Text(
// //           'Free Demo Classes',
// //           style: TextStyle(
// //             fontStyle: FontStyle.italic,
// //             fontWeight: FontWeight.w700,
// //             fontSize: 18,
// //           ),
// //         ),
// //       ),
// //       body: SingleChildScrollView(
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             const Text(
// //               'No obligations involved — see for yourself what some of our courses are like!',
// //               style: TextStyle(fontSize: 13, color: _hGrey, height: 1.5),
// //             ),
// //             const SizedBox(height: 12),
// //             InkWell(
// //               onTap: () async {
// //                 final Uri url = Uri.parse(
// //                   'https://www.youtube.com/@ArteAnalytics/playlists',
// //                 );
// //                 if (await canLaunchUrl(url))
// //                   await launchUrl(url, mode: LaunchMode.platformDefault);
// //               },
// //               child: Container(
// //                 padding: const EdgeInsets.symmetric(
// //                   horizontal: 16,
// //                   vertical: 10,
// //                 ),
// //                 decoration: BoxDecoration(
// //                   color: Colors.red,
// //                   borderRadius: BorderRadius.circular(20),
// //                 ),
// //                 child: const Row(
// //                   mainAxisSize: MainAxisSize.min,
// //                   children: [
// //                     Icon(Icons.play_circle_fill, color: _hWhite, size: 16),
// //                     SizedBox(width: 6),
// //                     Text(
// //                       'See All Free Demo Classes on YouTube',
// //                       style: TextStyle(
// //                         color: _hWhite,
// //                         fontSize: 12,
// //                         fontWeight: FontWeight.w600,
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //             const SizedBox(height: 20),
// //             Stack(
// //               children: [
// //                 _DemoCard(demo: _demoData[_currentIndex]),
// //                 Positioned(
// //                   left: 0,
// //                   top: 0,
// //                   bottom: 0,
// //                   child: Center(
// //                     child: GestureDetector(
// //                       onTap: _prev,
// //                       child: Container(
// //                         width: 40,
// //                         height: 40,
// //                         decoration: BoxDecoration(
// //                           color: _hWhite.withOpacity(0.9),
// //                           shape: BoxShape.circle,
// //                           border: Border.all(color: _hPurple, width: 1.5),
// //                           boxShadow: [
// //                             BoxShadow(
// //                               color: Colors.black.withOpacity(0.1),
// //                               blurRadius: 8,
// //                               offset: const Offset(0, 2),
// //                             ),
// //                           ],
// //                         ),
// //                         child: const Icon(
// //                           Icons.chevron_left,
// //                           color: _hPurple,
// //                           size: 24,
// //                         ),
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //                 Positioned(
// //                   right: 0,
// //                   top: 0,
// //                   bottom: 0,
// //                   child: Center(
// //                     child: GestureDetector(
// //                       onTap: _next,
// //                       child: Container(
// //                         width: 40,
// //                         height: 40,
// //                         decoration: BoxDecoration(
// //                           color: _hWhite.withOpacity(0.9),
// //                           shape: BoxShape.circle,
// //                           border: Border.all(color: _hPurple, width: 1.5),
// //                           boxShadow: [
// //                             BoxShadow(
// //                               color: Colors.black.withOpacity(0.1),
// //                               blurRadius: 8,
// //                               offset: const Offset(0, 2),
// //                             ),
// //                           ],
// //                         ),
// //                         child: const Icon(
// //                           Icons.chevron_right,
// //                           color: _hPurple,
// //                           size: 24,
// //                         ),
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //             const SizedBox(height: 12),
// //             Row(
// //               mainAxisAlignment: MainAxisAlignment.center,
// //               children: List.generate(_demoData.length, (i) {
// //                 return GestureDetector(
// //                   onTap: () => setState(() => _currentIndex = i),
// //                   child: AnimatedContainer(
// //                     duration: const Duration(milliseconds: 300),
// //                     margin: const EdgeInsets.symmetric(horizontal: 4),
// //                     width: _currentIndex == i ? 24 : 8,
// //                     height: 8,
// //                     decoration: BoxDecoration(
// //                       color: _currentIndex == i
// //                           ? _hPurple
// //                           : _hGrey.withOpacity(0.5),
// //                       borderRadius: BorderRadius.circular(4),
// //                     ),
// //                   ),
// //                 );
// //               }),
// //             ),
// //             const SizedBox(height: 8),
// //             Center(
// //               child: Text(
// //                 '${_currentIndex + 1} / ${_demoData.length}',
// //                 style: const TextStyle(
// //                   fontSize: 12,
// //                   color: _hGrey,
// //                   fontWeight: FontWeight.w500,
// //                 ),
// //               ),
// //             ),
// //             const SizedBox(height: 24),
// //             const Text(
// //               'All Demo Videos',
// //               style: TextStyle(
// //                 fontSize: 16,
// //                 fontWeight: FontWeight.w700,
// //                 color: Color(0xFF1A1A2E),
// //               ),
// //             ),
// //             const SizedBox(height: 12),
// //             ...List.generate(_demoData.length, (i) {
// //               final d = _demoData[i];
// //               return GestureDetector(
// //                 onTap: () => setState(() => _currentIndex = i),
// //                 child: Container(
// //                   margin: const EdgeInsets.only(bottom: 10),
// //                   padding: const EdgeInsets.all(10),
// //                   decoration: BoxDecoration(
// //                     color: _currentIndex == i
// //                         ? _hPurple.withOpacity(0.07)
// //                         : _hWhite,
// //                     borderRadius: BorderRadius.circular(10),
// //                     border: Border.all(
// //                       color: _currentIndex == i
// //                           ? _hPurple.withOpacity(0.3)
// //                           : const Color(0xFFE0E0E0),
// //                     ),
// //                     boxShadow: [
// //                       BoxShadow(
// //                         color: Colors.black.withOpacity(0.04),
// //                         blurRadius: 4,
// //                       ),
// //                     ],
// //                   ),
// //                   child: Row(
// //                     children: [
// //                       ClipRRect(
// //                         borderRadius: BorderRadius.circular(8),
// //                         child: Image.network(
// //                           d.thumbnail,
// //                           width: 80,
// //                           height: 54,
// //                           fit: BoxFit.cover,
// //                           errorBuilder: (_, __, ___) => Container(
// //                             width: 80,
// //                             height: 54,
// //                             color: _hPurple,
// //                             child: const Icon(
// //                               Icons.play_circle_outline,
// //                               color: _hWhite,
// //                               size: 24,
// //                             ),
// //                           ),
// //                         ),
// //                       ),
// //                       const SizedBox(width: 12),
// //                       Expanded(
// //                         child: Column(
// //                           crossAxisAlignment: CrossAxisAlignment.start,
// //                           children: [
// //                             Text(
// //                               d.title,
// //                               maxLines: 2,
// //                               overflow: TextOverflow.ellipsis,
// //                               style: TextStyle(
// //                                 fontSize: 13,
// //                                 fontWeight: FontWeight.w700,
// //                                 color: _currentIndex == i
// //                                     ? _hPurple
// //                                     : const Color(0xFF1C1D1F),
// //                                 height: 1.3,
// //                               ),
// //                             ),
// //                             const SizedBox(height: 4),
// //                             Text(
// //                               d.description,
// //                               maxLines: 1,
// //                               overflow: TextOverflow.ellipsis,
// //                               style: const TextStyle(
// //                                 fontSize: 11,
// //                                 color: _hGrey,
// //                               ),
// //                             ),
// //                           ],
// //                         ),
// //                       ),
// //                       const SizedBox(width: 8),
// //                       Icon(
// //                         Icons.play_circle_fill,
// //                         color: _currentIndex == i
// //                             ? _hPurple
// //                             : Colors.grey.shade400,
// //                         size: 28,
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //               );
// //             }),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // ══════════════════════════════════════════════════════════════════════════════
// // // MENU TAB
// // // ══════════════════════════════════════════════════════════════════════════════

// // class MenuTab extends StatelessWidget {
// //   const MenuTab({Key? key}) : super(key: key);

// //   @override
// //   Widget build(BuildContext context) {
// //     final List<Map<String, dynamic>> items = [
// //       {
// //         'icon': Icons.play_lesson,
// //         'title': 'Courses',
// //         'sub': 'All available courses',
// //         'color': 0xFF3D1A6E,
// //       },
// //       {
// //         'icon': Icons.school,
// //         'title': 'Diplomas',
// //         'sub': 'Professional diploma programs',
// //         'color': 0xFF1a237e,
// //       },
// //       {
// //         'icon': Icons.verified,
// //         'title': 'Certifications',
// //         'sub': 'Microsoft, AWS, PMI',
// //         'color': 0xFF1b5e20,
// //       },
// //       {
// //         'icon': Icons.video_library,
// //         'title': 'Trending Videos',
// //         'sub': 'Free demo classes',
// //         'color': 0xFFb71c1c,
// //       },
// //       {
// //         'icon': Icons.local_offer,
// //         'title': 'Pricing',
// //         'sub': 'Starting at \$9/month',
// //         'color': 0xFF880e4f,
// //       },
// //       {
// //         'icon': Icons.work,
// //         'title': 'Get a Dream Job',
// //         'sub': 'Career placement support',
// //         'color': 0xFF1565C0,
// //       },
// //       {
// //         'icon': Icons.category,
// //         'title': 'Categories',
// //         'sub': 'Browse all course categories',
// //         'color': 0xFF5E1B8B,
// //       },
// //       {
// //         'icon': Icons.play_circle_fill,
// //         'title': 'Demo Classes',
// //         'sub': 'Watch free demo videos',
// //         'color': 0xFFB71C1C,
// //       },
// //     ];

// //     return Scaffold(
// //       backgroundColor: const Color.fromARGB(101, 190, 187, 186),
// //       appBar: AppBar(
// //         backgroundColor: const Color(0xFF2D1B4E),
// //         automaticallyImplyLeading: false,
// //         title: const Text(
// //           'Menu',
// //           style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
// //         ),
// //         elevation: 0,
// //       ),
// //       body: Padding(
// //         padding: const EdgeInsets.all(12),
// //         child: GridView.builder(
// //           gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
// //             crossAxisCount: 2,
// //             crossAxisSpacing: 12,
// //             mainAxisSpacing: 12,
// //             childAspectRatio: 1.1,
// //           ),
// //           itemCount: items.length,
// //           itemBuilder: (_, i) {
// //             final title = items[i]['title'].toString();
// //             final color = Color(items[i]['color'] as int);
// //             return GestureDetector(
// //               onTap: () => _navigateMenu(context, title),
// //               child: Container(
// //                 decoration: BoxDecoration(
// //                   color: Colors.white,
// //                   borderRadius: BorderRadius.circular(12),
// //                   border: Border.all(color: Colors.grey.shade200),
// //                   boxShadow: const [
// //                     BoxShadow(
// //                       color: Colors.black12,
// //                       blurRadius: 4,
// //                       offset: Offset(0, 2),
// //                     ),
// //                   ],
// //                 ),
// //                 child: Column(
// //                   mainAxisAlignment: MainAxisAlignment.center,
// //                   children: [
// //                     CircleAvatar(
// //                       radius: 28,
// //                       backgroundColor: color.withOpacity(0.1),
// //                       child: Icon(
// //                         items[i]['icon'] as IconData,
// //                         color: color,
// //                         size: 28,
// //                       ),
// //                     ),
// //                     const SizedBox(height: 10),
// //                     Text(
// //                       title,
// //                       style: const TextStyle(
// //                         fontWeight: FontWeight.bold,
// //                         fontSize: 14,
// //                       ),
// //                     ),
// //                     const SizedBox(height: 4),
// //                     Padding(
// //                       padding: const EdgeInsets.symmetric(horizontal: 8),
// //                       child: Text(
// //                         items[i]['sub'].toString(),
// //                         style: const TextStyle(
// //                           fontSize: 11,
// //                           color: Colors.grey,
// //                         ),
// //                         textAlign: TextAlign.center,
// //                         maxLines: 2,
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             );
// //           },
// //         ),
// //       ),
// //     );
// //   }

// //   void _navigateMenu(BuildContext context, String title) {
// //     switch (title) {
// //       case 'Courses':
// //         Navigator.push(
// //           context,
// //           MaterialPageRoute(builder: (_) => const CoursesScreen()),
// //         );
// //         break;
// //       case 'Diplomas':
// //         Navigator.push(
// //           context,
// //           MaterialPageRoute(builder: (_) => const DiplomasScreen()),
// //         );
// //         break;
// //       case 'Certifications':
// //         Navigator.push(
// //           context,
// //           MaterialPageRoute(builder: (_) => const CertificationScreen()),
// //         );
// //         break;
// //       case 'Trending Videos':
// //         Navigator.push(
// //           context,
// //           MaterialPageRoute(builder: (_) => const trending.TrendingCourses()),
// //         );
// //         break;
// //       case 'Pricing':
// //         Navigator.push(
// //           context,
// //           MaterialPageRoute(builder: (_) => const PlansTab()),
// //         );
// //         break;
// //       case 'Get a Dream Job':
// //         Navigator.push(
// //           context,
// //           MaterialPageRoute(builder: (_) => const CareersScreen()),
// //         );
// //         break;
// //       case 'Categories':
// //         Navigator.push(
// //           context,
// //           MaterialPageRoute(builder: (_) => const CategoriesScreen()),
// //         );
// //         break;
// //       case 'Demo Classes':
// //         Navigator.push(
// //           context,
// //           MaterialPageRoute(builder: (_) => const _DemosScreen()),
// //         );
// //         break;
// //       default:
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           SnackBar(
// //             content: Text('🚧 $title screen coming soon!'),
// //             backgroundColor: const Color(0xFF3D1A5B),
// //             behavior: SnackBarBehavior.floating,
// //           ),
// //         );
// //     }
// //   }
// // }

// // // ══════════════════════════════════════════════════════════════════════════════
// // // PLANS TAB
// // // ══════════════════════════════════════════════════════════════════════════════

// // class PlansTab extends StatelessWidget {
// //   const PlansTab({Key? key}) : super(key: key);

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       appBar: AppBar(
// //         backgroundColor: const Color(0xFF2D1B4E),
// //         title: const Text(
// //           'Pricing Plans',
// //           style: TextStyle(
// //             color: Colors.white,
// //             fontWeight: FontWeight.w700,
// //             fontSize: 18,
// //           ),
// //         ),
// //         centerTitle: false,
// //         elevation: 0,
// //         iconTheme: const IconThemeData(color: Colors.white),
// //         leading: IconButton(
// //           icon: const Icon(Icons.arrow_back, color: Colors.white),
// //           onPressed: () => Navigator.pop(context),
// //         ),
// //       ),
// //       body: const FeeStructure(),
// //     );
// //   }
// // }

// // // ══════════════════════════════════════════════════════════════════════════════
// // // ACCOUNT TAB
// // // ══════════════════════════════════════════════════════════════════════════════

// // class AccountTab extends StatefulWidget {
// //   const AccountTab({Key? key}) : super(key: key);

// //   @override
// //   _AccountTabState createState() => _AccountTabState();
// // }

// // class _AccountTabState extends State<AccountTab> {
// //   bool _isLoggedIn = false;
// //   bool _isLoading = true;
// //   String _userName = '';
// //   String _userEmail = '';

// //   @override
// //   void initState() {
// //     super.initState();
// //     _checkLogin();
// //   }

// //   @override
// //   void didChangeDependencies() {
// //     super.didChangeDependencies();
// //     _checkLogin();
// //   }

// //   Future<void> _checkLogin() async {
// //     try {
// //       final String? token = await ApiService.getToken();
// //       final Map<String, dynamic>? userData = await ApiService.getUserData();
// //       if (mounted) {
// //         setState(() {
// //           _isLoggedIn = token != null && token.isNotEmpty;
// //           _userName =
// //               userData?['name']?.toString() ??
// //               userData?['fullName']?.toString() ??
// //               '';
// //           _userEmail = userData?['email']?.toString() ?? '';
// //           _isLoading = false;
// //         });
// //       }
// //     } catch (e) {
// //       if (mounted) {
// //         setState(() {
// //           _isLoggedIn = false;
// //           _isLoading = false;
// //         });
// //       }
// //     }
// //   }

// //   void _openDashboard() {
// //     Navigator.push(
// //       context,
// //       MaterialPageRoute(
// //         builder: (_) =>
// //             DashboardScreen(userEmail: _userEmail, userName: _userName),
// //       ),
// //     ).then((_) {
// //       _checkLogin();
// //     });
// //   }

// //   Future<void> _logout() async {
// //     await ApiService.clearUserData();
// //     if (mounted) {
// //       setState(() {
// //         _isLoggedIn = false;
// //         _userName = '';
// //         _userEmail = '';
// //       });
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     if (_isLoading) {
// //       return const Scaffold(
// //         body: Center(
// //           child: CircularProgressIndicator(color: Color(0xFF3D1A6E)),
// //         ),
// //       );
// //     }

// //     return Scaffold(
// //       appBar: AppBar(
// //         backgroundColor: const Color(0xFF2D1B4E),
// //         title: const Text('My Account', style: TextStyle(color: Colors.white)),
// //         actions: [
// //           if (_isLoggedIn)
// //             IconButton(
// //               icon: const Icon(Icons.logout, color: Colors.white),
// //               tooltip: 'Logout',
// //               onPressed: _logout,
// //             ),
// //         ],
// //       ),
// //       body: SingleChildScrollView(
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             if (_isLoggedIn) _buildLoggedInProfile(),
// //             if (!_isLoggedIn) _buildSignInSection(),
// //             const SizedBox(height: 24),
// //             _buildLearningReminders(),
// //             const SizedBox(height: 24),
// //             _buildSectionHeader(
// //               icon: Icons.help_outline,
// //               title: 'Help & Support',
// //               color: const Color(0xFF2D1B4E),
// //             ),
// //             const SizedBox(height: 12),
// //             _buildHelpSupport(),
// //             const SizedBox(height: 24),
// //             _buildSectionHeader(
// //               icon: Icons.info_outline,
// //               title: 'About iTechSkill',
// //               color: const Color(0xFF6B3F2A),
// //             ),
// //             const SizedBox(height: 12),
// //             _buildAboutSection(),
// //             const SizedBox(height: 30),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildLoggedInProfile() {
// //     return GestureDetector(
// //       onTap: _openDashboard,
// //       child: Container(
// //         width: double.infinity,
// //         padding: const EdgeInsets.all(16),
// //         decoration: BoxDecoration(
// //           gradient: const LinearGradient(
// //             colors: [Color(0xFF3D1A6E), Color(0xFF6B3F2A)],
// //             begin: Alignment.centerLeft,
// //             end: Alignment.centerRight,
// //           ),
// //           borderRadius: BorderRadius.circular(12),
// //         ),
// //         child: Row(
// //           children: [
// //             const CircleAvatar(
// //               radius: 28,
// //               backgroundColor: Colors.white24,
// //               child: Icon(Icons.person, color: Colors.white, size: 32),
// //             ),
// //             const SizedBox(width: 12),
// //             Expanded(
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Text(
// //                     _userName.isEmpty ? 'Student' : _userName,
// //                     style: const TextStyle(
// //                       color: Colors.white,
// //                       fontSize: 16,
// //                       fontWeight: FontWeight.bold,
// //                     ),
// //                   ),
// //                   Text(
// //                     _userEmail.isEmpty ? 'iTechSkill Student' : _userEmail,
// //                     style: const TextStyle(color: Colors.white70, fontSize: 12),
// //                     overflow: TextOverflow.ellipsis,
// //                   ),
// //                   const SizedBox(height: 6),
// //                   Container(
// //                     padding: const EdgeInsets.symmetric(
// //                       horizontal: 10,
// //                       vertical: 3,
// //                     ),
// //                     decoration: BoxDecoration(
// //                       color: Colors.white.withOpacity(0.2),
// //                       borderRadius: BorderRadius.circular(20),
// //                     ),
// //                     child: const Row(
// //                       mainAxisSize: MainAxisSize.min,
// //                       children: [
// //                         Text(
// //                           'View Dashboard',
// //                           style: TextStyle(
// //                             color: Colors.white,
// //                             fontSize: 11,
// //                             fontWeight: FontWeight.w500,
// //                           ),
// //                         ),
// //                         SizedBox(width: 4),
// //                         Icon(
// //                           Icons.arrow_forward_ios,
// //                           color: Colors.white,
// //                           size: 10,
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //             const Icon(Icons.chevron_right, color: Colors.white70, size: 24),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildSignInSection() {
// //     return Container(
// //       width: double.infinity,
// //       padding: const EdgeInsets.all(20),
// //       decoration: BoxDecoration(
// //         gradient: const LinearGradient(
// //           colors: [Color(0xFF3D1A6E), Color(0xFF6B3F2A)],
// //           begin: Alignment.centerLeft,
// //           end: Alignment.centerRight,
// //         ),
// //         borderRadius: BorderRadius.circular(12),
// //       ),
// //       child: Column(
// //         children: [
// //           const Icon(Icons.account_circle, size: 60, color: Colors.white),
// //           const SizedBox(height: 12),
// //           const Text(
// //             'Welcome to iTechSkill',
// //             style: TextStyle(
// //               color: Colors.white,
// //               fontSize: 18,
// //               fontWeight: FontWeight.bold,
// //             ),
// //           ),
// //           const SizedBox(height: 8),
// //           const Text(
// //             'Sign in to access your courses and track your progress',
// //             textAlign: TextAlign.center,
// //             style: TextStyle(color: Colors.white70, fontSize: 14),
// //           ),
// //           const SizedBox(height: 20),
// //           ElevatedButton(
// //             onPressed: () => Navigator.push(
// //               context,
// //               MaterialPageRoute(builder: (_) => const LoginScreen()),
// //             ).then((_) => _checkLogin()),
// //             style: ElevatedButton.styleFrom(
// //               backgroundColor: Colors.white,
// //               foregroundColor: const Color(0xFF3D1A6E),
// //               padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
// //               shape: RoundedRectangleBorder(
// //                 borderRadius: BorderRadius.circular(8),
// //               ),
// //             ),
// //             child: const Text(
// //               'Sign In',
// //               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildSectionHeader({
// //     required IconData icon,
// //     required String title,
// //     required Color color,
// //   }) {
// //     return Row(
// //       children: [
// //         Container(
// //           padding: const EdgeInsets.all(8),
// //           decoration: BoxDecoration(
// //             color: color.withOpacity(0.1),
// //             borderRadius: BorderRadius.circular(10),
// //           ),
// //           child: Icon(icon, color: color, size: 24),
// //         ),
// //         const SizedBox(width: 12),
// //         Text(
// //           title,
// //           style: TextStyle(
// //             fontSize: 18,
// //             fontWeight: FontWeight.bold,
// //             color: color,
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   Widget _buildLearningReminders() {
// //     return Container(
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(12),
// //         border: Border.all(color: Colors.grey.shade200),
// //       ),
// //       child: InkWell(
// //         onTap: () => Navigator.push(
// //           context,
// //           MaterialPageRoute(builder: (_) => LearningRemindersScreen()),
// //         ),
// //         borderRadius: BorderRadius.circular(12),
// //         child: Padding(
// //           padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
// //           child: Row(
// //             children: [
// //               Container(
// //                 padding: const EdgeInsets.all(8),
// //                 decoration: BoxDecoration(
// //                   color: const Color(0xFF3D1A6E).withOpacity(0.1),
// //                   borderRadius: BorderRadius.circular(10),
// //                 ),
// //                 child: const Icon(
// //                   Icons.notifications_active,
// //                   color: Color(0xFF3D1A6E),
// //                   size: 24,
// //                 ),
// //               ),
// //               const SizedBox(width: 16),
// //               Expanded(
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     const Text(
// //                       'Learning Reminders',
// //                       style: TextStyle(
// //                         fontWeight: FontWeight.w600,
// //                         fontSize: 16,
// //                         color: Color(0xFF1A1A1A),
// //                       ),
// //                     ),
// //                     const SizedBox(height: 4),
// //                     Text(
// //                       'Set up notifications to stay on track',
// //                       style: TextStyle(fontSize: 13, color: Colors.grey[600]),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //               const Icon(Icons.chevron_right, color: Colors.grey, size: 24),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildHelpSupport() {
// //     return Container(
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(12),
// //         border: Border.all(color: Colors.grey.shade200),
// //       ),
// //       child: Column(
// //         children: [
// //           _supportTile(
// //             icon: Icons.help_center,
// //             title: 'Frequently Asked Questions',
// //             subtitle: 'Find answers to common questions',
// //             onTap: () => Navigator.push(
// //               context,
// //               MaterialPageRoute(builder: (_) => const FaqScreen()),
// //             ),
// //           ),
// //           const Divider(height: 1),
// //           _supportTile(
// //             icon: Icons.support_agent,
// //             title: 'Help Center',
// //             subtitle: 'Browse help topics and get support',
// //             onTap: () => Navigator.push(
// //               context,
// //               MaterialPageRoute(builder: (_) => const HelpCenterScreen()),
// //             ),
// //           ),
// //           const Divider(height: 1),
// //           _supportTile(
// //             icon: Icons.share,
// //             title: 'Share the App',
// //             subtitle: 'Invite friends to join iTechSkill',
// //             onTap: _shareApp,
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _supportTile({
// //     required IconData icon,
// //     required String title,
// //     required String subtitle,
// //     required VoidCallback onTap,
// //   }) {
// //     return ListTile(
// //       leading: Container(
// //         padding: const EdgeInsets.all(8),
// //         decoration: BoxDecoration(
// //           color: const Color(0xFF2D1B4E).withOpacity(0.1),
// //           borderRadius: BorderRadius.circular(10),
// //         ),
// //         child: Icon(icon, color: const Color(0xFF2D1B4E), size: 20),
// //       ),
// //       title: Text(
// //         title,
// //         style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
// //       ),
// //       subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
// //       trailing: const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
// //       onTap: onTap,
// //     );
// //   }

// //   Widget _buildAboutSection() {
// //     return Container(
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(12),
// //         border: Border.all(color: Colors.grey.shade200),
// //       ),
// //       child: Column(
// //         children: [
// //           _aboutTile(
// //             icon: Icons.info,
// //             title: 'About iTechSkill',
// //             subtitle: 'Learn more about our mission',
// //             onTap: () => Navigator.push(
// //               context,
// //               MaterialPageRoute(builder: (_) => const AboutUsScreen()),
// //             ),
// //           ),
// //           const Divider(height: 1),
// //           _aboutTile(
// //             icon: Icons.privacy_tip,
// //             title: 'Privacy Policy',
// //             subtitle: 'How we protect your data',
// //             onTap: () => Navigator.push(
// //               context,
// //               MaterialPageRoute(builder: (_) => const PrivacyScreen()),
// //             ),
// //           ),
// //           const Divider(height: 1),
// //           _aboutTile(
// //             icon: Icons.description,
// //             title: 'Terms of Service',
// //             subtitle: 'Read our terms and conditions',
// //             onTap: () => Navigator.push(
// //               context,
// //               MaterialPageRoute(builder: (_) => const TermsPage()),
// //             ),
// //           ),
// //           const Divider(height: 1),
// //           _aboutTile(
// //             icon: Icons.share,
// //             title: 'Other Social Apps',
// //             subtitle: 'Connect with us on social media',
// //             onTap: _showSocialApps,
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _aboutTile({
// //     required IconData icon,
// //     required String title,
// //     required String subtitle,
// //     required VoidCallback onTap,
// //   }) {
// //     return ListTile(
// //       leading: Container(
// //         padding: const EdgeInsets.all(8),
// //         decoration: BoxDecoration(
// //           color: const Color(0xFF6B3F2A).withOpacity(0.1),
// //           borderRadius: BorderRadius.circular(10),
// //         ),
// //         child: Icon(icon, color: const Color(0xFF6B3F2A), size: 20),
// //       ),
// //       title: Text(
// //         title,
// //         style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
// //       ),
// //       subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
// //       trailing: const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
// //       onTap: onTap,
// //     );
// //   }

// //   void _showSocialApps() {
// //     final List<Map<String, dynamic>> socialApps = [
// //       {
// //         'icon': FontAwesomeIcons.facebook,
// //         'name': 'Facebook',
// //         'color': const Color(0xFF1877F2),
// //         'url': 'https://www.facebook.com/profile.php?id=61586540587111',
// //       },
// //       {
// //         'icon': FontAwesomeIcons.instagram,
// //         'name': 'Instagram',
// //         'color': const Color(0xFFE1306C),
// //         'url': 'https://www.instagram.com/itech_skill/',
// //       },
// //       {
// //         'icon': FontAwesomeIcons.linkedin,
// //         'name': 'LinkedIn',
// //         'color': const Color(0xFF0A66C2),
// //         'url': 'https://www.linkedin.com/company/itechskill',
// //       },
// //       {
// //         'icon': FontAwesomeIcons.youtube,
// //         'name': 'YouTube',
// //         'color': const Color(0xFFFF0000),
// //         'url': 'https://www.youtube.com/@itechskill-6',
// //       },
// //       {
// //         'icon': FontAwesomeIcons.pinterest,
// //         'name': 'Pinterest',
// //         'color': const Color(0xFFE60023),
// //         'url': 'https://www.pinterest.com/your-pinterest-page',
// //       },
// //       {
// //         'icon': FontAwesomeIcons.tiktok,
// //         'name': 'TikTok',
// //         'color': const Color(0xFF000000),
// //         'url': 'https://www.tiktok.com/@itechskill',
// //       },
// //     ];

// //     showModalBottomSheet(
// //       context: context,
// //       isScrollControlled: true,
// //       shape: const RoundedRectangleBorder(
// //         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
// //       ),
// //       builder: (context) {
// //         return SafeArea(
// //           child: Padding(
// //             padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
// //             child: Column(
// //               mainAxisSize: MainAxisSize.min,
// //               children: [
// //                 Container(
// //                   width: 40,
// //                   height: 4,
// //                   decoration: BoxDecoration(
// //                     color: Colors.grey.shade300,
// //                     borderRadius: BorderRadius.circular(2),
// //                   ),
// //                 ),
// //                 const SizedBox(height: 14),
// //                 const Text(
// //                   'Connect With Us',
// //                   style: TextStyle(
// //                     fontSize: 18,
// //                     fontWeight: FontWeight.bold,
// //                     color: Color(0xFF2D1B4E),
// //                   ),
// //                 ),
// //                 const SizedBox(height: 8),
// //                 Text(
// //                   'Follow us on social media for updates',
// //                   style: TextStyle(fontSize: 12, color: Colors.grey[600]),
// //                 ),
// //                 const SizedBox(height: 24),
// //                 GridView.builder(
// //                   shrinkWrap: true,
// //                   physics: const NeverScrollableScrollPhysics(),
// //                   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
// //                     crossAxisCount: 3,
// //                     childAspectRatio: 0.9,
// //                     crossAxisSpacing: 16,
// //                     mainAxisSpacing: 16,
// //                   ),
// //                   itemCount: socialApps.length,
// //                   itemBuilder: (context, index) {
// //                     final app = socialApps[index];
// //                     return _buildSocialAppIcon(
// //                       icon: app['icon'] as IconData,
// //                       name: app['name'] as String,
// //                       color: app['color'] as Color,
// //                       url: app['url'] as String,
// //                     );
// //                   },
// //                 ),
// //                 const SizedBox(height: 20),
// //               ],
// //             ),
// //           ),
// //         );
// //       },
// //     );
// //   }

// //   Widget _buildSocialAppIcon({
// //     required IconData icon,
// //     required String name,
// //     required Color color,
// //     required String url,
// //   }) {
// //     return GestureDetector(
// //       onTap: () async {
// //         Navigator.pop(context);
// //         final Uri uri = Uri.parse(url);
// //         if (await canLaunchUrl(uri)) {
// //           await launchUrl(uri, mode: LaunchMode.externalApplication);
// //         } else {
// //           if (mounted) {
// //             ScaffoldMessenger.of(context).showSnackBar(
// //               SnackBar(
// //                 content: Text('Could not open $name'),
// //                 backgroundColor: Colors.red,
// //               ),
// //             );
// //           }
// //         }
// //       },
// //       child: Column(
// //         mainAxisSize: MainAxisSize.min,
// //         children: [
// //           Container(
// //             width: 60,
// //             height: 60,
// //             decoration: BoxDecoration(
// //               color: Colors.white,
// //               shape: BoxShape.circle,
// //               border: Border.all(color: color.withOpacity(0.3), width: 1.5),
// //             ),
// //             child: Icon(icon, color: color, size: 28),
// //           ),
// //           const SizedBox(height: 8),
// //           Text(
// //             name,
// //             style: const TextStyle(
// //               fontSize: 11,
// //               fontWeight: FontWeight.w500,
// //               color: Color(0xFF1A1A1A),
// //             ),
// //             textAlign: TextAlign.center,
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   void _shareApp() {
// //     const String shareText =
// //         'Join me on iTechSkill — the best platform for learning tech skills!\nhttps://itechskill.com';
// //     try {
// //       Share.share(shareText);
// //     } catch (e) {
// //       if (mounted) {
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           const SnackBar(
// //             content: Text('Could not share the app. Please try again.'),
// //             backgroundColor: Colors.red,
// //           ),
// //         );
// //       }
// //     }
// //   }
// // }



// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:itechskill_app/screens/aboutus_screen.dart';
// import 'package:itechskill_app/screens/browser_screen.dart';
// import 'package:itechskill_app/screens/careers_screen.dart';
// import 'package:itechskill_app/screens/categories_screen.dart';
// import 'package:itechskill_app/screens/certification_screen.dart';
// import 'package:itechskill_app/screens/diploma_screen.dart';
// import 'package:itechskill_app/screens/contact_us.dart';
// import 'package:itechskill_app/screens/faq_screen.dart';
// import 'package:itechskill_app/screens/helpcenter_screen.dart';
// import 'package:itechskill_app/screens/learning_reminder_screen.dart';
// import 'package:itechskill_app/screens/privacy_screen.dart';
// import 'package:itechskill_app/screens/terms_screen.dart';
// import 'package:itechskill_app/services/api_service.dart';
// import 'package:itechskill_app/screens/loginscreen.dart';
// import 'package:itechskill_app/screens/courses_screen.dart';
// import 'package:itechskill_app/widgets/plan_price.dart';
// import 'package:itechskill_app/widgets/trending_courses.dart' as trending;
// import 'package:url_launcher/url_launcher.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:share_plus/share_plus.dart';
// import 'package:itechskill_app/screens/dashboard_screen.dart';
// import 'package:itechskill_app/screens/course_detail_screen.dart';

// // ══════════════════════════════════════════════════════════════════════════════
// // GUEST SCREEN
// // ══════════════════════════════════════════════════════════════════════════════

// class GuestScreen extends StatefulWidget {
//   @override
//   _GuestScreenState createState() => _GuestScreenState();
// }

// class _GuestScreenState extends State<GuestScreen> {
//   int _currentIndex = 0;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: IndexedStack(
//         index: _currentIndex,
//         children: [
//           const HomeTab(),
//           const MenuTab(),
//           const _SearchScreen(),
//           const AccountTab(),
//         ],
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _currentIndex,
//         onTap: (i) => setState(() => _currentIndex = i),
//         selectedItemColor: Colors.white,
//          unselectedItemColor: Colors.white54,
//         backgroundColor: const Color(0xFF22013A),
//         type: BottomNavigationBarType.fixed,
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
//           BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'Menu'),
//           BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
//           BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Account'),
//         ],
//       ),
//     );
//   }
// }

// // ══════════════════════════════════════════════════════════════════════════════
// // CUSTOM SEARCH SCREEN
// // ══════════════════════════════════════════════════════════════════════════════

// class _SearchScreen extends StatelessWidget {
//   const _SearchScreen();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF2D1B4E),
//         automaticallyImplyLeading: false,
//         title: const Text(
//           'Search Courses',
//           style: TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//             fontSize: 18,
//           ),
//         ),
//         centerTitle: false,
//         elevation: 0,
//       ),
//       body: const BrowseScreen(initialCategory: 'All'),
//     );
//   }
// }

// // ══════════════════════════════════════════════════════════════════════════════
// // THEME CONSTANTS
// // ══════════════════════════════════════════════════════════════════════════════

// const _hPurple = Color(0xFF22013A);
// const _hPurpleMid = Color(0xFF4A0870);
// const _hDarkPurple = Color(0xFF2D1B4E);
// const _hGold = Color(0xFF8E5203);
// const _hYellow = Color(0xFFF9F493);
// const _hGrey = Color(0xFF6A6F73);
// const _hWhite = Colors.white;

// // ══════════════════════════════════════════════════════════════════════════════
// // HERO SLIDE DATA
// // ══════════════════════════════════════════════════════════════════════════════

// class _HeroSlide {
//   final String badge, title, subtitle, cta, floatTag;
//   const _HeroSlide({
//     required this.badge,
//     required this.title,
//     required this.subtitle,
//     required this.cta,
//     required this.floatTag,
//   });
// }

// const _heroSlides = [
//   _HeroSlide(
//     badge: '🎓 Industry-Led Training',
//     title: 'Master data analysis in your own way',
//     subtitle:
//         'Learn from leading figures in the industry — turn your career around! Start at the starter stage and culminate at the ultimate expert level.',
//     cta: 'Explore Courses',
//     floatTag: '⭐ 4.9 Rated Instructors',
//   ),
//   _HeroSlide(
//     badge: '📜 1-Year Diploma Program',
//     title: 'Earn a Professional Diploma in 12 Months',
//     subtitle:
//         'Our 1-Year Diploma covers Data Science, AI, Web Development & more — with live mentorship, real projects, and a globally recognized certificate.',
//     cta: 'View Diploma Programs',
//     floatTag: '🏅 Globally Recognized',
//   ),
//   _HeroSlide(
//     badge: '👥 Group Discount Available',
//     title: 'Learn Together, Save Together',
//     subtitle:
//         'Enroll your team or friends and unlock exclusive group discounts of up to 30%. Perfect for corporate training, universities, and study groups.',
//     cta: 'Get Group Pricing',
//     floatTag: '💰 Up to 30% Off',
//   ),
// ];

// // ══════════════════════════════════════════════════════════════════════════════
// // SKILLS DATA
// // ══════════════════════════════════════════════════════════════════════════════

// class _SkillItem {
//   final String title, description, coursesCount;
//   final IconData icon;
//   final Color color;
//   const _SkillItem({
//     required this.title,
//     required this.description,
//     required this.coursesCount,
//     required this.icon,
//     required this.color,
//   });
// }

// const _skillsData = [
//   _SkillItem(
//     title: 'AI Generation',
//     description:
//         'Get to grips with cutting-edge AI tools like ChatGPT and DALL-E, build your own AI models from scratch.',
//     coursesCount: '12+ courses',
//     icon: Icons.smart_toy_outlined,
//     color: _hPurple,
//   ),
//   _SkillItem(
//     title: 'Data Science',
//     description:
//         'Become an expert in machine learning, statistical analysis, and predictive modeling.',
//     coursesCount: '18+ courses',
//     icon: Icons.bar_chart,
//     color: _hPurple,
//   ),
//   _SkillItem(
//     title: 'SEO Optimization',
//     description:
//         'Become a master at on-page, off-page, and technical SEO. Master keyword research.',
//     coursesCount: '8+ courses',
//     icon: Icons.search,
//     color: _hPurple,
//   ),
//   _SkillItem(
//     title: 'Digital Marketing',
//     description:
//         'Learn SEO, social media marketing, and digital advertising strategies.',
//     coursesCount: '9+ courses',
//     icon: Icons.trending_up,
//     color: _hGold,
//   ),
//   _SkillItem(
//     title: 'Data Analytics',
//     description: 'Study data analysis, machine learning and visualization.',
//     coursesCount: '15+ courses',
//     icon: Icons.analytics_outlined,
//     color: _hPurple,
//   ),
//   _SkillItem(
//     title: 'Web Development',
//     description:
//         'Full stack development using the latest frameworks. Build responsive websites.',
//     coursesCount: '10+ courses',
//     icon: Icons.laptop_outlined,
//     color: _hGold,
//   ),
//   _SkillItem(
//     title: 'Cloud Computing',
//     description:
//         'Master the cloud and get skilled in Amazon AWS! Study deployment and management.',
//     coursesCount: '7+ courses',
//     icon: Icons.cloud_outlined,
//     color: _hPurple,
//   ),
//   _SkillItem(
//     title: 'Database Management',
//     description:
//         'SQL, NoSQL, data modeling and administration. Essential skills for backend developers.',
//     coursesCount: '5+ courses',
//     icon: Icons.storage_outlined,
//     color: _hGold,
//   ),
//   _SkillItem(
//     title: 'Mobile App Dev',
//     description:
//         'Build native and cross-platform mobile apps for iOS and Android.',
//     coursesCount: '6+ courses',
//     icon: Icons.phone_android_outlined,
//     color: _hPurple,
//   ),
//   _SkillItem(
//     title: 'IT Certifications',
//     description:
//         'Get qualified in Amazon Web Services, Google Cloud, Cisco and more.',
//     coursesCount: '8+ certifications',
//     icon: Icons.card_membership_outlined,
//     color: _hGold,
//   ),
// ];

// // ══════════════════════════════════════════════════════════════════════════════
// // DEMO DATA
// // ══════════════════════════════════════════════════════════════════════════════

// class _DemoItem {
//   final String title, description, thumbnail, videoUrl;
//   const _DemoItem({
//     required this.title,
//     required this.description,
//     required this.thumbnail,
//     required this.videoUrl,
//   });
// }

// const _demoData = [
//   _DemoItem(
//     title: 'AI Artificial Intelligence',
//     description:
//         'Get the fundamentals of AI and how this field is being transformed',
//     thumbnail: 'https://i.ytimg.com/vi/oTnR5x2KME0/hqdefault.jpg',
//     videoUrl: 'https://youtu.be/oTnR5x2KME0',
//   ),
//   _DemoItem(
//     title: 'Data Science and Engineering',
//     description:
//         "Start out on a data scientist's journey with this full introductory course.",
//     thumbnail: 'https://i.ytimg.com/vi/e3LZNYqsJ_Q/hqdefault.jpg',
//     videoUrl: 'https://youtu.be/e3LZNYqsJ_Q',
//   ),
//   _DemoItem(
//     title: 'Web Development',
//     description:
//         'Build responsive web sites from scratch using modern technology',
//     thumbnail: 'https://i.ytimg.com/vi/nSRCJGvRJ-o/hqdefault.jpg',
//     videoUrl: 'https://youtu.be/nSRCJGvRJ-o',
//   ),
//   _DemoItem(
//     title: 'Graphic Designing',
//     description:
//         'The principles of graphic design and tools to make exquisite creations.',
//     thumbnail: 'https://i.ytimg.com/vi/h7CTU2NxJ6A/hqdefault.jpg',
//     videoUrl: 'https://youtu.be/h7CTU2NxJ6A',
//   ),
//   _DemoItem(
//     title: 'Digital Marketing',
//     description:
//         "Learn online marketing strategies that you don't want to miss out on.",
//     thumbnail: 'https://i.ytimg.com/vi/QGdYlqEc0s8/hqdefault.jpg',
//     videoUrl: 'https://youtu.be/QGdYlqEc0s8',
//   ),
//   _DemoItem(
//     title: 'Search Engine Optimization',
//     description:
//         "Use SEO techniques to raise your website's search engine rankings.",
//     thumbnail: 'https://i.ytimg.com/vi/vTJXbtQ9odY/hqdefault.jpg',
//     videoUrl: 'https://youtu.be/vTJXbtQ9odY',
//   ),
// ];

// // ══════════════════════════════════════════════════════════════════════════════
// //  POPULAR SKILLS DATA (UPDATED WITH COURSE SLUGS)
// // ══════════════════════════════════════════════════════════════════════════════

// const _popularSkillsData = [
//   {
//     'title': 'AI',
//     'skills': [
//       {'name': 'ChatGPT', 'learners': '5,462,840 learners', 'slug': 'chatgpt-mastery-course'},
//       {'name': 'Prompt Engineering', 'learners': '3,210,500 learners', 'slug': 'prompt-engineering-essentials'},
//       {'name': 'AI Agents', 'learners': '1,890,320 learners', 'slug': 'ai-agents-development'},
//     ],
//   },
//   {
//     'title': 'Data Science',
//     'skills': [
//       {'name': 'Python', 'learners': '50,176,801 learners', 'slug': 'python-for-data-science'},
//       {'name': 'Machine Learning', 'learners': '12,340,210 learners', 'slug': 'machine-learning-fundamentals'},
//       {'name': 'Data Analysis', 'learners': '7,654,320 learners', 'slug': 'data-analysis-with-python'},
//     ],
//   },
//   {
//     'title': 'Development',
//     'skills': [
//       {'name': 'Web Development', 'learners': '14,475,692 learners', 'slug': 'full-stack-web-development'},
//       {'name': 'Mobile App Dev', 'learners': '8,338,020 learners', 'slug': 'mobile-app-development'},
//       {'name': 'Software Dev', 'learners': '50,176,801 learners', 'slug': 'software-development-bootcamp'},
//     ],
//   },
//   {
//     'title': 'Design',
//     'skills': [
//       {'name': 'Graphic Design', 'learners': '4,687,243 learners', 'slug': 'graphic-design-masterclass'},
//       {'name': 'UX Design', 'learners': '2,150,373 learners', 'slug': 'ux-design-fundamentals'},
//       {'name': 'Blender', 'learners': '3,108,331 learners', 'slug': 'blender-3d-modeling'},
//     ],
//   },
// ];

// // ══════════════════════════════════════════════════════════════════════════════
// // REVIEWS DATA
// // ══════════════════════════════════════════════════════════════════════════════

// class _ReviewItem {
//   final String review, name, role, initials;
//   const _ReviewItem({
//     required this.review,
//     required this.name,
//     required this.role,
//     required this.initials,
//   });
// }

// const _reviewsData = [
//   _ReviewItem(
//     review:
//         'iTechSkill was rated in our 2025 graduate survey as one of the most comprehensive and practical online learning platforms for mastering AI, Data Science, and emerging technologies in general.',
//     name: 'iTechSkill Alumni',
//     role: '45,320 responses collected',
//     initials: 'IA',
//   ),
//   _ReviewItem(
//     review:
//         'iTechSkill has revolutionized my career path completely. After finishing the AI Mastery course, I got a machine learning job with a 60% raise. The projects were the game-changers for me!',
//     name: 'Sarah Zulfiqar',
//     role: 'Senior ML Engineer at Microsoft',
//     initials: 'SZ',
//   ),
//   _ReviewItem(
//     review:
//         'The practical learning and updated syllabus at iTechSkill have prepared me ideally for my current position. The trainers are practical experts, not mere lecturers. The best return on investment in education that I have ever had.',
//     name: 'Jamshaid Ali',
//     role: 'Cloud Solutions Architect at Amazon Web Services',
//     initials: 'JA',
//   ),
//   _ReviewItem(
//     review:
//         'Through iTechSkill, we were able to fill the gap between innovative technology and necessary soft skills. The tool has played a pivotal role in speeding up our digital transformation journey.',
//     name: 'Bakhtawar Waraich',
//     role: 'Head of Learning & Development, North America at Deloitte Digital',
//     initials: 'BW',
//   ),
// ];

// // ══════════════════════════════════════════════════════════════════════════════
// // HOME TAB
// // ══════════════════════════════════════════════════════════════════════════════

// class HomeTab extends StatefulWidget {
//   const HomeTab({Key? key}) : super(key: key);

//   @override
//   State<HomeTab> createState() => _HomeTabState();
// }

// class _HomeTabState extends State<HomeTab> {
//   Widget _notifTile(String emoji, String title, String body, String time) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 6),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(emoji, style: const TextStyle(fontSize: 20)),
//           const SizedBox(width: 10),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     fontSize: 13,
//                     fontWeight: FontWeight.w700,
//                     color: Color(0xFF22013A),
//                   ),
//                 ),
//                 const SizedBox(height: 2),
//                 Text(
//                   body,
//                   style: const TextStyle(fontSize: 11, color: Colors.grey),
//                 ),
//                 const SizedBox(height: 2),
//                 Text(
//                   time,
//                   style: const TextStyle(
//                     fontSize: 10,
//                     color: Color(0xFF9B8DB0),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   PreferredSizeWidget _buildAppBar() {
//     return AppBar(
//       backgroundColor: _hDarkPurple,
//       automaticallyImplyLeading: false,
//       title: Row(
//         children: [
//           Container(
//             width: 32,
//             height: 32,
//             decoration: BoxDecoration(
//               color: _hWhite,
//               borderRadius: BorderRadius.circular(6),
//             ),
//             child: const Center(
//               child: Text(
//                 'iTS',
//                 style: TextStyle(
//                   color: Color(0xFF3D1A6E),
//                   fontSize: 10,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(width: 8),
//           const Text(
//             'iTechSkill',
//             style: TextStyle(
//               color: _hWhite,
//               fontWeight: FontWeight.bold,
//               fontSize: 18,
//             ),
//           ),
//         ],
//       ),
//       actions: [
//         IconButton(
//           icon: const Icon(Icons.headset_mic_outlined, color: _hWhite),
//           tooltip: 'Contact Us',
//           onPressed: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (_) => ContactScreen()),
//             );
//           },
//         ),
//         IconButton(
//           icon: const Icon(Icons.notifications_none, color: _hWhite),
//           onPressed: () {
//             showDialog(
//               context: context,
//               builder: (context) => Dialog(
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 insetPadding: const EdgeInsets.symmetric(
//                   horizontal: 20,
//                   vertical: 40,
//                 ),
//                 child: ConstrainedBox(
//                   constraints: BoxConstraints(
//                     maxHeight: MediaQuery.of(context).size.height * 0.55,
//                   ),
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
//                         child: Row(
//                           children: const [
//                             Icon(
//                               Icons.notifications,
//                               color: Color(0xFF4B0082),
//                               size: 22,
//                             ),
//                             SizedBox(width: 8),
//                             Text(
//                               'Notifications',
//                               style: TextStyle(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.bold,
//                                 color: Color(0xFF22013A),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       const Divider(height: 1),
//                       Flexible(
//                         child: SingleChildScrollView(
//                           padding: const EdgeInsets.symmetric(horizontal: 20),
//                           child: Column(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               _notifTile(
//                                 '🎉',
//                                 'Welcome to iTechSkill!',
//                                 'Start exploring our courses today.',
//                                 '2 min ago',
//                               ),
//                               const Divider(),
//                               _notifTile(
//                                 '📚',
//                                 'New Course Available',
//                                 'AI Engineer Agentic Track is now live!',
//                                 '1 hour ago',
//                               ),
//                               const Divider(),
//                               _notifTile(
//                                 '💰',
//                                 'Special Offer!',
//                                 'Get 50% off on all courses this week.',
//                                 '3 hours ago',
//                               ),
//                               const Divider(),
//                               _notifTile(
//                                 '🏆',
//                                 'Course Completed',
//                                 'You earned a certificate!',
//                                 'Yesterday',
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                       const Divider(height: 1),
//                       TextButton(
//                         onPressed: () => Navigator.pop(context),
//                         child: const Text(
//                           'Close',
//                           style: TextStyle(
//                             color: Color(0xFF4B0082),
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ],
//       bottom: PreferredSize(
//         preferredSize: const Size.fromHeight(48),
//         child: Container(
//           color: _hDarkPurple,
//           padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
//           child: TextField(
//             decoration: InputDecoration(
//               hintText: 'Search Anything...',
//               hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
//               prefixIcon: const Icon(
//                 Icons.search,
//                 size: 18,
//                 color: Colors.grey,
//               ),
//               filled: true,
//               fillColor: _hWhite,
//               contentPadding: const EdgeInsets.symmetric(vertical: 0),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(24),
//                 borderSide: BorderSide.none,
//               ),
//             ),
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => const BrowseScreen(initialCategory: 'All')),
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: _hWhite,
//       appBar: _buildAppBar(),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             const _HeroSlider(),
//             const _SkillsSection(),
//             const _AIEraSection(),
//             const _DemoSection(),
//             const _TrustedSection(),
//             const _ReviewsSection(),
//             const _CertSection(),
//             const _TrendsSection(),
//             const _PopularSkillsSection(), // FIXED: Now uses corrected navigation
//             const SizedBox(height: 40),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ══════════════════════════════════════════════════════════════════════════════
// // SECTION 1 — HERO SLIDER
// // ══════════════════════════════════════════════════════════════════════════════

// class _HeroSlider extends StatefulWidget {
//   const _HeroSlider();
//   @override
//   State<_HeroSlider> createState() => _HeroSliderState();
// }

// class _HeroSliderState extends State<_HeroSlider> {
//   int _i = 0;
//   Timer? _t;

//   @override
//   void initState() {
//     super.initState();
//     _t = Timer.periodic(
//       const Duration(seconds: 3),
//       (_) => setState(() => _i = (_i + 1) % _heroSlides.length),
//     );
//   }

//   @override
//   void dispose() {
//     _t?.cancel();
//     super.dispose();
//   }

//   void _go(int i) => setState(() => _i = i);

//   @override
//   Widget build(BuildContext context) {
//     final s = _heroSlides[_i];
//     return Container(
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [Color(0xFF2A043B), Color(0xFF4A0870), Color(0xFF868528)],
//           stops: [0.0, 0.5, 1.0],
//         ),
//       ),
//       child: Stack(
//         children: [
//           Positioned(
//             top: -70,
//             right: -50,
//             child: Container(
//               width: 240,
//               height: 240,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 border: Border.all(color: _hYellow.withOpacity(0.15), width: 2),
//               ),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.fromLTRB(16, 20, 16, 56),
//             child: AnimatedSwitcher(
//               duration: const Duration(milliseconds: 480),
//               transitionBuilder: (child, anim) => SlideTransition(
//                 position: Tween<Offset>(
//                   begin: const Offset(-0.25, 0),
//                   end: Offset.zero,
//                 ).animate(anim),
//                 child: FadeTransition(opacity: anim, child: child),
//               ),
//               child: _HeroCard(slide: s, key: ValueKey(_i)),
//             ),
//           ),
//           Positioned(
//             left: 0,
//             bottom: 60,
//             child: Center(
//               child: _HArrow(
//                 onTap: () =>
//                     _go((_i - 1 + _heroSlides.length) % _heroSlides.length),
//                 icon: Icons.chevron_left,
//               ),
//             ),
//           ),
//           Positioned(
//             right: 0,
//             bottom: 60,
//             child: Center(
//               child: _HArrow(
//                 onTap: () => _go((_i + 1) % _heroSlides.length),
//                 icon: Icons.chevron_right,
//               ),
//             ),
//           ),
//           Positioned(
//             bottom: 12,
//             left: 0,
//             right: 0,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 ...List.generate(
//                   _heroSlides.length,
//                   (i) => GestureDetector(
//                     onTap: () => _go(i),
//                     child: AnimatedContainer(
//                       duration: const Duration(milliseconds: 300),
//                       margin: const EdgeInsets.symmetric(horizontal: 4),
//                       width: i == _i ? 24 : 8,
//                       height: 8,
//                       decoration: BoxDecoration(
//                         color: i == _i ? _hYellow : _hWhite.withOpacity(0.35),
//                         borderRadius: BorderRadius.circular(4),
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 Text(
//                   '${_i + 1} / ${_heroSlides.length}',
//                   style: TextStyle(
//                     fontSize: 11,
//                     fontWeight: FontWeight.w600,
//                     color: _hWhite.withOpacity(0.7),
//                     letterSpacing: 1,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _HeroCard extends StatelessWidget {
//   final _HeroSlide slide;
//   const _HeroCard({required this.slide, super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
//       decoration: BoxDecoration(
//         color: _hWhite.withOpacity(0.97),
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.28),
//             blurRadius: 28,
//             offset: const Offset(0, 8),
//           ),
//         ],
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
//             decoration: BoxDecoration(
//               color: _hYellow,
//               borderRadius: BorderRadius.circular(30),
//             ),
//             child: Text(
//               slide.badge,
//               style: const TextStyle(
//                 fontSize: 11,
//                 fontWeight: FontWeight.w700,
//                 color: _hPurple,
//                 letterSpacing: 0.4,
//               ),
//             ),
//           ),
//           const SizedBox(height: 12),
//           Text(
//             slide.title,
//             style: const TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.w800,
//               color: Color(0xFF1A1A2E),
//               height: 1.25,
//               letterSpacing: -0.5,
//             ),
//           ),
//           const SizedBox(height: 10),
//           Text(
//             slide.subtitle,
//             style: const TextStyle(
//               fontSize: 13,
//               color: Color(0xFF555555),
//               height: 1.6,
//             ),
//           ),
//           const SizedBox(height: 16),
//           GestureDetector(
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => const BrowseScreen(initialCategory: 'All')),
//               );
//             },
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//               decoration: BoxDecoration(
//                 color: _hYellow,
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Text(
//                 slide.cta,
//                 style: const TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w700,
//                   color: _hPurple,
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(height: 10),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//             decoration: BoxDecoration(
//               color: _hYellow,
//               borderRadius: BorderRadius.circular(8),
//               boxShadow: [
//                 BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 6),
//               ],
//             ),
//             child: Text(
//               slide.floatTag,
//               style: const TextStyle(
//                 fontSize: 11,
//                 fontWeight: FontWeight.w700,
//                 color: _hPurple,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _HArrow extends StatelessWidget {
//   final VoidCallback onTap;
//   final IconData icon;
//   const _HArrow({required this.onTap, required this.icon});

//   @override
//   Widget build(BuildContext context) => GestureDetector(
//     onTap: onTap,
//     child: Container(
//       width: 40,
//       height: 40,
//       margin: const EdgeInsets.symmetric(horizontal: 4),
//       decoration: BoxDecoration(
//         color: _hWhite.withOpacity(0.9),
//         shape: BoxShape.circle,
//         border: Border.all(color: _hPurple, width: 2),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.2),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Icon(icon, color: _hPurple, size: 24),
//     ),
//   );
// }

// // ══════════════════════════════════════════════════════════════════════════════
// // SECTION 2 — SKILLS CAROUSEL
// // ══════════════════════════════════════════════════════════════════════════════

// class _SkillsSection extends StatefulWidget {
//   const _SkillsSection();
//   @override
//   State<_SkillsSection> createState() => _SkillsSectionState();
// }

// class _SkillsSectionState extends State<_SkillsSection> {
//   int _page = 0;
//   static const int _perPage = 2;
//   int get _maxPage => (_skillsData.length / _perPage).ceil() - 1;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.fromLTRB(12, 16, 12, 8),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [Color(0xFFF8F9FF), Color(0xFFF0F2FF)],
//         ),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           ShaderMask(
//             shaderCallback: (b) => const LinearGradient(
//               colors: [_hPurple, _hGold],
//             ).createShader(b),
//             child: const Text(
//               'Future-proof your career with top skills training',
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.w700,
//                 color: _hWhite,
//                 height: 1.25,
//                 fontStyle: FontStyle.italic,
//               ),
//             ),
//           ),
//           const SizedBox(height: 8),
//           const Text(
//             'iTechSkill: Where ambition meets expertise. We train professionals to face tomorrow\'s challenges well-equipped.',
//             style: TextStyle(
//               fontSize: 12,
//               color: Color(0xFF555555),
//               height: 1.6,
//             ),
//           ),
//           const SizedBox(height: 16),
//           AnimatedSwitcher(
//             duration: const Duration(milliseconds: 350),
//             child: IntrinsicHeight(
//               key: ValueKey(_page),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: List.generate(_perPage, (i) {
//                   final idx = _page * _perPage + i;
//                   if (idx >= _skillsData.length)
//                     return const Expanded(child: SizedBox());
//                   return Expanded(
//                     child: Padding(
//                       padding: EdgeInsets.only(left: i == 0 ? 0 : 10),
//                       child: _SkillCard(skill: _skillsData[idx]),
//                     ),
//                   );
//                 }),
//               ),
//             ),
//           ),
//           const SizedBox(height: 14),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               if (_page > 0)
//                 _CarouselBtn(
//                   onTap: () => setState(() => _page--),
//                   icon: Icons.chevron_left,
//                 ),
//               const SizedBox(width: 8),
//               ...List.generate(
//                 _maxPage + 1,
//                 (i) => GestureDetector(
//                   onTap: () => setState(() => _page = i),
//                   child: AnimatedContainer(
//                     duration: const Duration(milliseconds: 250),
//                     margin: const EdgeInsets.symmetric(horizontal: 4),
//                     width: i == _page ? 22 : 8,
//                     height: 8,
//                     decoration: BoxDecoration(
//                       color: i == _page ? _hPurple : const Color(0xFFDDDDDD),
//                       borderRadius: BorderRadius.circular(4),
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 8),
//               if (_page < _maxPage)
//                 _CarouselBtn(
//                   onTap: () => setState(() => _page++),
//                   icon: Icons.chevron_right,
//                 ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ══════════════════════════════════════════════════════════════════════════════
// // SKILL CARD
// // ══════════════════════════════════════════════════════════════════════════════

// class _SkillCard extends StatelessWidget {
//   final _SkillItem skill;
//   const _SkillCard({required this.skill});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: _hWhite,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(color: Colors.black.withOpacity(0.07), blurRadius: 16),
//         ],
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Container(
//             width: double.infinity,
//             padding: const EdgeInsets.symmetric(vertical: 18),
//             decoration: BoxDecoration(
//               color: skill.color,
//               borderRadius: const BorderRadius.vertical(
//                 top: Radius.circular(16),
//               ),
//             ),
//             child: Center(
//               child: Container(
//                 width: 48,
//                 height: 48,
//                 decoration: BoxDecoration(
//                   color: _hWhite.withOpacity(0.2),
//                   shape: BoxShape.circle,
//                 ),
//                 child: Icon(skill.icon, color: _hWhite, size: 22),
//               ),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Text(
//                   skill.title,
//                   style: const TextStyle(
//                     fontSize: 13,
//                     fontWeight: FontWeight.w700,
//                     color: _hPurple,
//                   ),
//                 ),
//                 const SizedBox(height: 5),
//                 Text(
//                   skill.description,
//                   maxLines: 3,
//                   overflow: TextOverflow.ellipsis,
//                   style: const TextStyle(
//                     fontSize: 10,
//                     color: _hGrey,
//                     height: 1.5,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 8,
//                     vertical: 3,
//                   ),
//                   decoration: BoxDecoration(
//                     color: _hPurple.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: Text(
//                     skill.coursesCount,
//                     style: const TextStyle(
//                       fontSize: 10,
//                       fontWeight: FontWeight.w600,
//                       color: _hPurple,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 GestureDetector(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) =>
//                             BrowseScreen(initialCategory: skill.title),
//                       ),
//                     );
//                   },
//                   child: Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.symmetric(vertical: 9),
//                     decoration: BoxDecoration(
//                       color: skill.color,
//                       borderRadius: BorderRadius.circular(6),
//                     ),
//                     child: const Text(
//                       'Explore',
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         color: _hWhite,
//                         fontWeight: FontWeight.w600,
//                         fontSize: 13,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _CarouselBtn extends StatelessWidget {
//   final VoidCallback onTap;
//   final IconData icon;
//   const _CarouselBtn({required this.onTap, required this.icon});

//   @override
//   Widget build(BuildContext context) => GestureDetector(
//     onTap: onTap,
//     child: Container(
//       width: 40,
//       height: 40,
//       decoration: BoxDecoration(
//         color: _hWhite,
//         shape: BoxShape.circle,
//         border: Border.all(color: const Color(0xFFE0E0E0), width: 1.5),
//         boxShadow: [
//           BoxShadow(color: Colors.black.withOpacity(0.07), blurRadius: 8),
//         ],
//       ),
//       child: Icon(icon, size: 20, color: _hPurple),
//     ),
//   );
// }

// // ══════════════════════════════════════════════════════════════════════════════
// // SECTION 3 — AI ERA
// // ══════════════════════════════════════════════════════════════════════════════

// class _AIEraSection extends StatelessWidget {
//   const _AIEraSection();

//   static const _features = [
//     'Master Cutting-Edge AI Technologies',
//     'Pass the Qualifying Tests of IT Industry',
//     'Target AI Mentors with a Brain',
//     'Accelerate Your Career Climbs in Technology',
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.fromLTRB(12, 8, 12, 8),
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: _hPurple,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const Text(
//             'Reward your industry with a Self-paced AI Master from iTechSkill',
//             style: TextStyle(
//               fontSize: 17,
//               fontWeight: FontWeight.w700,
//               color: _hWhite,
//               height: 1.3,
//             ),
//           ),
//           const SizedBox(height: 10),
//           Text(
//             "From iTechSkill very personal Pro Plan — you can take sensitively exclusive content, created by AI's industry leader!",
//             style: TextStyle(
//               fontSize: 13,
//               color: _hWhite.withOpacity(0.9),
//               height: 1.6,
//             ),
//           ),
//           const SizedBox(height: 14),
//           ..._features.map(
//             (f) => Padding(
//               padding: const EdgeInsets.only(bottom: 9),
//               child: Row(
//                 children: [
//                   const Icon(
//                     Icons.check_circle_outline,
//                     color: _hYellow,
//                     size: 16,
//                   ),
//                   const SizedBox(width: 10),
//                   Expanded(
//                     child: Text(
//                       f,
//                       style: const TextStyle(fontSize: 13, color: _hWhite),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 16),
//           GestureDetector(
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => const PlansTab()),
//               );
//             },
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 13),
//               decoration: BoxDecoration(
//                 gradient: const LinearGradient(
//                   colors: [Color(0xFFF9F493), Color(0xFFFFDD57)],
//                 ),
//                 borderRadius: BorderRadius.circular(12),
//                 boxShadow: [
//                   BoxShadow(
//                     color: _hYellow.withOpacity(0.3),
//                     blurRadius: 12,
//                     offset: const Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: const Text(
//                 'Start Your Journey',
//                 style: TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w700,
//                   color: _hPurple,
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(height: 12),
//           RichText(
//             text: TextSpan(
//               text: 'Starting at ',
//               style: TextStyle(fontSize: 13, color: _hWhite.withOpacity(0.9)),
//               children: const [
//                 TextSpan(
//                   text: '\$9.00',
//                   style: TextStyle(
//                     fontSize: 22,
//                     fontWeight: FontWeight.w700,
//                     color: _hYellow,
//                   ),
//                 ),
//                 TextSpan(text: '/month'),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ══════════════════════════════════════════════════════════════════════════════
// // SECTION 4 — FREE DEMO CLASSES
// // ══════════════════════════════════════════════════════════════════════════════

// class _DemoSection extends StatefulWidget {
//   const _DemoSection();

//   @override
//   State<_DemoSection> createState() => _DemoSectionState();
// }

// class _DemoSectionState extends State<_DemoSection> {
//   int _currentIndex = 0;

//   void _nextVideo() {
//     if (_currentIndex < _demoData.length - 1) setState(() => _currentIndex++);
//   }

//   void _previousVideo() {
//     if (_currentIndex > 0) setState(() => _currentIndex--);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(12, 16, 12, 8),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Row(
//             children: const [
//               Icon(Icons.play_circle_filled, color: Colors.red, size: 24),
//               SizedBox(width: 8),
//               Text(
//                 'Free Demo Classes',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Color(0xFF1A1A2E),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 6),
//           const Text(
//             'No obligations involved — see for yourself what some of our courses are like!',
//             style: TextStyle(fontSize: 12, color: _hGrey, height: 1.5),
//           ),
//           const SizedBox(height: 12),
//           InkWell(
//             onTap: () async {
//               final Uri url = Uri.parse(
//                 'https://www.youtube.com/@ArteAnalytics/playlists',
//               );
//               if (await canLaunchUrl(url))
//                 await launchUrl(url, mode: LaunchMode.platformDefault);
//             },
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//               decoration: BoxDecoration(
//                 color: Colors.red,
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: const Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Icon(Icons.play_circle_fill, color: _hWhite, size: 16),
//                   SizedBox(width: 6),
//                   Text(
//                     'See All Free Demo Classes on YouTube',
//                     style: TextStyle(
//                       color: _hWhite,
//                       fontSize: 12,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 16),
//           Stack(
//             children: [
//               SizedBox(
//                 width: double.infinity,
//                 child: _DemoCard(demo: _demoData[_currentIndex]),
//               ),
//               Positioned(
//                 left: 0,
//                 top: 0,
//                 bottom: 0,
//                 child: Center(
//                   child: GestureDetector(
//                     onTap: _previousVideo,
//                     child: Container(
//                       width: 40,
//                       height: 40,
//                       decoration: BoxDecoration(
//                         color: _hWhite.withOpacity(0.9),
//                         shape: BoxShape.circle,
//                         border: Border.all(color: _hPurple, width: 1.5),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.1),
//                             blurRadius: 8,
//                             offset: const Offset(0, 2),
//                           ),
//                         ],
//                       ),
//                       child: const Icon(
//                         Icons.chevron_left,
//                         color: _hPurple,
//                         size: 24,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               Positioned(
//                 right: 0,
//                 top: 0,
//                 bottom: 0,
//                 child: Center(
//                   child: GestureDetector(
//                     onTap: _nextVideo,
//                     child: Container(
//                       width: 40,
//                       height: 40,
//                       decoration: BoxDecoration(
//                         color: _hWhite.withOpacity(0.9),
//                         shape: BoxShape.circle,
//                         border: Border.all(color: _hPurple, width: 1.5),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.1),
//                             blurRadius: 8,
//                             offset: const Offset(0, 2),
//                           ),
//                         ],
//                       ),
//                       child: const Icon(
//                         Icons.chevron_right,
//                         color: _hPurple,
//                         size: 24,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: List.generate(_demoData.length, (index) {
//               return GestureDetector(
//                 onTap: () => setState(() => _currentIndex = index),
//                 child: AnimatedContainer(
//                   duration: const Duration(milliseconds: 300),
//                   margin: const EdgeInsets.symmetric(horizontal: 4),
//                   width: _currentIndex == index ? 24 : 8,
//                   height: 8,
//                   decoration: BoxDecoration(
//                     color: _currentIndex == index
//                         ? _hPurple
//                         : _hGrey.withOpacity(0.5),
//                     borderRadius: BorderRadius.circular(4),
//                   ),
//                 ),
//               );
//             }),
//           ),
//           const SizedBox(height: 8),
//           Center(
//             child: Text(
//               '${_currentIndex + 1} / ${_demoData.length}',
//               style: const TextStyle(
//                 fontSize: 12,
//                 color: _hGrey,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _DemoCard extends StatelessWidget {
//   final _DemoItem demo;
//   const _DemoCard({required this.demo});

//   Future<void> _launch() async {
//     final Uri url = Uri.parse(demo.videoUrl);
//     if (await canLaunchUrl(url))
//       await launchUrl(url, mode: LaunchMode.platformDefault);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: _launch,
//       child: Container(
//         width: double.infinity,
//         decoration: BoxDecoration(
//           color: _hWhite,
//           borderRadius: BorderRadius.circular(10),
//           border: Border.all(color: const Color(0xFFD1D7DC)),
//           boxShadow: [
//             BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 6),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             ClipRRect(
//               borderRadius: const BorderRadius.vertical(
//                 top: Radius.circular(10),
//               ),
//               child: Stack(
//                 children: [
//                   Image.network(
//                     demo.thumbnail,
//                     width: double.infinity,
//                     height: 200,
//                     fit: BoxFit.cover,
//                     errorBuilder: (_, __, ___) => Container(
//                       width: double.infinity,
//                       height: 200,
//                       color: _hPurple,
//                       child: const Center(
//                         child: Icon(
//                           Icons.play_circle_outline,
//                           color: _hWhite,
//                           size: 50,
//                         ),
//                       ),
//                     ),
//                   ),
//                   Positioned.fill(
//                     child: Container(
//                       color: Colors.black.withOpacity(0.22),
//                       child: const Center(
//                         child: Icon(Icons.play_arrow, color: _hWhite, size: 48),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Text(
//                     demo.title,
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                     style: const TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.bold,
//                       color: Color(0xFF1C1D1F),
//                       height: 1.4,
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   Text(
//                     demo.description,
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                     style: const TextStyle(
//                       fontSize: 12,
//                       color: _hGrey,
//                       height: 1.4,
//                     ),
//                   ),
//                   const SizedBox(height: 12),
//                   InkWell(
//                     onTap: _launch,
//                     child: Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.symmetric(vertical: 10),
//                       decoration: BoxDecoration(
//                         color: _hPurple,
//                         borderRadius: BorderRadius.circular(6),
//                       ),
//                       child: const Text(
//                         'Watch Now',
//                         textAlign: TextAlign.center,
//                         style: TextStyle(
//                           color: _hWhite,
//                           fontSize: 13,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _TrustedSection extends StatelessWidget {
//   const _TrustedSection();

//   static const _companies = [
//     {'name': 'EDUCATION', 'icon': Icons.menu_book},
//     {'name': 'Enlighten', 'icon': Icons.lightbulb_outline},
//     {'name': 'EDUCATON', 'icon': Icons.school},
//     {'name': 'BrightMind\nAcademy', 'icon': Icons.psychology_outlined},
//     {'name': 'SMART EDU', 'icon': Icons.auto_awesome_outlined},
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.fromLTRB(12, 8, 12, 8),
//       padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
//       decoration: BoxDecoration(
//         color: const Color(0xFFF5EDB0),
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           const Text(
//             "Trusted by the Industry's Elite",
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.w800,
//               fontStyle: FontStyle.italic,
//               color: Color(0xFF22013A),
//             ),
//           ),
//           const SizedBox(height: 8),
//           const Text(
//             'Join thousands of professionals and companies who have made iTechSkill their partner in corporate change.',
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               fontSize: 12,
//               color: Color(0xFF555555),
//               height: 1.6,
//             ),
//           ),
//           const SizedBox(height: 20),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: _companies
//                 .map(
//                   (c) => Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Container(
//                         width: 48,
//                         height: 48,
//                         decoration: BoxDecoration(
//                           color: Colors.white.withOpacity(0.6),
//                           shape: BoxShape.circle,
//                         ),
//                         child: Icon(
//                           c['icon'] as IconData,
//                           color: const Color(0xFF22013A),
//                           size: 24,
//                         ),
//                       ),
//                       const SizedBox(height: 6),
//                       Text(
//                         c['name'] as String,
//                         textAlign: TextAlign.center,
//                         style: const TextStyle(
//                           fontSize: 9,
//                           fontWeight: FontWeight.w600,
//                           color: Color(0xFF22013A),
//                         ),
//                       ),
//                     ],
//                   ),
//                 )
//                 .toList(),
//           ),
//           const SizedBox(height: 16),
//           const Text(
//             'Trusted by over multiple companies and hundreds of learners around the world',
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               fontSize: 11,
//               fontWeight: FontWeight.w600,
//               color: Color(0xFF22013A),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ══════════════════════════════════════════════════════════════════════════════
// // REVIEWS SECTION
// // ══════════════════════════════════════════════════════════════════════════════

// class _ReviewsSection extends StatefulWidget {
//   const _ReviewsSection();

//   @override
//   State<_ReviewsSection> createState() => _ReviewsSectionState();
// }

// class _ReviewsSectionState extends State<_ReviewsSection> {
//   int _currentIndex = 0;

//   void _prev() {
//     if (_currentIndex > 0) setState(() => _currentIndex--);
//   }

//   void _next() {
//     if (_currentIndex < _reviewsData.length - 1)
//       setState(() => _currentIndex++);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.fromLTRB(12, 8, 12, 8),
//       padding: const EdgeInsets.fromLTRB(16, 22, 16, 18),
//       decoration: BoxDecoration(
//         color: const Color(0xFFF8F9FF),
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: const Color(0xFFE8E8F0)),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const Text(
//             'What Our Learners Say',
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.w800,
//               color: Color(0xFF22013A),
//             ),
//           ),
//           const SizedBox(height: 4),
//           const Text(
//             'Hear from professionals who transformed their careers with iTechSkill.',
//             style: TextStyle(
//               fontSize: 12,
//               color: _hGrey,
//               height: 1.5,
//             ),
//           ),
//           const SizedBox(height: 16),
//           AnimatedSwitcher(
//             duration: const Duration(milliseconds: 350),
//             transitionBuilder: (child, anim) => FadeTransition(
//               opacity: anim,
//               child: SlideTransition(
//                 position: Tween<Offset>(
//                   begin: const Offset(0.1, 0),
//                   end: Offset.zero,
//                 ).animate(anim),
//                 child: child,
//               ),
//             ),
//             child: _ReviewCard(
//               key: ValueKey(_currentIndex),
//               review: _reviewsData[_currentIndex],
//             ),
//           ),
//           const SizedBox(height: 14),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               GestureDetector(
//                 onTap: _prev,
//                 child: Container(
//                   width: 36,
//                   height: 36,
//                   decoration: BoxDecoration(
//                     color: _currentIndex > 0 ? _hPurple : const Color(0xFFDDDDDD),
//                     shape: BoxShape.circle,
//                   ),
//                   child: const Icon(Icons.chevron_left, color: _hWhite, size: 22),
//                 ),
//               ),
//               const SizedBox(width: 12),
//               ...List.generate(
//                 _reviewsData.length,
//                 (i) => GestureDetector(
//                   onTap: () => setState(() => _currentIndex = i),
//                   child: AnimatedContainer(
//                     duration: const Duration(milliseconds: 250),
//                     margin: const EdgeInsets.symmetric(horizontal: 4),
//                     width: i == _currentIndex ? 22 : 8,
//                     height: 8,
//                     decoration: BoxDecoration(
//                       color: i == _currentIndex
//                           ? _hPurple
//                           : const Color(0xFFCCCCCC),
//                       borderRadius: BorderRadius.circular(4),
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 12),
//               GestureDetector(
//                 onTap: _next,
//                 child: Container(
//                   width: 36,
//                   height: 36,
//                   decoration: BoxDecoration(
//                     color: _currentIndex < _reviewsData.length - 1
//                         ? _hPurple
//                         : const Color(0xFFDDDDDD),
//                     shape: BoxShape.circle,
//                   ),
//                   child: const Icon(Icons.chevron_right, color: _hWhite, size: 22),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 6),
//           Center(
//             child: Text(
//               '${_currentIndex + 1} / ${_reviewsData.length}',
//               style: const TextStyle(
//                 fontSize: 11,
//                 color: _hGrey,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _ReviewCard extends StatelessWidget {
//   final _ReviewItem review;
//   const _ReviewCard({required this.review, super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: _hWhite,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: const Color(0xFFE8E8F0)),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 12,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const Text(
//             '\u201C\u201C',
//             style: TextStyle(
//               fontSize: 32,
//               fontWeight: FontWeight.w900,
//               color: Color(0xFF22013A),
//               height: 0.8,
//             ),
//           ),
//           const SizedBox(height: 10),
//           Text(
//             review.review,
//             style: const TextStyle(
//               fontSize: 13,
//               color: Color(0xFF333333),
//               height: 1.6,
//             ),
//           ),
//           const SizedBox(height: 16),
//           Row(
//             children: [
//               CircleAvatar(
//                 radius: 20,
//                 backgroundColor: _hPurple,
//                 child: Text(
//                   review.initials,
//                   style: const TextStyle(
//                     color: _hWhite,
//                     fontSize: 12,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       review.name,
//                       style: const TextStyle(
//                         fontSize: 13,
//                         fontWeight: FontWeight.w700,
//                         color: Color(0xFF22013A),
//                       ),
//                     ),
//                     const SizedBox(height: 2),
//                     Text(
//                       review.role,
//                       style: const TextStyle(
//                         fontSize: 11,
//                         color: _hGrey,
//                         height: 1.4,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ══════════════════════════════════════════════════════════════════════════════
// // SECTION 5 — CERTIFICATIONS
// // ══════════════════════════════════════════════════════════════════════════════

// class _CertSection extends StatelessWidget {
//   const _CertSection();

//   static const _certs = [
//     {'name': 'Microsoft', 'sub': 'Cloud, Networking, Cybersecurity'},
//     {'name': 'AWS', 'sub': 'Cloud, AI, Coding, Networking'},
//     {'name': 'PMI', 'sub': 'Project & Program Management'},
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.fromLTRB(12, 8, 12, 8),
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           begin: Alignment.centerLeft,
//           end: Alignment.centerRight,
//           colors: [Color(0xFF2A043B), Color(0xFF868528)],
//           stops: [0.2, 1.0],
//         ),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const Text(
//             'Get certified and advance your career',
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//               color: _hWhite,
//             ),
//           ),
//           const SizedBox(height: 6),
//           Text(
//             'Perform well in certifications with expert training, in-depth practice tests, and special deals on certification vouchers.',
//             style: TextStyle(
//               fontSize: 12,
//               color: _hWhite.withOpacity(0.88),
//               height: 1.5,
//             ),
//           ),
//           const SizedBox(height: 16),
//           Row(
//             children: _certs
//                 .map(
//                   (c) => Expanded(
//                     child: Container(
//                       margin: const EdgeInsets.symmetric(horizontal: 4),
//                       padding: const EdgeInsets.all(12),
//                       decoration: BoxDecoration(
//                         color: _hWhite,
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Text(
//                             c['name']!,
//                             style: const TextStyle(
//                               fontWeight: FontWeight.bold,
//                               fontSize: 13,
//                               color: Color(0xFF3D1A6E),
//                             ),
//                           ),
//                           const SizedBox(height: 4),
//                           Text(
//                             c['sub']!,
//                             textAlign: TextAlign.center,
//                             style: const TextStyle(
//                               fontSize: 9,
//                               color: Colors.grey,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 )
//                 .toList(),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ══════════════════════════════════════════════════════════════════════════════
// // SECTION 6 — TRENDS REPORT
// // ══════════════════════════════════════════════════════════════════════════════

// class _TrendsSection extends StatelessWidget {
//   const _TrendsSection();

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const Text(
//             'Get Global Learning & Skills Trends Report 2026',
//             style: TextStyle(
//               fontSize: 19,
//               fontWeight: FontWeight.w700,
//               color: Color(0xFF1C1D1F),
//               height: 1.25,
//             ),
//           ),
//           const SizedBox(height: 10),
//           const Text(
//             'If you or your company are in need of assistance with change and AI transformation, you will find a guide in our annual report.',
//             style: TextStyle(fontSize: 13, color: _hGrey, height: 1.6),
//           ),
//           const SizedBox(height: 14),
//           GestureDetector(
//             onTap: () async {
//               final Uri url = Uri.parse(
//                 'https://www.youtube.com/@ArteAnalytics/playlists',
//               );
//               if (await canLaunchUrl(url))
//                 await launchUrl(url, mode: LaunchMode.platformDefault);
//             },
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//               decoration: BoxDecoration(
//                 color: const Color(0xFF2A043B),
//                 borderRadius: BorderRadius.circular(4),
//               ),
//               child: const Text(
//                 'Download now →',
//                 style: TextStyle(
//                   color: _hWhite,
//                   fontWeight: FontWeight.w600,
//                   fontSize: 14,
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(height: 14),
//           Container(
//             width: double.infinity,
//             height: 150,
//             decoration: BoxDecoration(
//               gradient: const LinearGradient(
//                 colors: [Color(0xFF2A043B), Color(0xFF7C1ABD)],
//               ),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: const Center(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Icon(Icons.description_outlined, color: _hWhite, size: 36),
//                   SizedBox(height: 8),
//                   Text(
//                     '2026 Global Learning & Skills\nTrends Report',
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       color: _hWhite,
//                       fontWeight: FontWeight.w600,
//                       fontSize: 14,
//                       height: 1.4,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ══════════════════════════════════════════════════════════════════════════════
// // SECTION 7 — POPULAR SKILLS SECTION (FIXED — SLUG‑BASED NAVIGATION)
// // ══════════════════════════════════════════════════════════════════════════════

// // Helper function – only passes the slug (no extra title)
// // ══════════════════════════════════════════════════════════════════════════════
// // SECTION 7 — POPULAR SKILLS SECTION (FIXED - LOADS COURSES & NAVIGATES WITH FULL OBJECT)
// // ══════════════════════════════════════════════════════════════════════════════
// // ══════════════════════════════════════════════════════════════════════════════
// // POPULAR SKILLS SECTION – MATCH BY TITLE
// // ══════════════════════════════════════════════════════════════════════════════

// class _PopularSkillsSection extends StatefulWidget {
//   const _PopularSkillsSection();

//   @override
//   State<_PopularSkillsSection> createState() => _PopularSkillsSectionState();
// }

// class _PopularSkillsSectionState extends State<_PopularSkillsSection> {
//   List<CourseItem> _allCourses = [];
//   Map<String, CourseItem> _courseByTitle = {};  // 🔑 New map for fast lookup
//   bool _loadingCourses = true;

//   @override
//   void initState() {
//     super.initState();
//     _loadAllCourses();
//   }

//   Future<void> _loadAllCourses() async {
//     try {
//       final data = await fetchPrograms();
//       if (!mounted) return;
//       final all = [...data['professional']!, ...data['short']!];
//       setState(() {
//         _allCourses = all;
//         // Build map: lowercase title without extra spaces -> course
//         _courseByTitle = {
//           for (var course in all)
//             _normalizeTitle(course.title): course,
//         };
//         _loadingCourses = false;
//       });
//     } catch (e) {
//       if (!mounted) return;
//       setState(() {
//         _loadingCourses = false;
//       });
//     }
//   }

//   // Normalize a title for case‑insensitive matching
//   String _normalizeTitle(String title) {
//     return title.trim().toLowerCase();
//   }

//   void _onSkillTap(BuildContext context, Map<String, dynamic> skill) {
//     final skillName = skill['name'] as String;
//     final normalized = _normalizeTitle(skillName);
//     final course = _courseByTitle[normalized];

//     if (course != null) {
//       // Navigate with full CourseItem object
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (_) => CourseDetailScreen(course: course),
//         ),
//       );
//     } else {
//       // Show "Coming Soon" snackbar (same as before)
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('${skill['name']} – Coming Soon!'),
//           backgroundColor: const Color(0xFF1A1035),
//           behavior: SnackBarBehavior.floating,
//           duration: const Duration(seconds: 2),
//         ),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (_loadingCourses) {
//       return Container(
//         margin: const EdgeInsets.fromLTRB(12, 8, 12, 8),
//         padding: const EdgeInsets.fromLTRB(16, 22, 16, 22),
//         decoration: BoxDecoration(
//           color: const Color(0xFFE6ECF0),
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: const Center(
//           child: SizedBox(
//             width: 24,
//             height: 24,
//             child: CircularProgressIndicator(
//               strokeWidth: 2,
//               color: Color(0xFF22013A),
//             ),
//           ),
//         ),
//       );
//     }

//     return Container(
//       margin: const EdgeInsets.fromLTRB(12, 8, 12, 8),
//       padding: const EdgeInsets.fromLTRB(16, 22, 16, 22),
//       decoration: BoxDecoration(
//         color: const Color(0xFFE6ECF0),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const Text(
//             'Popular Skills',
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.w600,
//               color: _hPurple,
//             ),
//           ),
//           const SizedBox(height: 14),
//           const Text(
//             'ChatGPT is a top skill',
//             style: TextStyle(
//               fontSize: 17,
//               fontWeight: FontWeight.w600,
//               color: Color(0xFF868528),
//             ),
//           ),
//           const SizedBox(height: 5),
//           GestureDetector(
//             onTap: () {
//               // Manually find ChatGPT course by title
//               final chatGptCourse = _courseByTitle[_normalizeTitle('ChatGPT')];
//               if (chatGptCourse != null) {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => CourseDetailScreen(course: chatGptCourse),
//                   ),
//                 );
//               }
//             },
//             child: const Text(
//               'See ChatGPT courses ›',
//               style: TextStyle(
//                 fontSize: 13,
//                 fontWeight: FontWeight.w600,
//                 color: _hPurple,
//               ),
//             ),
//           ),
//           const SizedBox(height: 3),
//           const Text(
//             '5,462,840 learners',
//             style: TextStyle(fontSize: 12, color: _hGrey),
//           ),
//           const SizedBox(height: 14),
//           GestureDetector(
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => const CategoriesScreen()),
//               );
//             },
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
//               decoration: BoxDecoration(
//                 color: _hWhite,
//                 borderRadius: BorderRadius.circular(4),
//                 border: Border.all(color: _hPurple),
//               ),
//               child: const Text(
//                 'Show all trending skills ⤴',
//                 style: TextStyle(
//                   fontSize: 13,
//                   fontWeight: FontWeight.w700,
//                   color: _hPurple,
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(height: 22),
//           ...List.generate((_popularSkillsData.length / 2).ceil(), (row) {
//             final left = _popularSkillsData[row * 2];
//             final right = row * 2 + 1 < _popularSkillsData.length
//                 ? _popularSkillsData[row * 2 + 1]
//                 : null;
//             return Padding(
//               padding: const EdgeInsets.only(bottom: 22),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Expanded(
//                     child: _SkillCol(
//                       data: left,
//                       onSkillTap: _onSkillTap,
//                     ),
//                   ),
//                   const SizedBox(width: 16),
//                   Expanded(
//                     child: right != null
//                         ? _SkillCol(
//                             data: right,
//                             onSkillTap: _onSkillTap,
//                           )
//                         : const SizedBox(),
//                   ),
//                 ],
//               ),
//             );
//           }),
//         ],
//       ),
//     );
//   }
// }

// // Updated _SkillCol – same as before, just accepts callback
// class _SkillCol extends StatelessWidget {
//   final Map<String, dynamic> data;
//   final void Function(BuildContext, Map<String, dynamic>) onSkillTap;

//   const _SkillCol({
//     required this.data,
//     required this.onSkillTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final skills = data['skills'] as List<Map<String, dynamic>>;
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Text(
//           data['title'] as String,
//           style: const TextStyle(
//             fontSize: 15,
//             fontWeight: FontWeight.w600,
//             color: Color(0xFF868528),
//           ),
//         ),
//         const SizedBox(height: 10),
//         ...skills.map(
//           (s) => Padding(
//             padding: const EdgeInsets.only(bottom: 12),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 GestureDetector(
//                   onTap: () => onSkillTap(context, s),
//                   child: Text(
//                     '${s['name']} ›',
//                     style: const TextStyle(
//                       fontSize: 13,
//                       fontWeight: FontWeight.w700,
//                       color: _hPurple,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 2),
//                 Text(
//                   s['learners']!,
//                   style: const TextStyle(fontSize: 11, color: _hGrey),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
// // ══════════════════════════════════════════════════════════════════════════════
// // DEMOS SCREEN
// // ══════════════════════════════════════════════════════════════════════════════

// class _DemosScreen extends StatefulWidget {
//   const _DemosScreen();

//   @override
//   State<_DemosScreen> createState() => _DemosScreenState();
// }

// class _DemosScreenState extends State<_DemosScreen> {
//   int _currentIndex = 0;

//   void _next() {
//     if (_currentIndex < _demoData.length - 1) setState(() => _currentIndex++);
//   }

//   void _prev() {
//     if (_currentIndex > 0) setState(() => _currentIndex--);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF22013A),
//         foregroundColor: Colors.white,
//         elevation: 0,
//         title: const Text(
//           'Free Demo Classes',
//           style: TextStyle(
//             fontStyle: FontStyle.italic,
//             fontWeight: FontWeight.w700,
//             fontSize: 18,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               'No obligations involved — see for yourself what some of our courses are like!',
//               style: TextStyle(fontSize: 13, color: _hGrey, height: 1.5),
//             ),
//             const SizedBox(height: 12),
//             InkWell(
//               onTap: () async {
//                 final Uri url = Uri.parse(
//                   'https://www.youtube.com/@ArteAnalytics/playlists',
//                 );
//                 if (await canLaunchUrl(url))
//                   await launchUrl(url, mode: LaunchMode.platformDefault);
//               },
//               child: Container(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 16,
//                   vertical: 10,
//                 ),
//                 decoration: BoxDecoration(
//                   color: Colors.red,
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: const Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Icon(Icons.play_circle_fill, color: _hWhite, size: 16),
//                     SizedBox(width: 6),
//                     Text(
//                       'See All Free Demo Classes on YouTube',
//                       style: TextStyle(
//                         color: _hWhite,
//                         fontSize: 12,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20),
//             Stack(
//               children: [
//                 _DemoCard(demo: _demoData[_currentIndex]),
//                 Positioned(
//                   left: 0,
//                   top: 0,
//                   bottom: 0,
//                   child: Center(
//                     child: GestureDetector(
//                       onTap: _prev,
//                       child: Container(
//                         width: 40,
//                         height: 40,
//                         decoration: BoxDecoration(
//                           color: _hWhite.withOpacity(0.9),
//                           shape: BoxShape.circle,
//                           border: Border.all(color: _hPurple, width: 1.5),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.1),
//                               blurRadius: 8,
//                               offset: const Offset(0, 2),
//                             ),
//                           ],
//                         ),
//                         child: const Icon(
//                           Icons.chevron_left,
//                           color: _hPurple,
//                           size: 24,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 Positioned(
//                   right: 0,
//                   top: 0,
//                   bottom: 0,
//                   child: Center(
//                     child: GestureDetector(
//                       onTap: _next,
//                       child: Container(
//                         width: 40,
//                         height: 40,
//                         decoration: BoxDecoration(
//                           color: _hWhite.withOpacity(0.9),
//                           shape: BoxShape.circle,
//                           border: Border.all(color: _hPurple, width: 1.5),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.1),
//                               blurRadius: 8,
//                               offset: const Offset(0, 2),
//                             ),
//                           ],
//                         ),
//                         child: const Icon(
//                           Icons.chevron_right,
//                           color: _hPurple,
//                           size: 24,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 12),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: List.generate(_demoData.length, (i) {
//                 return GestureDetector(
//                   onTap: () => setState(() => _currentIndex = i),
//                   child: AnimatedContainer(
//                     duration: const Duration(milliseconds: 300),
//                     margin: const EdgeInsets.symmetric(horizontal: 4),
//                     width: _currentIndex == i ? 24 : 8,
//                     height: 8,
//                     decoration: BoxDecoration(
//                       color: _currentIndex == i
//                           ? _hPurple
//                           : _hGrey.withOpacity(0.5),
//                       borderRadius: BorderRadius.circular(4),
//                     ),
//                   ),
//                 );
//               }),
//             ),
//             const SizedBox(height: 8),
//             Center(
//               child: Text(
//                 '${_currentIndex + 1} / ${_demoData.length}',
//                 style: const TextStyle(
//                   fontSize: 12,
//                   color: _hGrey,
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 24),
//             const Text(
//               'All Demo Videos',
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w700,
//                 color: Color(0xFF1A1A2E),
//               ),
//             ),
//             const SizedBox(height: 12),
//             ...List.generate(_demoData.length, (i) {
//               final d = _demoData[i];
//               return GestureDetector(
//                 onTap: () => setState(() => _currentIndex = i),
//                 child: Container(
//                   margin: const EdgeInsets.only(bottom: 10),
//                   padding: const EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                     color: _currentIndex == i
//                         ? _hPurple.withOpacity(0.07)
//                         : _hWhite,
//                     borderRadius: BorderRadius.circular(10),
//                     border: Border.all(
//                       color: _currentIndex == i
//                           ? _hPurple.withOpacity(0.3)
//                           : const Color(0xFFE0E0E0),
//                     ),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.04),
//                         blurRadius: 4,
//                       ),
//                     ],
//                   ),
//                   child: Row(
//                     children: [
//                       ClipRRect(
//                         borderRadius: BorderRadius.circular(8),
//                         child: Image.network(
//                           d.thumbnail,
//                           width: 80,
//                           height: 54,
//                           fit: BoxFit.cover,
//                           errorBuilder: (_, __, ___) => Container(
//                             width: 80,
//                             height: 54,
//                             color: _hPurple,
//                             child: const Icon(
//                               Icons.play_circle_outline,
//                               color: _hWhite,
//                               size: 24,
//                             ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               d.title,
//                               maxLines: 2,
//                               overflow: TextOverflow.ellipsis,
//                               style: TextStyle(
//                                 fontSize: 13,
//                                 fontWeight: FontWeight.w700,
//                                 color: _currentIndex == i
//                                     ? _hPurple
//                                     : const Color(0xFF1C1D1F),
//                                 height: 1.3,
//                               ),
//                             ),
//                             const SizedBox(height: 4),
//                             Text(
//                               d.description,
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis,
//                               style: const TextStyle(
//                                 fontSize: 11,
//                                 color: _hGrey,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       const SizedBox(width: 8),
//                       Icon(
//                         Icons.play_circle_fill,
//                         color: _currentIndex == i
//                             ? _hPurple
//                             : Colors.grey.shade400,
//                         size: 28,
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             }),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ══════════════════════════════════════════════════════════════════════════════
// // MENU TAB
// // ══════════════════════════════════════════════════════════════════════════════

// class MenuTab extends StatelessWidget {
//   const MenuTab({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final List<Map<String, dynamic>> items = [
//       {
//         'icon': Icons.play_lesson,
//         'title': 'Courses',
//         'sub': 'All available courses',
//         'color': 0xFF3D1A6E,
//       },
//       {
//         'icon': Icons.school,
//         'title': 'Diplomas',
//         'sub': 'Professional diploma programs',
//         'color': 0xFF1a237e,
//       },
//       {
//         'icon': Icons.verified,
//         'title': 'Certifications',
//         'sub': 'Microsoft, AWS, PMI',
//         'color': 0xFF1b5e20,
//       },
//       {
//         'icon': Icons.video_library,
//         'title': 'Trending Videos',
//         'sub': 'Free demo classes',
//         'color': 0xFFb71c1c,
//       },
//       {
//         'icon': Icons.local_offer,
//         'title': 'Pricing',
//         'sub': 'Starting at \$9/month',
//         'color': 0xFF880e4f,
//       },
//       {
//         'icon': Icons.work,
//         'title': 'Get a Dream Job',
//         'sub': 'Career placement support',
//         'color': 0xFF1565C0,
//       },
//       {
//         'icon': Icons.category,
//         'title': 'Categories',
//         'sub': 'Browse all course categories',
//         'color': 0xFF5E1B8B,
//       },
//       {
//         'icon': Icons.play_circle_fill,
//         'title': 'Demo Classes',
//         'sub': 'Watch free demo videos',
//         'color': 0xFFB71C1C,
//       },
//     ];

//     return Scaffold(
//       backgroundColor: const Color.fromARGB(101, 190, 187, 186),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF2D1B4E),
//         automaticallyImplyLeading: false,
//         title: const Text(
//           'Menu',
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
//         ),
//         elevation: 0,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(12),
//         child: GridView.builder(
//           gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//             crossAxisCount: 2,
//             crossAxisSpacing: 12,
//             mainAxisSpacing: 12,
//             childAspectRatio: 1.1,
//           ),
//           itemCount: items.length,
//           itemBuilder: (_, i) {
//             final title = items[i]['title'].toString();
//             final color = Color(items[i]['color'] as int);
//             return GestureDetector(
//               onTap: () => _navigateMenu(context, title),
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(color: Colors.grey.shade200),
//                   boxShadow: const [
//                     BoxShadow(
//                       color: Colors.black12,
//                       blurRadius: 4,
//                       offset: Offset(0, 2),
//                     ),
//                   ],
//                 ),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     CircleAvatar(
//                       radius: 28,
//                       backgroundColor: color.withOpacity(0.1),
//                       child: Icon(
//                         items[i]['icon'] as IconData,
//                         color: color,
//                         size: 28,
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     Text(
//                       title,
//                       style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 14,
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 8),
//                       child: Text(
//                         items[i]['sub'].toString(),
//                         style: const TextStyle(
//                           fontSize: 11,
//                           color: Colors.grey,
//                         ),
//                         textAlign: TextAlign.center,
//                         maxLines: 2,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }

//   void _navigateMenu(BuildContext context, String title) {
//     switch (title) {
//       case 'Courses':
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => const CoursesScreen()),
//         );
//         break;
//       case 'Diplomas':
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => const DiplomasScreen()),
//         );
//         break;
//       case 'Certifications':
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => const CertificationScreen()),
//         );
//         break;
//       case 'Trending Videos':
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => const trending.TrendingCourses()),
//         );
//         break;
//       case 'Pricing':
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => const PlansTab()),
//         );
//         break;
//       case 'Get a Dream Job':
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => const CareersScreen()),
//         );
//         break;
//       case 'Categories':
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => const CategoriesScreen()),
//         );
//         break;
//       case 'Demo Classes':
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => const _DemosScreen()),
//         );
//         break;
//       default:
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('🚧 $title screen coming soon!'),
//             backgroundColor: const Color(0xFF3D1A5B),
//             behavior: SnackBarBehavior.floating,
//           ),
//         );
//     }
//   }
// }

// // ══════════════════════════════════════════════════════════════════════════════
// // PLANS TAB
// // ══════════════════════════════════════════════════════════════════════════════

// class PlansTab extends StatelessWidget {
//   const PlansTab({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF2D1B4E),
//         title: const Text(
//           'Pricing Plans',
//           style: TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.w700,
//             fontSize: 18,
//           ),
//         ),
//         centerTitle: false,
//         elevation: 0,
//         iconTheme: const IconThemeData(color: Colors.white),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: const FeeStructure(),
//     );
//   }
// }

// // ══════════════════════════════════════════════════════════════════════════════
// // ACCOUNT TAB
// // ══════════════════════════════════════════════════════════════════════════════

// class AccountTab extends StatefulWidget {
//   const AccountTab({Key? key}) : super(key: key);

//   @override
//   _AccountTabState createState() => _AccountTabState();
// }

// class _AccountTabState extends State<AccountTab> {
//   bool _isLoggedIn = false;
//   bool _isLoading = true;
//   String _userName = '';
//   String _userEmail = '';

//   @override
//   void initState() {
//     super.initState();
//     _checkLogin();
//   }

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     _checkLogin();
//   }

//   Future<void> _checkLogin() async {
//     try {
//       final String? token = await ApiService.getToken();
//       final Map<String, dynamic>? userData = await ApiService.getUserData();
//       if (mounted) {
//         setState(() {
//           _isLoggedIn = token != null && token.isNotEmpty;
//           _userName =
//               userData?['name']?.toString() ??
//               userData?['fullName']?.toString() ??
//               '';
//           _userEmail = userData?['email']?.toString() ?? '';
//           _isLoading = false;
//         });
//       }
//     } catch (e) {
//       if (mounted) {
//         setState(() {
//           _isLoggedIn = false;
//           _isLoading = false;
//         });
//       }
//     }
//   }

//   void _openDashboard() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) =>
//             DashboardScreen(userEmail: _userEmail, userName: _userName),
//       ),
//     ).then((_) {
//       _checkLogin();
//     });
//   }

//   Future<void> _logout() async {
//     await ApiService.clearUserData();
//     if (mounted) {
//       setState(() {
//         _isLoggedIn = false;
//         _userName = '';
//         _userEmail = '';
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (_isLoading) {
//       return const Scaffold(
//         body: Center(
//           child: CircularProgressIndicator(color: Color(0xFF3D1A6E)),
//         ),
//       );
//     }

//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF2D1B4E),
//         title: const Text('My Account', style: TextStyle(color: Colors.white)),
//         actions: [
//           if (_isLoggedIn)
//             IconButton(
//               icon: const Icon(Icons.logout, color: Colors.white),
//               tooltip: 'Logout',
//               onPressed: _logout,
//             ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             if (_isLoggedIn) _buildLoggedInProfile(),
//             if (!_isLoggedIn) _buildSignInSection(),
//             const SizedBox(height: 24),
//             _buildLearningReminders(),
//             const SizedBox(height: 24),
//             _buildSectionHeader(
//               icon: Icons.help_outline,
//               title: 'Help & Support',
//               color: const Color(0xFF2D1B4E),
//             ),
//             const SizedBox(height: 12),
//             _buildHelpSupport(),
//             const SizedBox(height: 24),
//             _buildSectionHeader(
//               icon: Icons.info_outline,
//               title: 'About iTechSkill',
//               color: const Color(0xFF6B3F2A),
//             ),
//             const SizedBox(height: 12),
//             _buildAboutSection(),
//             const SizedBox(height: 30),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildLoggedInProfile() {
//     return GestureDetector(
//       onTap: _openDashboard,
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           gradient: const LinearGradient(
//             colors: [Color(0xFF3D1A6E), Color(0xFF6B3F2A)],
//             begin: Alignment.centerLeft,
//             end: Alignment.centerRight,
//           ),
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Row(
//           children: [
//             const CircleAvatar(
//               radius: 28,
//               backgroundColor: Colors.white24,
//               child: Icon(Icons.person, color: Colors.white, size: 32),
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     _userName.isEmpty ? 'Student' : _userName,
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   Text(
//                     _userEmail.isEmpty ? 'iTechSkill Student' : _userEmail,
//                     style: const TextStyle(color: Colors.white70, fontSize: 12),
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                   const SizedBox(height: 6),
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 10,
//                       vertical: 3,
//                     ),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.2),
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: const Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Text(
//                           'View Dashboard',
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 11,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                         SizedBox(width: 4),
//                         Icon(
//                           Icons.arrow_forward_ios,
//                           color: Colors.white,
//                           size: 10,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const Icon(Icons.chevron_right, color: Colors.white70, size: 24),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildSignInSection() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           colors: [Color(0xFF3D1A6E), Color(0xFF6B3F2A)],
//           begin: Alignment.centerLeft,
//           end: Alignment.centerRight,
//         ),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         children: [
//           const Icon(Icons.account_circle, size: 60, color: Colors.white),
//           const SizedBox(height: 12),
//           const Text(
//             'Welcome to iTechSkill',
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           const SizedBox(height: 8),
//           const Text(
//             'Sign in to access your courses and track your progress',
//             textAlign: TextAlign.center,
//             style: TextStyle(color: Colors.white70, fontSize: 14),
//           ),
//           const SizedBox(height: 20),
//           ElevatedButton(
//             onPressed: () => Navigator.push(
//               context,
//               MaterialPageRoute(builder: (_) => const LoginScreen()),
//             ).then((_) => _checkLogin()),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.white,
//               foregroundColor: const Color(0xFF3D1A6E),
//               padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(8),
//               ),
//             ),
//             child: const Text(
//               'Sign In',
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildSectionHeader({
//     required IconData icon,
//     required String title,
//     required Color color,
//   }) {
//     return Row(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(8),
//           decoration: BoxDecoration(
//             color: color.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: Icon(icon, color: color, size: 24),
//         ),
//         const SizedBox(width: 12),
//         Text(
//           title,
//           style: TextStyle(
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//             color: color,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildLearningReminders() {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.grey.shade200),
//       ),
//       child: InkWell(
//         onTap: () => Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => LearningRemindersScreen()),
//         ),
//         borderRadius: BorderRadius.circular(12),
//         child: Padding(
//           padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
//           child: Row(
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFF3D1A6E).withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: const Icon(
//                   Icons.notifications_active,
//                   color: Color(0xFF3D1A6E),
//                   size: 24,
//                 ),
//               ),
//               const SizedBox(width: 16),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'Learning Reminders',
//                       style: TextStyle(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 16,
//                         color: Color(0xFF1A1A1A),
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       'Set up notifications to stay on track',
//                       style: TextStyle(fontSize: 13, color: Colors.grey[600]),
//                     ),
//                   ],
//                 ),
//               ),
//               const Icon(Icons.chevron_right, color: Colors.grey, size: 24),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildHelpSupport() {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.grey.shade200),
//       ),
//       child: Column(
//         children: [
//           _supportTile(
//             icon: Icons.help_center,
//             title: 'Frequently Asked Questions',
//             subtitle: 'Find answers to common questions',
//             onTap: () => Navigator.push(
//               context,
//               MaterialPageRoute(builder: (_) => const FaqScreen()),
//             ),
//           ),
//           const Divider(height: 1),
//           _supportTile(
//             icon: Icons.support_agent,
//             title: 'Help Center',
//             subtitle: 'Browse help topics and get support',
//             onTap: () => Navigator.push(
//               context,
//               MaterialPageRoute(builder: (_) => const HelpCenterScreen()),
//             ),
//           ),
//           const Divider(height: 1),
//           _supportTile(
//             icon: Icons.share,
//             title: 'Share the App',
//             subtitle: 'Invite friends to join iTechSkill',
//             onTap: _shareApp,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _supportTile({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required VoidCallback onTap,
//   }) {
//     return ListTile(
//       leading: Container(
//         padding: const EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           color: const Color(0xFF2D1B4E).withOpacity(0.1),
//           borderRadius: BorderRadius.circular(10),
//         ),
//         child: Icon(icon, color: const Color(0xFF2D1B4E), size: 20),
//       ),
//       title: Text(
//         title,
//         style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
//       ),
//       subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
//       trailing: const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
//       onTap: onTap,
//     );
//   }

//   Widget _buildAboutSection() {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.grey.shade200),
//       ),
//       child: Column(
//         children: [
//           _aboutTile(
//             icon: Icons.info,
//             title: 'About iTechSkill',
//             subtitle: 'Learn more about our mission',
//             onTap: () => Navigator.push(
//               context,
//               MaterialPageRoute(builder: (_) => const AboutUsScreen()),
//             ),
//           ),
//           const Divider(height: 1),
//           _aboutTile(
//             icon: Icons.privacy_tip,
//             title: 'Privacy Policy',
//             subtitle: 'How we protect your data',
//             onTap: () => Navigator.push(
//               context,
//               MaterialPageRoute(builder: (_) => const PrivacyScreen()),
//             ),
//           ),
//           const Divider(height: 1),
//           _aboutTile(
//             icon: Icons.description,
//             title: 'Terms of Service',
//             subtitle: 'Read our terms and conditions',
//             onTap: () => Navigator.push(
//               context,
//               MaterialPageRoute(builder: (_) => const TermsPage()),
//             ),
//           ),
//           const Divider(height: 1),
//           _aboutTile(
//             icon: Icons.share,
//             title: 'Other Social Apps',
//             subtitle: 'Connect with us on social media',
//             onTap: _showSocialApps,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _aboutTile({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required VoidCallback onTap,
//   }) {
//     return ListTile(
//       leading: Container(
//         padding: const EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           color: const Color(0xFF6B3F2A).withOpacity(0.1),
//           borderRadius: BorderRadius.circular(10),
//         ),
//         child: Icon(icon, color: const Color(0xFF6B3F2A), size: 20),
//       ),
//       title: Text(
//         title,
//         style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
//       ),
//       subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
//       trailing: const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
//       onTap: onTap,
//     );
//   }

//   void _showSocialApps() {
//     final List<Map<String, dynamic>> socialApps = [
//       {
//         'icon': FontAwesomeIcons.facebook,
//         'name': 'Facebook',
//         'color': const Color(0xFF1877F2),
//         'url': 'https://www.facebook.com/profile.php?id=61586540587111',
//       },
//       {
//         'icon': FontAwesomeIcons.instagram,
//         'name': 'Instagram',
//         'color': const Color(0xFFE1306C),
//         'url': 'https://www.instagram.com/itech_skill/',
//       },
//       {
//         'icon': FontAwesomeIcons.linkedin,
//         'name': 'LinkedIn',
//         'color': const Color(0xFF0A66C2),
//         'url': 'https://www.linkedin.com/company/itechskill',
//       },
//       {
//         'icon': FontAwesomeIcons.youtube,
//         'name': 'YouTube',
//         'color': const Color(0xFFFF0000),
//         'url': 'https://www.youtube.com/@itechskill-6',
//       },
//       {
//         'icon': FontAwesomeIcons.pinterest,
//         'name': 'Pinterest',
//         'color': const Color(0xFFE60023),
//         'url': 'https://www.pinterest.com/your-pinterest-page',
//       },
//       {
//         'icon': FontAwesomeIcons.tiktok,
//         'name': 'TikTok',
//         'color': const Color(0xFF000000),
//         'url': 'https://www.tiktok.com/@itechskill',
//       },
//     ];

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (context) {
//         return SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Container(
//                   width: 40,
//                   height: 4,
//                   decoration: BoxDecoration(
//                     color: Colors.grey.shade300,
//                     borderRadius: BorderRadius.circular(2),
//                   ),
//                 ),
//                 const SizedBox(height: 14),
//                 const Text(
//                   'Connect With Us',
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xFF2D1B4E),
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   'Follow us on social media for updates',
//                   style: TextStyle(fontSize: 12, color: Colors.grey[600]),
//                 ),
//                 const SizedBox(height: 24),
//                 GridView.builder(
//                   shrinkWrap: true,
//                   physics: const NeverScrollableScrollPhysics(),
//                   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 3,
//                     childAspectRatio: 0.9,
//                     crossAxisSpacing: 16,
//                     mainAxisSpacing: 16,
//                   ),
//                   itemCount: socialApps.length,
//                   itemBuilder: (context, index) {
//                     final app = socialApps[index];
//                     return _buildSocialAppIcon(
//                       icon: app['icon'] as IconData,
//                       name: app['name'] as String,
//                       color: app['color'] as Color,
//                       url: app['url'] as String,
//                     );
//                   },
//                 ),
//                 const SizedBox(height: 20),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildSocialAppIcon({
//     required IconData icon,
//     required String name,
//     required Color color,
//     required String url,
//   }) {
//     return GestureDetector(
//       onTap: () async {
//         Navigator.pop(context);
//         final Uri uri = Uri.parse(url);
//         if (await canLaunchUrl(uri)) {
//           await launchUrl(uri, mode: LaunchMode.externalApplication);
//         } else {
//           if (mounted) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: Text('Could not open $name'),
//                 backgroundColor: Colors.red,
//               ),
//             );
//           }
//         }
//       },
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Container(
//             width: 60,
//             height: 60,
//             decoration: BoxDecoration(
//               color: Colors.white,
//               shape: BoxShape.circle,
//               border: Border.all(color: color.withOpacity(0.3), width: 1.5),
//             ),
//             child: Icon(icon, color: color, size: 28),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             name,
//             style: const TextStyle(
//               fontSize: 11,
//               fontWeight: FontWeight.w500,
//               color: Color(0xFF1A1A1A),
//             ),
//             textAlign: TextAlign.center,
//           ),
//         ],
//       ),
//     );
//   }

//   void _shareApp() {
//     const String shareText =
//         'Join me on iTechSkill — the best platform for learning tech skills!\nhttps://itechskill.com';
//     try {
//       Share.share(shareText);
//     } catch (e) {
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('Could not share the app. Please try again.'),
//             backgroundColor: Colors.red,
//           ),
//         );
//       }
//     }
//   }
// }

import 'dart:async';
import 'package:flutter/services.dart'; 
import 'package:flutter/material.dart';
import 'package:itechskill_app/screens/aboutus_screen.dart';
import 'package:itechskill_app/screens/browser_screen.dart';
import 'package:itechskill_app/screens/careers_screen.dart';
import 'package:itechskill_app/screens/categories_screen.dart';
import 'package:itechskill_app/screens/certification_screen.dart';
import 'package:itechskill_app/screens/diploma_screen.dart';
import 'package:itechskill_app/screens/contact_us.dart';
import 'package:itechskill_app/screens/faq_screen.dart';
import 'package:itechskill_app/screens/helpcenter_screen.dart';
import 'package:itechskill_app/screens/learning_reminder_screen.dart';
import 'package:itechskill_app/screens/privacy_screen.dart';
import 'package:itechskill_app/screens/terms_screen.dart';
import 'package:itechskill_app/services/api_service.dart';
import 'package:itechskill_app/screens/loginscreen.dart';
import 'package:itechskill_app/screens/courses_screen.dart';
import 'package:itechskill_app/widgets/plan_price.dart';
import 'package:itechskill_app/widgets/trending_courses.dart' as trending;
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:itechskill_app/screens/dashboard_screen.dart';
import 'package:itechskill_app/screens/course_detail_screen.dart';

// ══════════════════════════════════════════════════════════════════════════════
// GUEST SCREEN
// ══════════════════════════════════════════════════════════════════════════════

class GuestScreen extends StatefulWidget {
  @override
  _GuestScreenState createState() => _GuestScreenState();
}

class _GuestScreenState extends State<GuestScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          const HomeTab(),
          const MenuTab(),
          const _SearchScreen(),
          const AccountTab(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white54,
        backgroundColor: const Color(0xFF22013A),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'Menu'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Account'),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// CUSTOM SEARCH SCREEN
// ══════════════════════════════════════════════════════════════════════════════

class _SearchScreen extends StatelessWidget {
  const _SearchScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D1B4E),
        automaticallyImplyLeading: false,
        title: const Text(
          'Search Courses',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: false,
        elevation: 0,
      ),
      body: const BrowseScreen(initialCategory: 'All'),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// THEME CONSTANTS
// ══════════════════════════════════════════════════════════════════════════════

const _hPurple = Color(0xFF22013A);
const _hPurpleMid = Color(0xFF4A0870);
const _hDarkPurple = Color(0xFF2D1B4E);
const _hGold = Color(0xFF8E5203);
const _hYellow = Color(0xFFF9F493);
const _hGrey = Color(0xFF6A6F73);
const _hWhite = Colors.white;

// ══════════════════════════════════════════════════════════════════════════════
// HERO SLIDE DATA
// ══════════════════════════════════════════════════════════════════════════════

class _HeroSlide {
  final String badge, title, subtitle, cta, floatTag;
  const _HeroSlide({
    required this.badge,
    required this.title,
    required this.subtitle,
    required this.cta,
    required this.floatTag,
  });
}

const _heroSlides = [
  _HeroSlide(
    badge: '🎓 Industry-Led Training',
    title: 'Master data analysis in your own way',
    subtitle:
        'Learn from leading figures in the industry — turn your career around! Start at the starter stage and culminate at the ultimate expert level.',
    cta: 'Explore Courses',
    floatTag: '⭐ 4.9 Rated Instructors',
  ),
  _HeroSlide(
    badge: '📜 1-Year Diploma Program',
    title: 'Earn a Professional Diploma in 12 Months',
    subtitle:
        'Our 1-Year Diploma covers Data Science, AI, Web Development & more — with live mentorship, real projects, and a globally recognized certificate.',
    cta: 'View Diploma Programs',
    floatTag: '🏅 Globally Recognized',
  ),
  _HeroSlide(
    badge: '👥 Group Discount Available',
    title: 'Learn Together, Save Together',
    subtitle:
        'Enroll your team or friends and unlock exclusive group discounts of up to 30%. Perfect for corporate training, universities, and study groups.',
    cta: 'Get Group Pricing',
    floatTag: '💰 Up to 30% Off',
  ),
];

// ══════════════════════════════════════════════════════════════════════════════
// SKILLS DATA
// ══════════════════════════════════════════════════════════════════════════════

class _SkillItem {
  final String title, description, coursesCount;
  final IconData icon;
  final Color color;
  const _SkillItem({
    required this.title,
    required this.description,
    required this.coursesCount,
    required this.icon,
    required this.color,
  });
}

const _skillsData = [
  _SkillItem(
    title: 'AI Generation',
    description:
        'Get to grips with cutting-edge AI tools like ChatGPT and DALL-E, build your own AI models from scratch.',
    coursesCount: '12+ courses',
    icon: Icons.smart_toy_outlined,
    color: _hPurple,
  ),
  _SkillItem(
    title: 'Data Science',
    description:
        'Become an expert in machine learning, statistical analysis, and predictive modeling.',
    coursesCount: '18+ courses',
    icon: Icons.bar_chart,
    color: _hPurple,
  ),
  _SkillItem(
    title: 'SEO Optimization',
    description:
        'Become a master at on-page, off-page, and technical SEO. Master keyword research.',
    coursesCount: '8+ courses',
    icon: Icons.search,
    color: _hPurple,
  ),
  _SkillItem(
    title: 'Digital Marketing',
    description:
        'Learn SEO, social media marketing, and digital advertising strategies.',
    coursesCount: '9+ courses',
    icon: Icons.trending_up,
    color: _hGold,
  ),
  _SkillItem(
    title: 'Data Analytics',
    description: 'Study data analysis, machine learning and visualization.',
    coursesCount: '15+ courses',
    icon: Icons.analytics_outlined,
    color: _hPurple,
  ),
  _SkillItem(
    title: 'Web Development',
    description:
        'Full stack development using the latest frameworks. Build responsive websites.',
    coursesCount: '10+ courses',
    icon: Icons.laptop_outlined,
    color: _hGold,
  ),
  _SkillItem(
    title: 'Cloud Computing',
    description:
        'Master the cloud and get skilled in Amazon AWS! Study deployment and management.',
    coursesCount: '7+ courses',
    icon: Icons.cloud_outlined,
    color: _hPurple,
  ),
  _SkillItem(
    title: 'Database Management',
    description:
        'SQL, NoSQL, data modeling and administration. Essential skills for backend developers.',
    coursesCount: '5+ courses',
    icon: Icons.storage_outlined,
    color: _hGold,
  ),
  _SkillItem(
    title: 'Mobile App Dev',
    description:
        'Build native and cross-platform mobile apps for iOS and Android.',
    coursesCount: '6+ courses',
    icon: Icons.phone_android_outlined,
    color: _hPurple,
  ),
  _SkillItem(
    title: 'IT Certifications',
    description:
        'Get qualified in Amazon Web Services, Google Cloud, Cisco and more.',
    coursesCount: '8+ certifications',
    icon: Icons.card_membership_outlined,
    color: _hGold,
  ),
];

// ══════════════════════════════════════════════════════════════════════════════
// DEMO DATA
// ══════════════════════════════════════════════════════════════════════════════

class _DemoItem {
  final String title, description, thumbnail, videoUrl;
  const _DemoItem({
    required this.title,
    required this.description,
    required this.thumbnail,
    required this.videoUrl,
  });
}

const _demoData = [
  _DemoItem(
    title: 'AI Artificial Intelligence',
    description:
        'Get the fundamentals of AI and how this field is being transformed',
    thumbnail: 'https://i.ytimg.com/vi/oTnR5x2KME0/hqdefault.jpg',
    videoUrl: 'https://youtu.be/oTnR5x2KME0',
  ),
  _DemoItem(
    title: 'Data Science and Engineering',
    description:
        "Start out on a data scientist's journey with this full introductory course.",
    thumbnail: 'https://i.ytimg.com/vi/e3LZNYqsJ_Q/hqdefault.jpg',
    videoUrl: 'https://youtu.be/e3LZNYqsJ_Q',
  ),
  _DemoItem(
    title: 'Web Development',
    description:
        'Build responsive web sites from scratch using modern technology',
    thumbnail: 'https://i.ytimg.com/vi/nSRCJGvRJ-o/hqdefault.jpg',
    videoUrl: 'https://youtu.be/nSRCJGvRJ-o',
  ),
  _DemoItem(
    title: 'Graphic Designing',
    description:
        'The principles of graphic design and tools to make exquisite creations.',
    thumbnail: 'https://i.ytimg.com/vi/h7CTU2NxJ6A/hqdefault.jpg',
    videoUrl: 'https://youtu.be/h7CTU2NxJ6A',
  ),
  _DemoItem(
    title: 'Digital Marketing',
    description:
        "Learn online marketing strategies that you don't want to miss out on.",
    thumbnail: 'https://i.ytimg.com/vi/QGdYlqEc0s8/hqdefault.jpg',
    videoUrl: 'https://youtu.be/QGdYlqEc0s8',
  ),
  _DemoItem(
    title: 'Search Engine Optimization',
    description:
        "Use SEO techniques to raise your website's search engine rankings.",
    thumbnail: 'https://i.ytimg.com/vi/vTJXbtQ9odY/hqdefault.jpg',
    videoUrl: 'https://youtu.be/vTJXbtQ9odY',
  ),
];

// ══════════════════════════════════════════════════════════════════════════════
//  POPULAR SKILLS DATA
//  'keywords' — list of lowercase strings; ANY of them found in course title
//               means it's a match for that skill row.
// ══════════════════════════════════════════════════════════════════════════════

const _popularSkillsData = [
  {
    'title': 'AI',
    'skills': [
      {
        'name': 'ChatGPT',
        'learners': '5,462,840 learners',
        'keywords': ['chatgpt', 'chat gpt'],
      },
      {
        'name': 'Prompt Engineering',
        'learners': '3,210,500 learners',
        'keywords': ['prompt engineering', 'prompt'],
      },
      {
        'name': 'AI Agents',
        'learners': '1,890,320 learners',
        'keywords': ['ai agent', 'agentic', 'artificial intelligence'],
      },
    ],
  },
  {
    'title': 'Data Science',
    'skills': [
      {
        'name': 'Python',
        'learners': '50,176,801 learners',
        'keywords': ['python'],
      },
      {
        'name': 'Machine Learning',
        'learners': '12,340,210 learners',
        'keywords': ['machine learning', 'deep learning', 'ml'],
      },
      {
        'name': 'Data Analysis',
        'learners': '7,654,320 learners',
        'keywords': ['data analysis', 'data analytics', 'data science'],
      },
    ],
  },
  {
    'title': 'Development',
    'skills': [
      {
        'name': 'Web Development',
        'learners': '14,475,692 learners',
        'keywords': ['web development', 'web dev', 'full stack', 'fullstack'],
      },
      {
        'name': 'Mobile App Dev',
        'learners': '8,338,020 learners',
        'keywords': ['mobile app', 'flutter', 'react native', 'android', 'ios'],
      },
      {
        'name': 'Software Dev',
        'learners': '50,176,801 learners',
        'keywords': ['software development', 'software engineering', 'programming'],
      },
    ],
  },
  {
    'title': 'Design',
    'skills': [
      {
        'name': 'Graphic Design',
        'learners': '4,687,243 learners',
        'keywords': ['graphic design', 'graphic designing'],
      },
      {
        'name': 'UX Design',
        'learners': '2,150,373 learners',
        'keywords': ['ux design', 'ui design', 'ui/ux', 'user experience'],
      },
       {
  'name': 'Video & Audio Editing',
  'learners': '3,108,331 learners',
  'keywords': ['video editing', 'audio editing', 'video & audio editing'],
},
    ],
  },
];

// ══════════════════════════════════════════════════════════════════════════════
// REVIEWS DATA
// ══════════════════════════════════════════════════════════════════════════════

class _ReviewItem {
  final String review, name, role, initials;
  const _ReviewItem({
    required this.review,
    required this.name,
    required this.role,
    required this.initials,
  });
}

const _reviewsData = [
  _ReviewItem(
    review:
        'iTechSkill was rated in our 2025 graduate survey as one of the most comprehensive and practical online learning platforms for mastering AI, Data Science, and emerging technologies in general.',
    name: 'iTechSkill Alumni',
    role: '45,320 responses collected',
    initials: 'IA',
  ),
  _ReviewItem(
    review:
        'iTechSkill has revolutionized my career path completely. After finishing the AI Mastery course, I got a machine learning job with a 60% raise. The projects were the game-changers for me!',
    name: 'Sarah Zulfiqar',
    role: 'Senior ML Engineer at Microsoft',
    initials: 'SZ',
  ),
  _ReviewItem(
    review:
        'The practical learning and updated syllabus at iTechSkill have prepared me ideally for my current position. The trainers are practical experts, not mere lecturers. The best return on investment in education that I have ever had.',
    name: 'Jamshaid Ali',
    role: 'Cloud Solutions Architect at Amazon Web Services',
    initials: 'JA',
  ),
  _ReviewItem(
    review:
        'Through iTechSkill, we were able to fill the gap between innovative technology and necessary soft skills. The tool has played a pivotal role in speeding up our digital transformation journey.',
    name: 'Bakhtawar Waraich',
    role: 'Head of Learning & Development, North America at Deloitte Digital',
    initials: 'BW',
  ),
];

// ══════════════════════════════════════════════════════════════════════════════
// HOME TAB
// ══════════════════════════════════════════════════════════════════════════════

class HomeTab extends StatefulWidget {
  const HomeTab({Key? key}) : super(key: key);

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  Widget _notifTile(String emoji, String title, String body, String time) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF22013A),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  body,
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
                const SizedBox(height: 2),
                Text(
                  time,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF9B8DB0),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: _hDarkPurple,
      automaticallyImplyLeading: false,
      title: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: _hWhite,
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Center(
              child: Text(
                'iTS',
                style: TextStyle(
                  color: Color(0xFF3D1A6E),
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Text(
            'iTechSkill',
            style: TextStyle(
              color: _hWhite,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ],
      ),
      actions: [
       // ✅ AFTER — callback navigates to CoursesScreen
IconButton(
  icon: const Icon(Icons.headset_mic_outlined, color: _hWhite),
  tooltip: 'Contact Us',
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ContactScreen(
          onNavigateToCourses: () {
            Navigator.of(context).popUntil((route) => route.isFirst);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CoursesScreen()),
            );
          },
        ),
      ),
    );
  },
),
        IconButton(
          icon: const Icon(Icons.notifications_none, color: _hWhite),
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) => Dialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                insetPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 40,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(context).size.height * 0.55,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
                        child: Row(
                          children: const [
                            Icon(
                              Icons.notifications,
                              color: Color(0xFF4B0082),
                              size: 22,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Notifications',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF22013A),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Divider(height: 1),
                      Flexible(
                        child: SingleChildScrollView(
                          padding:
                              const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _notifTile(
                                '🎉',
                                'Welcome to iTechSkill!',
                                'Start exploring our courses today.',
                                '2 min ago',
                              ),
                              const Divider(),
                              _notifTile(
                                '📚',
                                'New Course Available',
                                'AI Engineer Agentic Track is now live!',
                                '1 hour ago',
                              ),
                              const Divider(),
                              _notifTile(
                                '💰',
                                'Special Offer!',
                                'Get 50% off on all courses this week.',
                                '3 hours ago',
                              ),
                              const Divider(),
                              _notifTile(
                                '🏆',
                                'Course Completed',
                                'You earned a certificate!',
                                'Yesterday',
                              ),
                            ],
                          ),
                        ),
                      ),
                      const Divider(height: 1),
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          'Close',
                          style: TextStyle(
                            color: Color(0xFF4B0082),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(48),
        child: Container(
          color: _hDarkPurple,
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search Anything...',
              hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
              prefixIcon: const Icon(
                Icons.search,
                size: 18,
                color: Colors.grey,
              ),
              filled: true,
              fillColor: _hWhite,
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24),
                borderSide: BorderSide.none,
              ),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) =>
                        const BrowseScreen(initialCategory: 'All')),
              );
            },
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _hWhite,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _HeroSlider(),
            const _SkillsSection(),
            const _AIEraSection(),
            const _DemoSection(),
            const _TrustedSection(),
            const _ReviewsSection(),
            const _CertSection(),
            const _TrendsSection(),
            const _PopularSkillsSection(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// SECTION 1 — HERO SLIDER
// ══════════════════════════════════════════════════════════════════════════════

class _HeroSlider extends StatefulWidget {
  const _HeroSlider();
  @override
  State<_HeroSlider> createState() => _HeroSliderState();
}

class _HeroSliderState extends State<_HeroSlider> {
  int _i = 0;
  Timer? _t;

  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(
      const Duration(seconds: 3),
      (_) => setState(() => _i = (_i + 1) % _heroSlides.length),
    );
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  void _go(int i) => setState(() => _i = i);

  @override
  Widget build(BuildContext context) {
    final s = _heroSlides[_i];
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2A043B), Color(0xFF4A0870), Color(0xFF868528)],
          stops: [0.0, 0.5, 1.0],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -70,
            right: -50,
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                    color: _hYellow.withOpacity(0.15), width: 2),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 56),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 480),
              transitionBuilder: (child, anim) => SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(-0.25, 0),
                  end: Offset.zero,
                ).animate(anim),
                child: FadeTransition(opacity: anim, child: child),
              ),
              child: _HeroCard(slide: s, key: ValueKey(_i)),
            ),
          ),
          Positioned(
            left: 0,
            bottom: 60,
            child: Center(
              child: _HArrow(
                onTap: () => _go(
                    (_i - 1 + _heroSlides.length) % _heroSlides.length),
                icon: Icons.chevron_left,
              ),
            ),
          ),
          Positioned(
            right: 0,
            bottom: 60,
            child: Center(
              child: _HArrow(
                onTap: () => _go((_i + 1) % _heroSlides.length),
                icon: Icons.chevron_right,
              ),
            ),
          ),
          Positioned(
            bottom: 12,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ...List.generate(
                  _heroSlides.length,
                  (i) => GestureDetector(
                    onTap: () => _go(i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: i == _i ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: i == _i
                            ? _hYellow
                            : _hWhite.withOpacity(0.35),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  '${_i + 1} / ${_heroSlides.length}',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: _hWhite.withOpacity(0.7),
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  final _HeroSlide slide;
  const _HeroCard({required this.slide, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
      decoration: BoxDecoration(
        color: _hWhite.withOpacity(0.97),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.28),
            blurRadius: 28,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: _hYellow,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              slide.badge,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: _hPurple,
                letterSpacing: 0.4,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            slide.title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1A1A2E),
              height: 1.25,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            slide.subtitle,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF555555),
              height: 1.6,
            ),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) =>
                        const BrowseScreen(initialCategory: 'All')),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: _hYellow,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                slide.cta,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: _hPurple,
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: _hYellow,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.12), blurRadius: 6),
              ],
            ),
            child: Text(
              slide.floatTag,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: _hPurple,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HArrow extends StatelessWidget {
  final VoidCallback onTap;
  final IconData icon;
  const _HArrow({required this.onTap, required this.icon});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          width: 40,
          height: 40,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: _hWhite.withOpacity(0.9),
            shape: BoxShape.circle,
            border: Border.all(color: _hPurple, width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Icon(icon, color: _hPurple, size: 24),
        ),
      );
}

// ══════════════════════════════════════════════════════════════════════════════
// SECTION 2 — SKILLS CAROUSEL
// ══════════════════════════════════════════════════════════════════════════════

class _SkillsSection extends StatefulWidget {
  const _SkillsSection();
  @override
  State<_SkillsSection> createState() => _SkillsSectionState();
}

class _SkillsSectionState extends State<_SkillsSection> {
  int _page = 0;
  static const int _perPage = 2;
  int get _maxPage => (_skillsData.length / _perPage).ceil() - 1;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 16, 12, 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF8F9FF), Color(0xFFF0F2FF)],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          ShaderMask(
            shaderCallback: (b) =>
                const LinearGradient(colors: [_hPurple, _hGold])
                    .createShader(b),
            child: const Text(
              'Future-proof your career with top skills training',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: _hWhite,
                height: 1.25,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'iTechSkill: Where ambition meets expertise. We train professionals to face tomorrow\'s challenges well-equipped.',
            style: TextStyle(
              fontSize: 12,
              color: Color(0xFF555555),
              height: 1.6,
            ),
          ),
          const SizedBox(height: 16),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 350),
            child: IntrinsicHeight(
              key: ValueKey(_page),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: List.generate(_perPage, (i) {
                  final idx = _page * _perPage + i;
                  if (idx >= _skillsData.length)
                    return const Expanded(child: SizedBox());
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(left: i == 0 ? 0 : 10),
                      child: _SkillCard(skill: _skillsData[idx]),
                    ),
                  );
                }),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (_page > 0)
                _CarouselBtn(
                  onTap: () => setState(() => _page--),
                  icon: Icons.chevron_left,
                ),
              const SizedBox(width: 8),
              ...List.generate(
                _maxPage + 1,
                (i) => GestureDetector(
                  onTap: () => setState(() => _page = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: i == _page ? 22 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i == _page
                          ? _hPurple
                          : const Color(0xFFDDDDDD),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              if (_page < _maxPage)
                _CarouselBtn(
                  onTap: () => setState(() => _page++),
                  icon: Icons.chevron_right,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// SKILL CARD
// ══════════════════════════════════════════════════════════════════════════════

class _SkillCard extends StatelessWidget {
  final _SkillItem skill;
  const _SkillCard({required this.skill});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _hWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.07), blurRadius: 16),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 18),
            decoration: BoxDecoration(
              color: skill.color,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Center(
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: _hWhite.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(skill.icon, color: _hWhite, size: 22),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  skill.title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: _hPurple,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  skill.description,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10,
                    color: _hGrey,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: _hPurple.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    skill.coursesCount,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: _hPurple,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            BrowseScreen(initialCategory: skill.title),
                      ),
                    );
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 9),
                    decoration: BoxDecoration(
                      color: skill.color,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'Explore',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: _hWhite,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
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
}

class _CarouselBtn extends StatelessWidget {
  final VoidCallback onTap;
  final IconData icon;
  const _CarouselBtn({required this.onTap, required this.icon});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: _hWhite,
            shape: BoxShape.circle,
            border: Border.all(
                color: const Color(0xFFE0E0E0), width: 1.5),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.07), blurRadius: 8),
            ],
          ),
          child: Icon(icon, size: 20, color: _hPurple),
        ),
      );
}

// ══════════════════════════════════════════════════════════════════════════════
// SECTION 3 — AI ERA
// ══════════════════════════════════════════════════════════════════════════════

class _AIEraSection extends StatelessWidget {
  const _AIEraSection();

  static const _features = [
    'Master Cutting-Edge AI Technologies',
    'Pass the Qualifying Tests of IT Industry',
    'Target AI Mentors with a Brain',
    'Accelerate Your Career Climbs in Technology',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _hPurple,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Reward your industry with a Self-paced AI Master from iTechSkill',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: _hWhite,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "From iTechSkill very personal Pro Plan — you can take sensitively exclusive content, created by AI's industry leader!",
            style: TextStyle(
              fontSize: 13,
              color: _hWhite.withOpacity(0.9),
              height: 1.6,
            ),
          ),
          const SizedBox(height: 14),
          ..._features.map(
            (f) => Padding(
              padding: const EdgeInsets.only(bottom: 9),
              child: Row(
                children: [
                  const Icon(Icons.check_circle_outline,
                      color: _hYellow, size: 16),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(f,
                        style: const TextStyle(
                            fontSize: 13, color: _hWhite)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PlansTab()),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 22, vertical: 13),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFF9F493), Color(0xFFFFDD57)],
                ),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: _hYellow.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Text(
                'Start Your Journey',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: _hPurple,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          RichText(
            text: TextSpan(
              text: 'Starting at ',
              style: TextStyle(
                  fontSize: 13, color: _hWhite.withOpacity(0.9)),
              children: const [
                TextSpan(
                  text: '\$9.00',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: _hYellow,
                  ),
                ),
                TextSpan(text: '/month'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// SECTION 4 — FREE DEMO CLASSES
// ══════════════════════════════════════════════════════════════════════════════

class _DemoSection extends StatefulWidget {
  const _DemoSection();

  @override
  State<_DemoSection> createState() => _DemoSectionState();
}

class _DemoSectionState extends State<_DemoSection> {
  int _currentIndex = 0;

  void _nextVideo() {
    if (_currentIndex < _demoData.length - 1)
      setState(() => _currentIndex++);
  }

  void _previousVideo() {
    if (_currentIndex > 0) setState(() => _currentIndex--);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 16, 12, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: const [
              Icon(Icons.play_circle_filled, color: Colors.red, size: 24),
              SizedBox(width: 8),
              Text(
                'Free Demo Classes',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A2E),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'No obligations involved — see for yourself what some of our courses are like!',
            style: TextStyle(fontSize: 12, color: _hGrey, height: 1.5),
          ),
          const SizedBox(height: 12),
          InkWell(
            onTap: () async {
              final Uri url = Uri.parse(
                  'https://www.youtube.com/@ArteAnalytics/playlists');
              if (await canLaunchUrl(url))
                await launchUrl(url, mode: LaunchMode.platformDefault);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.play_circle_fill, color: _hWhite, size: 16),
                  SizedBox(width: 6),
                  Text(
                    'See All Free Demo Classes on YouTube',
                    style: TextStyle(
                      color: _hWhite,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Stack(
            children: [
              SizedBox(
                width: double.infinity,
                child: _DemoCard(demo: _demoData[_currentIndex]),
              ),
              Positioned(
                left: 0,
                top: 0,
                bottom: 0,
                child: Center(
                  child: GestureDetector(
                    onTap: _previousVideo,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: _hWhite.withOpacity(0.9),
                        shape: BoxShape.circle,
                        border:
                            Border.all(color: _hPurple, width: 1.5),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Icon(Icons.chevron_left,
                          color: _hPurple, size: 24),
                    ),
                  ),
                ),
              ),
              Positioned(
                right: 0,
                top: 0,
                bottom: 0,
                child: Center(
                  child: GestureDetector(
                    onTap: _nextVideo,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: _hWhite.withOpacity(0.9),
                        shape: BoxShape.circle,
                        border:
                            Border.all(color: _hPurple, width: 1.5),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Icon(Icons.chevron_right,
                          color: _hPurple, size: 24),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_demoData.length, (index) {
              return GestureDetector(
                onTap: () => setState(() => _currentIndex = index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _currentIndex == index ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentIndex == index
                        ? _hPurple
                        : _hGrey.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              '${_currentIndex + 1} / ${_demoData.length}',
              style: const TextStyle(
                fontSize: 12,
                color: _hGrey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DemoCard extends StatelessWidget {
  final _DemoItem demo;
  const _DemoCard({required this.demo});

  Future<void> _launch() async {
    final Uri url = Uri.parse(demo.videoUrl);
    if (await canLaunchUrl(url))
      await launchUrl(url, mode: LaunchMode.platformDefault);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: _launch,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: _hWhite,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFD1D7DC)),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.06), blurRadius: 6),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(10)),
              child: Stack(
                children: [
                  Image.network(
                    demo.thumbnail,
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: double.infinity,
                      height: 200,
                      color: _hPurple,
                      child: const Center(
                        child: Icon(Icons.play_circle_outline,
                            color: _hWhite, size: 50),
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: Container(
                      color: Colors.black.withOpacity(0.22),
                      child: const Center(
                        child: Icon(Icons.play_arrow,
                            color: _hWhite, size: 48),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    demo.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1C1D1F),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    demo.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      color: _hGrey,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  InkWell(
                    onTap: _launch,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: _hPurple,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        'Watch Now',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: _hWhite,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TrustedSection extends StatelessWidget {
  const _TrustedSection();

  static const _companies = [
    {'name': 'EDUCATION', 'icon': Icons.menu_book},
    {'name': 'Enlighten', 'icon': Icons.lightbulb_outline},
    {'name': 'EDUCATON', 'icon': Icons.school},
    {'name': 'BrightMind\nAcademy', 'icon': Icons.psychology_outlined},
    {'name': 'SMART EDU', 'icon': Icons.auto_awesome_outlined},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
      decoration: BoxDecoration(
        color: const Color(0xFFF5EDB0),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            "Trusted by the Industry's Elite",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              fontStyle: FontStyle.italic,
              color: Color(0xFF22013A),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Join thousands of professionals and companies who have made iTechSkill their partner in corporate change.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: Color(0xFF555555),
              height: 1.6,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: _companies
                .map(
                  (c) => Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.6),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(c['icon'] as IconData,
                            color: const Color(0xFF22013A), size: 24),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        c['name'] as String,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF22013A),
                        ),
                      ),
                    ],
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 16),
          const Text(
            'Trusted by over multiple companies and hundreds of learners around the world',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Color(0xFF22013A),
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// REVIEWS SECTION
// ══════════════════════════════════════════════════════════════════════════════

class _ReviewsSection extends StatefulWidget {
  const _ReviewsSection();

  @override
  State<_ReviewsSection> createState() => _ReviewsSectionState();
}

class _ReviewsSectionState extends State<_ReviewsSection> {
  int _currentIndex = 0;

  void _prev() {
    if (_currentIndex > 0) setState(() => _currentIndex--);
  }

  void _next() {
    if (_currentIndex < _reviewsData.length - 1)
      setState(() => _currentIndex++);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      padding: const EdgeInsets.fromLTRB(16, 22, 16, 18),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE8E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'What Our Learners Say',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Color(0xFF22013A),
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Hear from professionals who transformed their careers with iTechSkill.',
            style: TextStyle(fontSize: 12, color: _hGrey, height: 1.5),
          ),
          const SizedBox(height: 16),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 350),
            transitionBuilder: (child, anim) => FadeTransition(
              opacity: anim,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0.1, 0),
                  end: Offset.zero,
                ).animate(anim),
                child: child,
              ),
            ),
            child: _ReviewCard(
              key: ValueKey(_currentIndex),
              review: _reviewsData[_currentIndex],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: _prev,
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: _currentIndex > 0
                        ? _hPurple
                        : const Color(0xFFDDDDDD),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.chevron_left,
                      color: _hWhite, size: 22),
                ),
              ),
              const SizedBox(width: 12),
              ...List.generate(
                _reviewsData.length,
                (i) => GestureDetector(
                  onTap: () => setState(() => _currentIndex = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: i == _currentIndex ? 22 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i == _currentIndex
                          ? _hPurple
                          : const Color(0xFFCCCCCC),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: _next,
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: _currentIndex < _reviewsData.length - 1
                        ? _hPurple
                        : const Color(0xFFDDDDDD),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.chevron_right,
                      color: _hWhite, size: 22),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Center(
            child: Text(
              '${_currentIndex + 1} / ${_reviewsData.length}',
              style: const TextStyle(
                fontSize: 11,
                color: _hGrey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final _ReviewItem review;
  const _ReviewCard({required this.review, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _hWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE8E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            '\u201C\u201C',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w900,
              color: Color(0xFF22013A),
              height: 0.8,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            review.review,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF333333),
              height: 1.6,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: _hPurple,
                child: Text(
                  review.initials,
                  style: const TextStyle(
                    color: _hWhite,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.name,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF22013A),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      review.role,
                      style: const TextStyle(
                        fontSize: 11,
                        color: _hGrey,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// SECTION 5 — CERTIFICATIONS
// ══════════════════════════════════════════════════════════════════════════════

class _CertSection extends StatelessWidget {
  const _CertSection();

  static const _certs = [
    {'name': 'Microsoft', 'sub': 'Cloud, Networking, Cybersecurity'},
    {'name': 'AWS', 'sub': 'Cloud, AI, Coding, Networking'},
    {'name': 'PMI', 'sub': 'Project & Program Management'},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0xFF2A043B), Color(0xFF868528)],
          stops: [0.2, 1.0],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Get certified and advance your career',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: _hWhite,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Perform well in certifications with expert training, in-depth practice tests, and special deals on certification vouchers.',
            style: TextStyle(
              fontSize: 12,
              color: _hWhite.withOpacity(0.88),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: _certs
                .map(
                  (c) => Expanded(
                    child: Container(
                      margin:
                          const EdgeInsets.symmetric(horizontal: 4),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: _hWhite,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            c['name']!,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              color: Color(0xFF3D1A6E),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            c['sub']!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 9,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// SECTION 6 — TRENDS REPORT
// ══════════════════════════════════════════════════════════════════════════════

class _TrendsSection extends StatelessWidget {
  const _TrendsSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Get Global Learning & Skills Trends Report 2026',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1C1D1F),
              height: 1.25,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'If you or your company are in need of assistance with change and AI transformation, you will find a guide in our annual report.',
            style: TextStyle(fontSize: 13, color: _hGrey, height: 1.6),
          ),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: () async {
              final Uri url = Uri.parse(
                  'https://www.youtube.com/@ArteAnalytics/playlists');
              if (await canLaunchUrl(url))
                await launchUrl(url, mode: LaunchMode.platformDefault);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF2A043B),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                'Download now →',
                style: TextStyle(
                  color: _hWhite,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            height: 150,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF2A043B), Color(0xFF7C1ABD)],
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.description_outlined,
                      color: _hWhite, size: 36),
                  SizedBox(height: 8),
                  Text(
                    '2026 Global Learning & Skills\nTrends Report',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _hWhite,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      height: 1.4,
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

// ══════════════════════════════════════════════════════════════════════════════
// SECTION 7 — POPULAR SKILLS SECTION
// FIX: matches courses by title keywords (case-insensitive) instead of slug/id
// ══════════════════════════════════════════════════════════════════════════════

class _PopularSkillsSection extends StatefulWidget {
  const _PopularSkillsSection();

  @override
  State<_PopularSkillsSection> createState() => _PopularSkillsSectionState();
}

class _PopularSkillsSectionState extends State<_PopularSkillsSection> {
  List<CourseItem> _allCourses = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadCourses();
  }

  Future<void> _loadCourses() async {
    try {
      final data = await fetchPrograms();
      if (!mounted) return;
      final all = [...data['professional']!, ...data['short']!];
      setState(() {
        _allCourses = all;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
    }
  }

  /// Finds the best matching course for a skill by checking if any of the
  /// skill's keywords appear (case-insensitive) in the course title.
  CourseItem? _findCourse(List<String> keywords) {
    final lowerKeywords = keywords.map((k) => k.toLowerCase()).toList();
    for (final course in _allCourses) {
      final titleLower = course.title.toLowerCase();
      for (final kw in lowerKeywords) {
        if (titleLower.contains(kw)) return course;
      }
    }
    return null;
  }

  void _onSkillTap(BuildContext context, Map<String, dynamic> skill) async {
    final skillName = skill['name'] as String;

    // ChatGPT always opens the dedicated web app
    if (skillName == 'ChatGPT') {
      final Uri url = Uri.parse('https://markazai.cloud');
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      }
      return;
    }

    final keywords =
        (skill['keywords'] as List<dynamic>).cast<String>();
    final course = _findCourse(keywords);

    if (course != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CourseDetailScreen(course: course),
        ),
      );
    } else {
      // Fallback: open browse screen filtered by skill name
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
              BrowseScreen(initialCategory: skillName),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return Container(
        margin: const EdgeInsets.fromLTRB(12, 8, 12, 8),
        padding: const EdgeInsets.symmetric(vertical: 32),
        decoration: BoxDecoration(
          color: const Color(0xFFE6ECF0),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Center(
          child: SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
                strokeWidth: 2, color: Color(0xFF22013A)),
          ),
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      padding: const EdgeInsets.fromLTRB(16, 22, 16, 22),
      decoration: BoxDecoration(
        color: const Color(0xFFE6ECF0),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Popular Skills',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: _hPurple,
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'ChatGPT is a top skill',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: Color(0xFF868528),
            ),
          ),
          const SizedBox(height: 5),
          GestureDetector(
            onTap: () async {
              final Uri url = Uri.parse('https://markazai.cloud');
              if (await canLaunchUrl(url)) {
                await launchUrl(url, mode: LaunchMode.externalApplication);
              }
            },
            child: const Text(
              'See ChatGPT courses ›',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: _hPurple,
              ),
            ),
          ),
          const SizedBox(height: 3),
          const Text(
            '5,462,840 learners',
            style: TextStyle(fontSize: 12, color: _hGrey),
          ),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CategoriesScreen()),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: _hWhite,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: _hPurple),
              ),
              child: const Text(
                'Show all trending skills ⤴',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: _hPurple,
                ),
              ),
            ),
          ),
          const SizedBox(height: 22),
          ...List.generate(
            (_popularSkillsData.length / 2).ceil(),
            (row) {
              final left = _popularSkillsData[row * 2];
              final right = row * 2 + 1 < _popularSkillsData.length
                  ? _popularSkillsData[row * 2 + 1]
                  : null;
              return Padding(
                padding: const EdgeInsets.only(bottom: 22),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _SkillCol(
                        data: left,
                        onSkillTap: _onSkillTap,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: right != null
                          ? _SkillCol(
                              data: right,
                              onSkillTap: _onSkillTap,
                            )
                          : const SizedBox(),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SkillCol extends StatelessWidget {
  final Map<String, dynamic> data;
  final void Function(BuildContext, Map<String, dynamic>) onSkillTap;

  const _SkillCol({required this.data, required this.onSkillTap});

  @override
  Widget build(BuildContext context) {
    final skills =
        (data['skills'] as List).cast<Map<String, dynamic>>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          data['title'] as String,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Color(0xFF868528),
          ),
        ),
        const SizedBox(height: 10),
        ...skills.map(
          (s) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => onSkillTap(context, s),
                  child: Text(
                    '${s['name']} ›',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: _hPurple,
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  s['learners'] as String,
                  style: const TextStyle(fontSize: 11, color: _hGrey),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// DEMOS SCREEN
// ══════════════════════════════════════════════════════════════════════════════

class _DemosScreen extends StatefulWidget {
  const _DemosScreen();

  @override
  State<_DemosScreen> createState() => _DemosScreenState();
}

class _DemosScreenState extends State<_DemosScreen> {
  int _currentIndex = 0;

  void _next() {
    if (_currentIndex < _demoData.length - 1) setState(() => _currentIndex++);
  }

  void _prev() {
    if (_currentIndex > 0) setState(() => _currentIndex--);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF22013A),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Free Demo Classes',
          style: TextStyle(
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'No obligations involved — see for yourself what some of our courses are like!',
              style: TextStyle(fontSize: 13, color: _hGrey, height: 1.5),
            ),
            const SizedBox(height: 12),
            InkWell(
              onTap: () async {
                final Uri url = Uri.parse(
                    'https://www.youtube.com/@ArteAnalytics/playlists');
                if (await canLaunchUrl(url))
                  await launchUrl(url, mode: LaunchMode.platformDefault);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.play_circle_fill, color: _hWhite, size: 16),
                    SizedBox(width: 6),
                    Text(
                      'See All Free Demo Classes on YouTube',
                      style: TextStyle(
                        color: _hWhite,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Stack(
              children: [
                _DemoCard(demo: _demoData[_currentIndex]),
                Positioned(
                  left: 0,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: GestureDetector(
                      onTap: _prev,
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: _hWhite.withOpacity(0.9),
                          shape: BoxShape.circle,
                          border: Border.all(color: _hPurple, width: 1.5),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: const Icon(Icons.chevron_left,
                            color: _hPurple, size: 24),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: GestureDetector(
                      onTap: _next,
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: _hWhite.withOpacity(0.9),
                          shape: BoxShape.circle,
                          border: Border.all(color: _hPurple, width: 1.5),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: const Icon(Icons.chevron_right,
                            color: _hPurple, size: 24),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_demoData.length, (i) {
                return GestureDetector(
                  onTap: () => setState(() => _currentIndex = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: _currentIndex == i ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _currentIndex == i
                          ? _hPurple
                          : _hGrey.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                '${_currentIndex + 1} / ${_demoData.length}',
                style: const TextStyle(
                  fontSize: 12,
                  color: _hGrey,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'All Demo Videos',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1A2E),
              ),
            ),
            const SizedBox(height: 12),
            ...List.generate(_demoData.length, (i) {
              final d = _demoData[i];
              return GestureDetector(
                onTap: () => setState(() => _currentIndex = i),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: _currentIndex == i
                        ? _hPurple.withOpacity(0.07)
                        : _hWhite,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: _currentIndex == i
                          ? _hPurple.withOpacity(0.3)
                          : const Color(0xFFE0E0E0),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          d.thumbnail,
                          width: 80,
                          height: 54,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            width: 80,
                            height: 54,
                            color: _hPurple,
                            child: const Icon(Icons.play_circle_outline,
                                color: _hWhite, size: 24),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              d.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: _currentIndex == i
                                    ? _hPurple
                                    : const Color(0xFF1C1D1F),
                                height: 1.3,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              d.description,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontSize: 11, color: _hGrey),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        Icons.play_circle_fill,
                        color: _currentIndex == i
                            ? _hPurple
                            : Colors.grey.shade400,
                        size: 28,
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// MENU TAB
// ══════════════════════════════════════════════════════════════════════════════

class MenuTab extends StatelessWidget {
  const MenuTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> items = [
      {
        'icon': Icons.play_lesson,
        'title': 'Courses',
        'sub': 'All available courses',
        'color': 0xFF3D1A6E,
      },
      {
        'icon': Icons.school,
        'title': 'Diplomas',
        'sub': 'Professional diploma programs',
        'color': 0xFF1a237e,
      },
      {
        'icon': Icons.verified,
        'title': 'Certifications',
        'sub': 'Microsoft, AWS, PMI',
        'color': 0xFF1b5e20,
      },
      {
        'icon': Icons.video_library,
        'title': 'Trending Videos',
        'sub': 'Free demo classes',
        'color': 0xFFb71c1c,
      },
      {
        'icon': Icons.local_offer,
        'title': 'Pricing',
        'sub': 'Starting at \$9/month',
        'color': 0xFF880e4f,
      },
      {
        'icon': Icons.work,
        'title': 'Get a Dream Job',
        'sub': 'Career placement support',
        'color': 0xFF1565C0,
      },
      {
        'icon': Icons.category,
        'title': 'Categories',
        'sub': 'Browse all course categories',
        'color': 0xFF5E1B8B,
      },
      {
        'icon': Icons.play_circle_fill,
        'title': 'Demo Classes',
        'sub': 'Watch free demo videos',
        'color': 0xFFB71C1C,
      },
    ];

    return Scaffold(
      backgroundColor: const Color.fromARGB(101, 190, 187, 186),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D1B4E),
        automaticallyImplyLeading: false,
        title: const Text(
          'Menu',
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.w700),
        ),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.1,
          ),
          itemCount: items.length,
          itemBuilder: (_, i) {
            final title = items[i]['title'].toString();
            final color = Color(items[i]['color'] as int);
            return GestureDetector(
              onTap: () => _navigateMenu(context, title),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: color.withOpacity(0.1),
                      child: Icon(
                        items[i]['icon'] as IconData,
                        color: color,
                        size: 28,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Padding(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        items[i]['sub'].toString(),
                        style: const TextStyle(
                            fontSize: 11, color: Colors.grey),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _navigateMenu(BuildContext context, String title) {
    switch (title) {
      case 'Courses':
        Navigator.push(context,
            MaterialPageRoute(builder: (_) => const CoursesScreen()));
        break;
      case 'Diplomas':
        Navigator.push(context,
            MaterialPageRoute(builder: (_) => const DiplomasScreen()));
        break;
      case 'Certifications':
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => const CertificationScreen()));
        break;
      case 'Trending Videos':
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => const trending.TrendingCourses()));
        break;
      case 'Pricing':
        Navigator.push(context,
            MaterialPageRoute(builder: (_) => const PlansTab()));
        break;
      case 'Get a Dream Job':
        Navigator.push(context,
            MaterialPageRoute(builder: (_) => const CareersScreen()));
        break;
      case 'Categories':
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => const CategoriesScreen()));
        break;
      case 'Demo Classes':
        Navigator.push(context,
            MaterialPageRoute(builder: (_) => const _DemosScreen()));
        break;
      default:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('🚧 $title screen coming soon!'),
            backgroundColor: const Color(0xFF3D1A5B),
            behavior: SnackBarBehavior.floating,
          ),
        );
    }
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// PLANS TAB
// ══════════════════════════════════════════════════════════════════════════════

class PlansTab extends StatelessWidget {
  const PlansTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D1B4E),
        title: const Text(
          'Pricing Plans',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
        centerTitle: false,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: const FeeStructure(),
    );
  }
}
 
class AccountTab extends StatefulWidget {
  const AccountTab({Key? key}) : super(key: key);
 
  @override
  _AccountTabState createState() => _AccountTabState();
}
 
class _AccountTabState extends State<AccountTab> {
  bool _isLoggedIn = false;
  bool _isLoading = true;
  String _userName = '';
  String _userEmail = '';
 
  @override
  void initState() {
    super.initState();
    _checkLogin();
  }
 
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _checkLogin();
  }
 
  Future<void> _checkLogin() async {
    try {
      // Replace with your actual ApiService calls
      // final String? token = await ApiService.getToken();
      // final Map<String, dynamic>? userData = await ApiService.getUserData();
      final String? token = null; // placeholder
      final Map<String, dynamic>? userData = null; // placeholder
      if (mounted) {
        setState(() {
          _isLoggedIn = token != null && token.isNotEmpty;
          _userName =
              userData?['name']?.toString() ??
              userData?['fullName']?.toString() ??
              '';
          _userEmail = userData?['email']?.toString() ?? '';
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoggedIn = false;
          _isLoading = false;
        });
      }
    }
  }
 
  void _openDashboard() {
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(
    //     builder: (_) => DashboardScreen(userEmail: _userEmail, userName: _userName),
    //   ),
    // ).then((_) => _checkLogin());
  }
 
  Future<void> _logout() async {
    // await ApiService.clearUserData();
    if (mounted) {
      setState(() {
        _isLoggedIn = false;
        _userName = '';
        _userEmail = '';
      });
    }
  }
 
  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: Color(0xFF3D1A6E)),
        ),
      );
    }
 
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D1B4E),
        title: const Text('My Account', style: TextStyle(color: Colors.white)),
        actions: [
          if (_isLoggedIn)
            IconButton(
              icon: const Icon(Icons.logout, color: Colors.white),
              tooltip: 'Logout',
              onPressed: _logout,
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (_isLoggedIn) _buildLoggedInProfile(),
            if (!_isLoggedIn) _buildSignInSection(),
            const SizedBox(height: 24),
            _buildLearningReminders(),
            const SizedBox(height: 24),
            _buildSectionHeader(
              icon: Icons.help_outline,
              title: 'Help & Support',
              color: const Color(0xFF2D1B4E),
            ),
            const SizedBox(height: 12),
            _buildHelpSupport(),
            const SizedBox(height: 24),
            _buildSectionHeader(
              icon: Icons.info_outline,
              title: 'About iTechSkill',
              color: const Color(0xFF6B3F2A),
            ),
            const SizedBox(height: 12),
            _buildAboutSection(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
 
  Widget _buildLoggedInProfile() {
    return GestureDetector(
      onTap: _openDashboard,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF3D1A6E), Color(0xFF6B3F2A)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 28,
              backgroundColor: Colors.white24,
              child: Icon(Icons.person, color: Colors.white, size: 32),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _userName.isEmpty ? 'Student' : _userName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    _userEmail.isEmpty ? 'iTechSkill Student' : _userEmail,
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'View Dashboard',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(Icons.arrow_forward_ios, color: Colors.white, size: 10),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.white70, size: 24),
          ],
        ),
      ),
    );
  }
 
  Widget _buildSignInSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF3D1A6E), Color(0xFF6B3F2A)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          const Icon(Icons.account_circle, size: 60, color: Colors.white),
          const SizedBox(height: 12),
          const Text(
            'Welcome to iTechSkill',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Sign in to access your courses and track your progress',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(builder: (_) => const LoginScreen()),
              // ).then((_) => _checkLogin());
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF3D1A6E),
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Sign In', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
 
  Widget _buildSectionHeader({
    required IconData icon,
    required String title,
    required Color color,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color),
        ),
      ],
    );
  }
 
  Widget _buildLearningReminders() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: InkWell(
        onTap: () {
          // Navigator.push(context, MaterialPageRoute(builder: (_) => LearningRemindersScreen()));
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF3D1A6E).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.notifications_active, color: Color(0xFF3D1A6E), size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Learning Reminders',
                      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16, color: Color(0xFF1A1A1A)),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Set up notifications to stay on track',
                      style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.grey, size: 24),
            ],
          ),
        ),
      ),
    );
  }
 
  Widget _buildHelpSupport() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          _supportTile(
            icon: Icons.help_center,
            title: 'Frequently Asked Questions',
            subtitle: 'Find answers to common questions',
            onTap: () {
              // Navigator.push(context, MaterialPageRoute(builder: (_) => const FaqScreen()));
            },
          ),
          const Divider(height: 1),
          _supportTile(
            icon: Icons.support_agent,
            title: 'Help Center',
            subtitle: 'Browse help topics and get support',
            onTap: () {
              // Navigator.push(context, MaterialPageRoute(builder: (_) => const HelpCenterScreen()));
            },
          ),
          const Divider(height: 1),
          _supportTile(
            icon: Icons.share,
            title: 'Share the App',
            subtitle: 'Invite friends to join iTechSkill',
            onTap: _shareApp,
          ),
        ],
      ),
    );
  }
 
  Widget _supportTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFF2D1B4E).withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: const Color(0xFF2D1B4E), size: 20),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
      onTap: onTap,
    );
  }
 
  Widget _buildAboutSection() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          _aboutTile(
            icon: Icons.info,
            title: 'About iTechSkill',
            subtitle: 'Learn more about our mission',
            onTap: () {
              // Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutUsScreen()));
            },
          ),
          const Divider(height: 1),
          _aboutTile(
            icon: Icons.privacy_tip,
            title: 'Privacy Policy',
            subtitle: 'How we protect your data',
            onTap: () {
              // Navigator.push(context, MaterialPageRoute(builder: (_) => const PrivacyScreen()));
            },
          ),
          const Divider(height: 1),
          _aboutTile(
            icon: Icons.description,
            title: 'Terms of Service',
            subtitle: 'Read our terms and conditions',
            onTap: () {
              // Navigator.push(context, MaterialPageRoute(builder: (_) => const TermsPage()));
            },
          ),
          const Divider(height: 1),
          _aboutTile(
            icon: Icons.apps,
            title: 'Other Social Apps',
            subtitle: 'Connect with us on social media',
            onTap: _showSocialApps,
          ),
        ],
      ),
    );
  }
 
  Widget _aboutTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFF6B3F2A).withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: const Color(0xFF6B3F2A), size: 20),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
      onTap: onTap,
    );
  }
 
  // ─────────────────────────────────────────────────────────────────────────────
  // SHARE APP — triggers the native OS share sheet
  // ─────────────────────────────────────────────────────────────────────────────
  void _shareApp() {
    const String shareText =
        'Join me on iTechSkill — the best platform for learning tech skills!\nhttps://itechskill.com';
    try {
      Share.share(shareText, subject: 'Learn with iTechSkill');
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not share the app. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
 
  // ─────────────────────────────────────────────────────────────────────────────
  // SOCIAL APPS bottom sheet — uses official CDN logo URLs (no local assets needed)
  // ─────────────────────────────────────────────────────────────────────────────
 
  /// Official logo image URLs for each platform.
  /// These are served from each platform's own CDN or widely-used public sources.
  static const List<Map<String, dynamic>> _socialApps = [
    {
      'name': 'Facebook',
      'color': Color(0xFF1877F2),
      'logoUrl': 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/05/Facebook_Logo_%282019%29.png/240px-Facebook_Logo_%282019%29.png',
      'webUrl': 'https://www.facebook.com/profile.php?id=61586540587111',
      'androidPackage': 'com.facebook.katana',
      'iosScheme': 'fb://profile/61586540587111',
    },
    {
      'name': 'Instagram',
      'color': Color(0xFFE1306C),
      'logoUrl': 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a5/Instagram_icon.png/240px-Instagram_icon.png',
      'webUrl': 'https://www.instagram.com/itech_skill/',
      'androidPackage': 'com.instagram.android',
      'iosScheme': 'instagram://user?username=itech_skill',
    },
    {
      'name': 'LinkedIn',
      'color': Color(0xFF0A66C2),
      'logoUrl': 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/ca/LinkedIn_logo_initials.png/240px-LinkedIn_logo_initials.png',
      'webUrl': 'https://www.linkedin.com/company/itechskill',
      'androidPackage': 'com.linkedin.android',
      'iosScheme': 'linkedin://company/itechskill',
    },
    {
      'name': 'YouTube',
      'color': Color(0xFFFF0000),
      'logoUrl': 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/09/YouTube_full-color_icon_%282017%29.svg/240px-YouTube_full-color_icon_%282017%29.svg.png',
      'webUrl': 'https://www.youtube.com/@itechskill-6',
      'androidPackage': 'com.google.android.youtube',
      'iosScheme': 'youtube://www.youtube.com/@itechskill-6',
    },
    {
      'name': 'Pinterest',
      'color': Color(0xFFE60023),
      'logoUrl': 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/08/Pinterest-logo.png/240px-Pinterest-logo.png',
      'webUrl': 'https://www.pinterest.com/itechskill/',
      'androidPackage': 'com.pinterest',
      'iosScheme': 'pinterest://user/itechskill',
    },
    {
      'name': 'TikTok',
      'color': Color(0xFF010101),
      'logoUrl': 'https://upload.wikimedia.org/wikipedia/en/thumb/a/a9/TikTok_logo.svg/240px-TikTok_logo.svg.png',
      'webUrl': 'https://www.tiktok.com/@itechskill',
      'androidPackage': 'com.zhiliaoapp.musically',
      'iosScheme': 'tiktok://user?username=itechskill',
    },
    {
      'name': 'WhatsApp',
      'color': Color(0xFF25D366),
      'logoUrl': 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6b/WhatsApp.svg/240px-WhatsApp.svg.png',
      'webUrl': 'https://wa.me/1234567890',
      'androidPackage': 'com.whatsapp',
      'iosScheme': 'whatsapp://send?phone=1234567890',
    },
    {
      'name': 'Telegram',
      'color': Color(0xFF0088CC),
      'logoUrl': 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/82/Telegram_logo.svg/240px-Telegram_logo.svg.png',
      'webUrl': 'https://t.me/itechskill',
      'androidPackage': 'org.telegram.messenger',
      'iosScheme': 'tg://resolve?domain=itechskill',
    },
    {
      'name': 'X (Twitter)',
      'color': Color(0xFF000000),
      'logoUrl': 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/53/X_logo_2023_original.svg/240px-X_logo_2023_original.svg.png',
      'webUrl': 'https://twitter.com/itechskill',
      'androidPackage': 'com.twitter.android',
      'iosScheme': 'twitter://user?screen_name=itechskill',
    },
  ];
 
  void _showSocialApps() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // drag handle
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Connect With Us',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D1B4E),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Follow us on social media for updates',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
              const SizedBox(height: 24),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 0.9,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: _socialApps.length,
                itemBuilder: (context, index) {
                  final app = _socialApps[index];
                  return _SocialAppTile(
                    name: app['name'] as String,
                    color: app['color'] as Color,
                    logoUrl: app['logoUrl'] as String,
                    webUrl: app['webUrl'] as String,
                    androidPackage: app['androidPackage'] as String,
                    iosScheme: app['iosScheme'] as String,
                    onTapped: () => Navigator.pop(context),
                  );
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
 
// ─────────────────────────────────────────────────────────────────────────────
// Individual social icon tile — stateless, handles its own launch logic
// ─────────────────────────────────────────────────────────────────────────────
class _SocialAppTile extends StatelessWidget {
  final String name;
  final Color color;
  final String logoUrl;
  final String webUrl;
  final String androidPackage;
  final String iosScheme;
  final VoidCallback onTapped;
 
  const _SocialAppTile({
    required this.name,
    required this.color,
    required this.logoUrl,
    required this.webUrl,
    required this.androidPackage,
    required this.iosScheme,
    required this.onTapped,
  });
 
  Future<void> _launch(BuildContext context) async {
    onTapped(); // close the sheet first
 
    bool opened = false;
 
    // 1️⃣  Try native app URI scheme
    final String nativeScheme = Theme.of(context).platform == TargetPlatform.iOS
        ? iosScheme
        : '$androidPackage://';
 
    try {
      final Uri nativeUri = Uri.parse(nativeScheme);
      if (await canLaunchUrl(nativeUri)) {
        await launchUrl(nativeUri, mode: LaunchMode.externalApplication);
        opened = true;
      }
    } catch (_) {}
 
    // 2️⃣  Fallback to web URL
    if (!opened) {
      try {
        final Uri webUri = Uri.parse(webUrl);
        if (await canLaunchUrl(webUri)) {
          await launchUrl(webUri, mode: LaunchMode.externalApplication);
          opened = true;
        }
      } catch (_) {}
    }
 
    // 3️⃣  If everything failed, show snack with copy option
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Cannot open $name. Install the app or check your connection.'),
          backgroundColor: Colors.red,
          action: SnackBarAction(
            label: 'Copy Link',
            onPressed: () {
              Clipboard.setData(ClipboardData(text: webUrl));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Link copied to clipboard'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
          ),
        ),
      );
    }
  }
 
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _launch(context),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: color.withOpacity(0.25), width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.12),
                  spreadRadius: 1,
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: ClipOval(
              child: Image.network(
                logoUrl,
                width: 64,
                height: 64,
                fit: BoxFit.contain,
                // padding so the logo doesn't touch the circle edge
                frameBuilder: (ctx, child, frame, _) => Padding(
                  padding: const EdgeInsets.all(10),
                  child: child,
                ),
                loadingBuilder: (ctx, child, progress) {
                  if (progress == null) return child;
                  // Show a colored placeholder while loading
                  return Container(
                    color: color.withOpacity(0.08),
                    child: Center(
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: color,
                        ),
                      ),
                    ),
                  );
                },
                errorBuilder: (ctx, error, stack) {
                  // Fallback: colored circle with first letter
                  return Container(
                    color: color,
                    child: Center(
                      child: Text(
                        name[0],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            name,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1A1A1A),
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}