
// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:itechskill_app/screens/loginscreen.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'guest_screen.dart';

// // ─────────────────────────────────────────────
// // Social media data
// // ─────────────────────────────────────────────

// class _SocialItem {
//   final String name;
//   final Color color;
//   final String logoUrl;
//   final String webUrl;

//   const _SocialItem({
//     required this.name,
//     required this.color,
//     required this.logoUrl,
//     required this.webUrl,
//   });
// }

// const List<_SocialItem> _socialLinks = [
//   _SocialItem(
//     name: 'Facebook',
//     color: Color(0xFF1877F2),
//     logoUrl:
//         'https://upload.wikimedia.org/wikipedia/commons/thumb/0/05/Facebook_Logo_%282019%29.png/240px-Facebook_Logo_%282019%29.png',
//     webUrl: 'https://www.facebook.com/profile.php?id=61586540587111',
//   ),
//   _SocialItem(
//     name: 'WhatsApp',
//     color: Color(0xFF25D366),
//     logoUrl:
//         'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6b/WhatsApp.svg/240px-WhatsApp.svg.png',
//     webUrl: 'https://wa.me/1234567890',
//   ),
//   _SocialItem(
//     name: 'YouTube',
//     color: Color(0xFFFF0000),
//     logoUrl:
//         'https://upload.wikimedia.org/wikipedia/commons/thumb/0/09/YouTube_full-color_icon_%282017%29.svg/240px-YouTube_full-color_icon_%282017%29.svg.png',
//     webUrl: 'https://www.youtube.com/@itechskill-6',
//   ),
//   _SocialItem(
//     name: 'Instagram',
//     color: Color(0xFFE1306C),
//     logoUrl:
//         'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a5/Instagram_icon.png/240px-Instagram_icon.png',
//     webUrl: 'https://www.instagram.com/itech_skill/',
//   ),
//   _SocialItem(
//     name: 'TikTok',
//     color: Color(0xFF000000),
//     logoUrl:
//         'https://upload.wikimedia.org/wikipedia/en/thumb/a/a9/TikTok_logo.svg/240px-TikTok_logo.svg.png',
//     webUrl: 'https://www.tiktok.com/@itechskill',
//   ),
// ];

// Future<void> _launchSocial(_SocialItem social) async {
//   final webUrl = Uri.parse(social.webUrl);
//   if (await canLaunchUrl(webUrl)) {
//     await launchUrl(webUrl, mode: LaunchMode.externalApplication);
//   }
// }

// // ─────────────────────────────────────────────
// // Slide data — real network images
// // ─────────────────────────────────────────────

// class _SlideData {
//   final String imageUrl;
//   final String title;
//   final String subtitle;

//   const _SlideData({
//     required this.imageUrl,
//     required this.title,
//     required this.subtitle,
//   });
// }

// const List<_SlideData> _slides = [
//   _SlideData(
//     imageUrl:
//         'https://images.unsplash.com/photo-1461749280684-dccba630e2f6?w=800&q=80',
//     title: 'Learn to Code',
//     subtitle: 'Master programming with expert-led courses',
//   ),
//   _SlideData(
//     imageUrl:
//         'https://images.unsplash.com/photo-1588702547919-26089e690ecc?w=800&q=80',
//     title: 'Design & Creativity',
//     subtitle: 'Bring your ideas to life with design skills',
//   ),
//   _SlideData(
//     imageUrl:
//         'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?w=800&q=80',
//     title: 'Learn Together',
//     subtitle: 'Join thousands of students worldwide',
//   ),
//   _SlideData(
//     imageUrl:
//         'https://images.unsplash.com/photo-1434030216411-0b793f4b4173?w=800&q=80',
//     title: 'Study Anywhere',
//     subtitle: 'Flexible learning that fits your schedule',
//   ),
// ];

// // ─────────────────────────────────────────────
// // Main Onboarding Screen
// // ─────────────────────────────────────────────

// class OnboardingScreen extends StatefulWidget {
//   const OnboardingScreen({super.key});

//   @override
//   State<OnboardingScreen> createState() => _OnboardingScreenState();
// }

// class _OnboardingScreenState extends State<OnboardingScreen> {
//   final PageController _pageController = PageController();
//   int _currentPage = 0;
//   Timer? _autoTimer;

//   @override
//   void initState() {
//     super.initState();
//     _startAutoPlay();
//   }

//   void _startAutoPlay() {
//     _autoTimer = Timer.periodic(const Duration(seconds: 3), (_) {
//       final next = (_currentPage + 1) % _slides.length;
//       _pageController.animateToPage(
//         next,
//         duration: const Duration(milliseconds: 700),
//         curve: Curves.easeInOut,
//       );
//     });
//   }

//   @override
//   void dispose() {
//     _autoTimer?.cancel();
//     _pageController.dispose();
//     super.dispose();
//   }

//   void _onPageChanged(int index) {
//     setState(() => _currentPage = index);
//   }

//   void _onBrowse() {
//     _autoTimer?.cancel();
//     Navigator.of(context).push(
//       MaterialPageRoute(builder: (_) => GuestScreen()),
//     );
//   }

//   void _onSignIn() {
//     _autoTimer?.cancel();
//     Navigator.of(context).push(
//       MaterialPageRoute(builder: (_) => LoginScreen()),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;

//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Column(
//           children: [
//             // ── 1. Social Icons ──────────────────────────────────
//             const SizedBox(height: 14),
//             _buildSocialBar(),
//             const SizedBox(height: 14),

//             // ── 2. Auto-scrolling image carousel ────────────────
//             _buildCarousel(size),

//             // ── 3. Slide title + subtitle ────────────────────────
//             const SizedBox(height: 20),
//             _buildSlideText(),

//             const Spacer(),

//             // ── 4. Dot indicators ────────────────────────────────
//             _buildDots(),
//             const SizedBox(height: 20),

//             // ── 5. Buttons ───────────────────────────────────────
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 24),
//               child: _buildButtons(),
//             ),
//             const SizedBox(height: 14),

//             // ── 6. Home indicator bar ────────────────────────────
//             Container(
//               width: 100,
//               height: 3.5,
//               decoration: BoxDecoration(
//                 color: Colors.black.withOpacity(0.12),
//                 borderRadius: BorderRadius.circular(2),
//               ),
//             ),
//             const SizedBox(height: 10),
//           ],
//         ),
//       ),
//     );
//   }

//   // ── Social icons row ──────────────────────────────────────
//   Widget _buildSocialBar() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: _socialLinks.map((social) {
//         return GestureDetector(
//           onTap: () => _launchSocial(social),
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 10),
//             child: Container(
//               width: 38,
//               height: 38,
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 shape: BoxShape.circle,
//                 boxShadow: [
//                   BoxShadow(
//                     color: social.color.withOpacity(0.22),
//                     blurRadius: 8,
//                     spreadRadius: 0,
//                     offset: const Offset(0, 3),
//                   ),
//                 ],
//                 border: Border.all(
//                   color: social.color.withOpacity(0.15),
//                   width: 1.2,
//                 ),
//               ),
//               child: ClipOval(
//                 child: Image.network(
//                   social.logoUrl,
//                   width: 38,
//                   height: 38,
//                   fit: BoxFit.cover,
//                   loadingBuilder: (_, child, progress) {
//                     if (progress == null) return child;
//                     return Center(
//                       child: SizedBox(
//                         width: 14,
//                         height: 14,
//                         child: CircularProgressIndicator(
//                           strokeWidth: 1.5,
//                           color: social.color,
//                         ),
//                       ),
//                     );
//                   },
//                   errorBuilder: (_, __, ___) => Container(
//                     color: social.color.withOpacity(0.1),
//                     child: Center(
//                       child: Text(
//                         social.name[0],
//                         style: TextStyle(
//                           color: social.color,
//                           fontSize: 15,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }

//   // ── Image carousel (42% of screen height) ────────────────
//   Widget _buildCarousel(Size size) {
//     final carouselHeight = size.height * 0.42;

//     return SizedBox(
//       height: carouselHeight,
//       child: PageView.builder(
//         controller: _pageController,
//         onPageChanged: _onPageChanged,
//         itemCount: _slides.length,
//         itemBuilder: (_, index) {
//           return _CarouselSlide(slide: _slides[index]);
//         },
//       ),
//     );
//   }

//   // ── Slide title + subtitle ────────────────────────────────
//   Widget _buildSlideText() {
//     return AnimatedSwitcher(
//       duration: const Duration(milliseconds: 400),
//       transitionBuilder: (child, animation) => FadeTransition(
//         opacity: animation,
//         child: SlideTransition(
//           position: Tween<Offset>(
//             begin: const Offset(0, 0.12),
//             end: Offset.zero,
//           ).animate(animation),
//           child: child,
//         ),
//       ),
//       child: Padding(
//         key: ValueKey(_currentPage),
//         padding: const EdgeInsets.symmetric(horizontal: 28),
//         child: Column(
//           children: [
//             Text(
//               _slides[_currentPage].title,
//               textAlign: TextAlign.center,
//               style: const TextStyle(
//                 fontFamily: 'Georgia',
//                 fontSize: 22,
//                 fontWeight: FontWeight.w700,
//                 color: Color(0xFF1A1A1A),
//                 height: 1.2,
//               ),
//             ),
//             const SizedBox(height: 7),
//             Text(
//               _slides[_currentPage].subtitle,
//               textAlign: TextAlign.center,
//               style: const TextStyle(
//                 fontSize: 13,
//                 fontWeight: FontWeight.w400,
//                 color: Color(0xFF777777),
//                 height: 1.5,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ── Dot indicators ────────────────────────────────────────
//   Widget _buildDots() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: List.generate(
//         _slides.length,
//         (i) => AnimatedContainer(
//           duration: const Duration(milliseconds: 350),
//           curve: Curves.easeInOut,
//           margin: const EdgeInsets.symmetric(horizontal: 3),
//           width: i == _currentPage ? 22 : 7,
//           height: 7,
//           decoration: BoxDecoration(
//             color: i == _currentPage
//                 ? const Color(0xFF3D1A6E)
//                 : const Color(0xFFDDDDDD),
//             borderRadius:
//                 BorderRadius.circular(i == _currentPage ? 3.5 : 50),
//           ),
//         ),
//       ),
//     );
//   }

//   // ── Buttons ───────────────────────────────────────────────
//   Widget _buildButtons() {
//     return Column(
//       children: [
//         SizedBox(
//           width: double.infinity,
//           height: 50,
//           child: ElevatedButton(
//             onPressed: _onSignIn,
//             style: ElevatedButton.styleFrom(
//               backgroundColor: const Color(0xFF2D1B4E),
//               foregroundColor: Colors.white,
//               elevation: 0,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(13),
//               ),
//             ),
//             child: const Text(
//               'Sign In',
//               style: TextStyle(
//                 fontSize: 15,
//                 fontWeight: FontWeight.w600,
//                 letterSpacing: 0.3,
//               ),
//             ),
//           ),
//         ),
//         const SizedBox(height: 10),
//         SizedBox(
//           width: double.infinity,
//           height: 50,
//           child: OutlinedButton(
//             onPressed: _onBrowse,
//             style: OutlinedButton.styleFrom(
//               foregroundColor: const Color(0xFF2D1B4E),
//               side: const BorderSide(color: Color(0xFF2D1B4E), width: 1.5),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(13),
//               ),
//             ),
//             child: const Text(
//               'Browse as Guest',
//               style: TextStyle(
//                 fontSize: 15,
//                 fontWeight: FontWeight.w600,
//                 letterSpacing: 0.3,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// // ─────────────────────────────────────────────
// // Individual carousel slide
// // ─────────────────────────────────────────────

// class _CarouselSlide extends StatelessWidget {
//   final _SlideData slide;
//   const _CarouselSlide({required this.slide});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       // Side padding so next/prev slides peek at edges
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(20),
//         child: Stack(
//           fit: StackFit.expand,
//           children: [
//             // Background image
//             Image.network(
//               slide.imageUrl,
//               fit: BoxFit.cover,
//               loadingBuilder: (_, child, progress) {
//                 if (progress == null) return child;
//                 return Container(
//                   color: const Color(0xFFF0EBF8),
//                   child: const Center(
//                     child: CircularProgressIndicator(
//                       color: Color(0xFF3D1A6E),
//                       strokeWidth: 2,
//                     ),
//                   ),
//                 );
//               },
//               errorBuilder: (_, __, ___) => Container(
//                 decoration: const BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [Color(0xFF3D1A6E), Color(0xFF6A3BA5)],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                 ),
//                 child: const Center(
//                   child: Icon(Icons.image_not_supported_outlined,
//                       color: Colors.white54, size: 40),
//                 ),
//               ),
//             ),
//             // Bottom gradient overlay
//             Positioned(
//               bottom: 0,
//               left: 0,
//               right: 0,
//               height: 70,
//               child: Container(
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     begin: Alignment.bottomCenter,
//                     end: Alignment.topCenter,
//                     colors: [
//                       Colors.black.withOpacity(0.3),
//                       Colors.transparent,
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }



import 'dart:async';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:itechskill_app/screens/loginscreen.dart';
import 'package:url_launcher/url_launcher.dart';
import 'guest_screen.dart';

// ─────────────────────────────────────────────
// Social media data — uses FontAwesome icons
// ─────────────────────────────────────────────

class _SocialItem {
  final String name;
  final IconData? icon;        // Changed from FaIconData to IconData
  final Color? color;          // This is the main color
  final Color? bgColor;        // ADD THIS - for background color
  final String webUrl;

  const _SocialItem({
    required this.name,
    this.icon,
    this.color,
    this.bgColor,              // ADD THIS
    required this.webUrl,
  });
}

const List<_SocialItem> _socialLinks = [
  _SocialItem(
    name: 'Facebook',
    color: Color(0xFF1877F2),
    bgColor: Color(0xFF1877F2),    // ADD THIS
    icon: FontAwesomeIcons.facebookF,
    webUrl: 'https://www.facebook.com/profile.php?id=61586540587111',
  ),
  _SocialItem(
    name: 'WhatsApp',
    color: Color(0xFF25D366),
    bgColor: Color(0xFF25D366),    // ADD THIS
    icon: FontAwesomeIcons.whatsapp,
    webUrl: 'https://wa.me/1234567890',
  ),
  _SocialItem(
    name: 'YouTube',
    color: Color(0xFFFF0000),
    bgColor: Color(0xFFFF0000),    // ADD THIS
    icon: FontAwesomeIcons.youtube,
    webUrl: 'https://www.youtube.com/@itechskill-6',
  ),
  _SocialItem(
    name: 'Instagram',
    color: Color(0xFFE1306C),
    bgColor: Color(0xFFE1306C),    // ADD THIS
    icon: FontAwesomeIcons.instagram,
    webUrl: 'https://www.instagram.com/itech_skill/',
  ),
  _SocialItem(
    name: 'TikTok',
    color: Color(0xFF010101),
    bgColor: Color(0xFF010101),    // ADD THIS
    icon: FontAwesomeIcons.tiktok,
    webUrl: 'https://www.tiktok.com/@itechskill',
  ),
];

Future<void> _launchSocial(_SocialItem social) async {
  final uri = Uri.parse(social.webUrl);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}

// ─────────────────────────────────────────────
// Slide data
// ─────────────────────────────────────────────

class _SlideData {
  final String imageUrl;
  final String title;
  final String subtitle;

  const _SlideData({
    required this.imageUrl,
    required this.title,
    required this.subtitle,
  });
}

const List<_SlideData> _slides = [
  _SlideData(
    imageUrl:
        'assets/images/image0.jpg',
    title: 'Learn to Code',
    subtitle: 'Master programming with expert-led courses',
  ),
   _SlideData(
    imageUrl:
        'assets/images/image1.jpg',
    title: 'Learn to Code',
    subtitle: 'Master programming with expert-led courses',
  ),
  _SlideData(
    imageUrl:
        'assets/images/image2.jpg',
    title: 'Design & Creativity',
    subtitle: 'Bring your ideas to life with design skills',
  ),
  _SlideData(
    imageUrl:
        'assets/images/image3.jpg',
    title: 'Learn Together',
    subtitle: 'Join thousands of students worldwide',
  ),
  _SlideData(
    imageUrl:
        'assets/images/image4.jpg',
    title: 'Study Anywhere',
    subtitle: 'Flexible learning that fits your schedule',
  ),
];

// ─────────────────────────────────────────────
// Main Onboarding Screen
// ─────────────────────────────────────────────

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  Timer? _autoTimer;

  @override
  void initState() {
    super.initState();
    _startAutoPlay();
  }

  void _startAutoPlay() {
    _autoTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (_pageController.hasClients) {
        final next = (_currentPage + 1) % _slides.length;
        _pageController.animateToPage(
          next,
          duration: const Duration(milliseconds: 700),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _autoTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() => _currentPage = index);
  }

  void _onBrowse() {
    _autoTimer?.cancel();
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => GuestScreen()),
    );
  }

  void _onSignIn() {
    _autoTimer?.cancel();
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),
            _buildSocialBar(),
            const SizedBox(height: 16),
            _buildCarousel(size),
            const SizedBox(height: 22),
            _buildSlideText(),
            const Spacer(),
            _buildDots(),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: _buildButtons(),
            ),
            const SizedBox(height: 14),
            Container(
              width: 100,
              height: 3.5,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.12),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  // ── Social icons row ──────────────────────────────────────
  Widget _buildSocialBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: _socialLinks.map((social) {
        return GestureDetector(
          onTap: () => _launchSocial(social),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: social.bgColor ?? social.color, // Use bgColor or fallback to color
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: (social.bgColor ?? social.color ?? Colors.blue).withOpacity(0.4),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Center(
                child: FaIcon(
                  social.icon,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  // ── Image carousel ────────────────────────────────────────
  Widget _buildCarousel(Size size) {
    return SizedBox(
      height: size.height * 0.42,
      child: PageView.builder(
        controller: _pageController,
        onPageChanged: _onPageChanged,
        itemCount: _slides.length,
        itemBuilder: (_, index) => _CarouselSlide(slide: _slides[index]),
      ),
    );
  }

  // ── Animated title & subtitle ─────────────────────────────
  Widget _buildSlideText() {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.12),
            end: Offset.zero,
          ).animate(animation),
          child: child,
        ),
      ),
      child: Padding(
        key: ValueKey(_currentPage),
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(
          children: [
            Text(
              _slides[_currentPage].title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'Georgia',
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1A1A),
                height: 1.2,
              ),
            ),
            const SizedBox(height: 7),
            Text(
              _slides[_currentPage].subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF777777),
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Dot indicators ────────────────────────────────────────
  Widget _buildDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_slides.length, (i) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: i == _currentPage ? 22 : 7,
          height: 7,
          decoration: BoxDecoration(
            color: i == _currentPage
                ? const Color(0xFF3D1A6E)
                : const Color(0xFFDDDDDD),
            borderRadius:
                BorderRadius.circular(i == _currentPage ? 3.5 : 50),
          ),
        );
      }),
    );
  }

  // ── Buttons ───────────────────────────────────────────────
  Widget _buildButtons() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: _onSignIn,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2D1B4E),
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(13),
              ),
            ),
            child: const Text(
              'Sign In',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          height: 50,
          child: OutlinedButton(
            onPressed: _onBrowse,
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF2D1B4E),
              side: const BorderSide(color: Color(0xFF2D1B4E), width: 1.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(13),
              ),
            ),
            child: const Text(
              'Browse as Guest',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// Carousel slide
// ─────────────────────────────────────────────

class _CarouselSlide extends StatelessWidget {
  final _SlideData slide;
  const _CarouselSlide({required this.slide});

  bool get _isNetwork =>
      slide.imageUrl.startsWith('http://') ||
      slide.imageUrl.startsWith('https://');

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // ✅ Now handles both local & network images
            _isNetwork
                ? Image.network(
                    slide.imageUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (_, child, progress) {
                      if (progress == null) return child;
                      return Container(
                        color: const Color(0xFFF0EBF8),
                        child: const Center(
                          child: CircularProgressIndicator(
                            color: Color(0xFF3D1A6E),
                            strokeWidth: 2,
                          ),
                        ),
                      );
                    },
                    errorBuilder: (_, __, ___) => _errorWidget(),
                  )
                : Image.asset(
                    slide.imageUrl,   // ✅ Image.asset for local files
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _errorWidget(),
                  ),

            // Bottom gradient overlay
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              height: 70,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withOpacity(0.3),
                      Colors.transparent,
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

  Widget _errorWidget() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF3D1A6E), Color(0xFF6A3BA5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Center(
        child: Icon(
          Icons.image_not_supported_outlined,
          color: Colors.white54,
          size: 40,
        ),
      ),
    );
  }
}