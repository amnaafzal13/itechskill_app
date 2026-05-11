
// // import 'package:flutter/material.dart';

// // void main() {
// //   runApp(const ITechSkillApp());
// // }

// // class ITechSkillApp extends StatelessWidget {
// //   const ITechSkillApp({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       title: 'ITechSkill LMS',
// //       debugShowCheckedModeBanner: false,
// //       theme: ThemeData(
// //         useMaterial3: true,
// //         colorScheme: ColorScheme.fromSeed(
// //           seedColor: const Color(0xFF3D1A6E),
// //           brightness: Brightness.light,
// //         ),
// //         fontFamily: 'Georgia',
// //       ),
// //       home: const PricingScreen(),
// //     );
// //   }
// // }

// // // ─── Color Palette ───────────────────────────────────────────────────────────
// // const _purple = Color(0xFF3D1A6E);
// // const _purpleLight = Color(0xFF5C2D91);
// // const _purpleAccent = Color(0xFF7B4BBF);
// // const _bgGrey = Color(0xFFEEF0F8);
// // const _cardWhite = Color(0xFFFFFFFF);
// // const _checkGreen = Color(0xFF2BB673);
// // const _textDark = Color(0xFF1A1A2E);
// // const _textMuted = Color(0xFF6B7280);

// // // ─── Main Screen ─────────────────────────────────────────────────────────────
// // class PricingScreen extends StatefulWidget {
// //   const PricingScreen({super.key});

// //   @override
// //   State<PricingScreen> createState() => _PricingScreenState();
// // }

// // class _PricingScreenState extends State<PricingScreen> {
// //   bool _isLoading = false; // Set to false for demo
// //   String? _error;

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: _bgGrey,
// //       body: CustomScrollView(
// //         slivers: [
// //           // App Bar
// //           SliverAppBar(
// //             expandedHeight: 0,
// //             floating: true,
// //             pinned: true,
// //             backgroundColor: _purple,
// //             elevation: 2,
// //             leading: const BackButton(color: Colors.white),
// //             title: const Text(
// //               'ITechSkill LMS',
// //               style: TextStyle(
// //                 color: Colors.white,
// //                 fontWeight: FontWeight.w700,
// //                 fontSize: 18,
// //               ),
// //             ),
// //           ),

// //           // Content
// //           SliverToBoxAdapter(
// //             child: Column(
// //               children: [
// //                 const _HeroHeader(),
// //                 const SizedBox(height: 8),

// //                 if (_isLoading)
// //                   const Padding(
// //                     padding: EdgeInsets.symmetric(vertical: 80),
// //                     child: CircularProgressIndicator(color: _purple),
// //                   )
// //                 else if (_error != null)
// //                   _buildErrorState()
// //                 else
// //                   Padding(
// //                     padding: const EdgeInsets.symmetric(horizontal: 16),
// //                     child: Column(
// //                       children: [
// //                         // Team Plan (Most Popular)
// //                         _PlanCard(
// //                           badge: 'MOST POPULAR',
// //                           title: 'Team Plan',
// //                           subtitle: '2 to 50 people - For your team',
// //                           subtitleIcon: Icons.group_outlined,
// //                           price: '\$25.00',
// //                           priceSuffix: 'per month each user annually billed.',
// //                           priceNote: 'Billed annually. Cancel anytime.',
// //                           features: const [
// //                             'Access to 13,000+ top courses',
// //                             'Certification prep',
// //                             'Goals-focused recommendations',
// //                             'AI-powered coaching',
// //                             'Analytics and adoption reports',
// //                           ],
// //                           ctaLabel: 'Try it free',
// //                           showBadge: true,
// //                         ),
// //                         const SizedBox(height: 16),

// //                         // Enterprise Plan
// //                         _PlanCard(
// //                           title: 'Enterprise Plan',
// //                           subtitle: 'More than 20 people - For your whole organization',
// //                           subtitleIcon: Icons.groups_outlined,
// //                           price: 'Contact sales for prices.',
// //                           features: const [
// //                             'Access to 30,000+ top courses',
// //                             'Certification prep',
// //                             'Goals-focused recommendations',
// //                             'AI-powered coaching',
// //                             'Advanced analytics and insights',
// //                             'Dedicated customer success team',
// //                             'Customizable content',
// //                             'Add-ons include hands-on technical training',
// //                           ],
// //                           ctaLabel: 'Request a demo',
// //                         ),
// //                         const SizedBox(height: 16),

// //                         // AI Fluency Section
// //                         _AIFluencyCard(),
// //                         const SizedBox(height: 40),
// //                       ],
// //                     ),
// //                   ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildErrorState() {
// //     return Padding(
// //       padding: const EdgeInsets.all(24),
// //       child: Column(
// //         children: [
// //           const Icon(Icons.cloud_off, size: 48, color: _textMuted),
// //           const SizedBox(height: 12),
// //           const Text('Could not load pricing', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
// //           const SizedBox(height: 20),
// //           ElevatedButton(
// //             onPressed: () {},
// //             child: const Text('Retry'),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // ─── Hero Header ─────────────────────────────────────────────────────────────
// // class _HeroHeader extends StatelessWidget {
// //   const _HeroHeader();

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       width: double.infinity,
// //       decoration: const BoxDecoration(
// //         gradient: LinearGradient(
// //           begin: Alignment.topLeft,
// //           end: Alignment.bottomRight,
// //           colors: [_purple, _purpleLight, _purpleAccent],
// //         ),
// //       ),
// //       child: Stack(
// //         children: [
// //           Positioned(top: -40, right: -40, child: _decorativeCircle(140)),
// //           Positioned(bottom: -30, left: -30, child: _decorativeCircle(90)),

// //           Padding(
// //             padding: const EdgeInsets.fromLTRB(24, 40, 24, 40),
// //             child: Column(
// //               children: [
// //                 Container(
// //                   padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
// //                   decoration: BoxDecoration(
// //                     color: Colors.white.withOpacity(0.15),
// //                     borderRadius: BorderRadius.circular(20),
// //                     border: Border.all(color: Colors.white.withOpacity(0.25)),
// //                   ),
// //                   child: const Text(
// //                     'PLANS & PRICING',
// //                     style: TextStyle(
// //                       color: Colors.white,
// //                       fontSize: 11,
// //                       fontWeight: FontWeight.w700,
// //                       letterSpacing: 1.8,
// //                     ),
// //                   ),
// //                 ),
// //                 const SizedBox(height: 16),
// //                 const Text(
// //                   'Grow your team\'s skills\nand your business',
// //                   textAlign: TextAlign.center,
// //                   style: TextStyle(
// //                     color: Colors.white,
// //                     fontSize: 26,
// //                     fontWeight: FontWeight.w800,
// //                     height: 1.25,
// //                   ),
// //                 ),
// //                 const SizedBox(height: 12),
// //                 Text(
// //                   'Reach goals faster with one of our plans or programs.\nTry one free today or contact sales to learn more.',
// //                   textAlign: TextAlign.center,
// //                   style: TextStyle(
// //                     color: Colors.white.withOpacity(0.85),
// //                     fontSize: 13.5,
// //                     height: 1.5,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _decorativeCircle(double size) {
// //     return Container(
// //       width: size,
// //       height: size,
// //       decoration: BoxDecoration(
// //         shape: BoxShape.circle,
// //         color: Colors.white.withOpacity(0.07),
// //       ),
// //     );
// //   }
// // }

// // // ─── Reusable Plan Card ───────────────────────────────────────────────────────
// // class _PlanCard extends StatelessWidget {
// //   final String? badge;
// //   final String title;
// //   final String subtitle;
// //   final IconData subtitleIcon;
// //   final String price;
// //   final String? priceSuffix;
// //   final String? priceNote;
// //   final List<String> features;
// //   final String ctaLabel;
// //   final bool showBadge;

// //   const _PlanCard({
// //     this.badge,
// //     required this.title,
// //     required this.subtitle,
// //     required this.subtitleIcon,
// //     required this.price,
// //     this.priceSuffix,
// //     this.priceNote,
// //     required this.features,
// //     required this.ctaLabel,
// //     this.showBadge = false,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Stack(
// //       clipBehavior: Clip.none,
// //       children: [
// //         Container(
// //           decoration: BoxDecoration(
// //             color: _cardWhite,
// //             borderRadius: BorderRadius.circular(20),
// //             border: showBadge ? Border.all(color: _purple.withOpacity(0.3), width: 2) : null,
// //             boxShadow: [
// //               BoxShadow(
// //                 color: _purple.withOpacity(0.08),
// //                 blurRadius: 20,
// //                 offset: const Offset(0, 6),
// //               ),
// //             ],
// //           ),
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               // Header
// //               Padding(
// //                 padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: _textDark)),
// //                     const SizedBox(height: 8),
// //                     Row(
// //                       children: [
// //                         Icon(subtitleIcon, size: 16, color: _textMuted),
// //                         const SizedBox(width: 6),
// //                         Expanded(
// //                           child: Text(
// //                             subtitle,
// //                             style: const TextStyle(fontSize: 13, color: _textMuted, height: 1.4),
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ],
// //                 ),
// //               ),

// //               // CTA Button
// //               Padding(
// //                 padding: const EdgeInsets.symmetric(horizontal: 20),
// //                 child: _CTAButton(label: ctaLabel),
// //               ),
// //               const SizedBox(height: 20),

// //               const Divider(height: 1, indent: 20, endIndent: 20, color: Color(0xFFEEEEF5)),

// //               // Pricing
// //               Padding(
// //                 padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     if (priceSuffix != null) ...[
// //                       Text(
// //                         price,
// //                         style: TextStyle(
// //                           color: _purple,
// //                           fontSize: 28,
// //                           fontWeight: FontWeight.w900,
// //                           letterSpacing: -0.8,
// //                         ),
// //                       ),
// //                       Text(
// //                         priceSuffix!,
// //                         style: const TextStyle(fontSize: 13.5, color: _textMuted),
// //                       ),
// //                       if (priceNote != null)
// //                         Text(
// //                           priceNote!,
// //                           style: const TextStyle(fontSize: 12, color: _textMuted),
// //                         ),
// //                     ] else
// //                       Text(
// //                         price,
// //                         style: const TextStyle(
// //                           color: _purple,
// //                           fontSize: 17,
// //                           fontWeight: FontWeight.w700,
// //                         ),
// //                       ),
// //                   ],
// //                 ),
// //               ),

// //               // Features
// //               Padding(
// //                 padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
// //                 child: Column(
// //                   children: features.map((feature) => _FeatureRow(text: feature)).toList(),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),

// //         // "Most Popular" Badge
// //         if (showBadge && badge != null)
// //           Positioned(
// //             top: -12,
// //             right: 24,
// //             child: Container(
// //               padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
// //               decoration: BoxDecoration(
// //                 color: _purple,
// //                 borderRadius: BorderRadius.circular(20),
// //                 boxShadow: [
// //                   BoxShadow(color: _purple.withOpacity(0.4), blurRadius: 8, offset: const Offset(0, 3)),
// //                 ],
// //               ),
// //               child: Text(
// //                 badge!,
// //                 style: const TextStyle(
// //                   color: Colors.white,
// //                   fontSize: 10.5,
// //                   fontWeight: FontWeight.w700,
// //                   letterSpacing: 1.1,
// //                 ),
// //               ),
// //             ),
// //           ),
// //       ],
// //     );
// //   }
// // }

// // // ─── Feature Row ─────────────────────────────────────────────────────────────
// // class _FeatureRow extends StatelessWidget {
// //   final String text;
// //   const _FeatureRow({required this.text});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 6),
// //       child: Row(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Container(
// //             margin: const EdgeInsets.only(top: 3),
// //             padding: const EdgeInsets.all(3),
// //             decoration: BoxDecoration(
// //               color: _checkGreen.withOpacity(0.12),
// //               shape: BoxShape.circle,
// //             ),
// //             child: const Icon(Icons.check, color: _checkGreen, size: 12),
// //           ),
// //           const SizedBox(width: 10),
// //           Expanded(
// //             child: Text(
// //               text,
// //               style: const TextStyle(fontSize: 13.5, height: 1.45, color: _textDark),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // ─── AI Fluency Card ─────────────────────────────────────────────────────────
// // class _AIFluencyCard extends StatelessWidget {
// //   const _AIFluencyCard();

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       decoration: BoxDecoration(
// //         color: _cardWhite,
// //         borderRadius: BorderRadius.circular(20),
// //         boxShadow: [
// //           BoxShadow(
// //             color: _purple.withOpacity(0.08),
// //             blurRadius: 20,
// //             offset: const Offset(0, 6),
// //           ),
// //         ],
// //       ),
// //       child: Column(
// //         children: [
// //           // Header
// //           Container(
// //             padding: const EdgeInsets.all(20),
// //             decoration: BoxDecoration(
// //               gradient: LinearGradient(
// //                 colors: [_purple.withOpacity(0.07), _purpleAccent.withOpacity(0.04)],
// //                 begin: Alignment.topLeft,
// //                 end: Alignment.bottomRight,
// //               ),
// //               borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
// //             ),
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Row(
// //                   children: [
// //                     Container(
// //                       padding: const EdgeInsets.all(10),
// //                       decoration: BoxDecoration(
// //                         color: _purple.withOpacity(0.1),
// //                         borderRadius: BorderRadius.circular(12),
// //                       ),
// //                       child: const Icon(Icons.auto_awesome, color: _purple, size: 24),
// //                     ),
// //                     const SizedBox(width: 14),
// //                     const Expanded(
// //                       child: Column(
// //                         crossAxisAlignment: CrossAxisAlignment.start,
// //                         children: [
// //                           Text(
// //                             'AI Fluency',
// //                             style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800, color: _textDark),
// //                           ),
// //                           Text(
// //                             'From AI growth to company-wide transformation',
// //                             style: TextStyle(fontSize: 13, color: _textMuted),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //                 const SizedBox(height: 18),
// //                 _CTAButton(label: 'Contact Us'),
// //               ],
// //             ),
// //           ),

// //           const Divider(height: 1, color: Color(0xFFEEEEF5)),

// //           // AI Readiness & Growth
// //           Padding(
// //             padding: const EdgeInsets.all(20),
// //             child: Column(
// //               children: [
// //                 _AITier(
// //                   icon: Icons.radar_outlined,
// //                   title: 'AI Readiness',
// //                   subtitle: 'More than 100 audiences',
// //                   description: 'Over 50 curated courses + AI Assistant to start, other content imported from external platforms',
// //                 ),
// //                 const SizedBox(height: 24),
// //                 const Divider(),
// //                 const SizedBox(height: 24),
// //                 _AITier(
// //                   icon: Icons.trending_up_rounded,
// //                   title: 'AI Growth',
// //                   subtitle: 'More than 20 people',
// //                   description: 'AI and technical skills with 800+ specialized courses and 30+ job-based learning paths in various languages.',
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class _AITier extends StatelessWidget {
// //   final IconData icon;
// //   final String title;
// //   final String subtitle;
// //   final String description;

// //   const _AITier({
// //     required this.icon,
// //     required this.title,
// //     required this.subtitle,
// //     required this.description,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Row(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         Container(
// //           padding: const EdgeInsets.all(12),
// //           decoration: BoxDecoration(
// //             color: _purple.withOpacity(0.08),
// //             borderRadius: BorderRadius.circular(14),
// //           ),
// //           child: Icon(icon, color: _purple, size: 26),
// //         ),
// //         const SizedBox(width: 16),
// //         Expanded(
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: _textDark)),
// //               const SizedBox(height: 4),
// //               Row(
// //                 children: [
// //                   const Icon(Icons.group_outlined, size: 14, color: _textMuted),
// //                   const SizedBox(width: 4),
// //                   Text(subtitle, style: const TextStyle(fontSize: 12.5, color: _textMuted)),
// //                 ],
// //               ),
// //               const SizedBox(height: 10),
// //               Text(
// //                 description,
// //                 style: const TextStyle(fontSize: 13.2, height: 1.5, color: _textMuted),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }

// // // ─── CTA Button ──────────────────────────────────────────────────────────────
// // class _CTAButton extends StatelessWidget {
// //   final String label;

// //   const _CTAButton({required this.label});

// //   @override
// //   Widget build(BuildContext context) {
// //     return GestureDetector(
// //       onTap: () {},
// //       child: Container(
// //         width: double.infinity,
// //         padding: const EdgeInsets.symmetric(vertical: 15),
// //         decoration: BoxDecoration(
// //           gradient: const LinearGradient(
// //             colors: [_purple, _purpleLight],
// //             begin: Alignment.centerLeft,
// //             end: Alignment.centerRight,
// //           ),
// //           borderRadius: BorderRadius.circular(12),
// //           boxShadow: [
// //             BoxShadow(
// //               color: _purple.withOpacity(0.3),
// //               blurRadius: 12,
// //               offset: const Offset(0, 4),
// //             ),
// //           ],
// //         ),
// //         child: Center(
// //           child: Text(
// //             label,
// //             style: const TextStyle(
// //               color: Colors.white,
// //               fontSize: 15.5,
// //               fontWeight: FontWeight.w700,
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
import 'package:flutter/material.dart';
import 'package:itechskill_app/services/api_service.dart'; // ← adjust path if needed

// ─────────────────────────────────────────────
// Data models
// ─────────────────────────────────────────────

class Program {
  final String id;
  final String title;
  final String category;
  final String? duration;
  final double? price;
  final String? installmentFee;
  final String? discountedFee;

  const Program({
    required this.id,
    required this.title,
    required this.category,
    this.duration,
    this.price,
    this.installmentFee,
    this.discountedFee,
  });

  factory Program.fromJson(Map<String, dynamic> json) {
    return Program(
      id: json['_id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      duration: json['duration']?.toString(),
      price: json['price'] != null ? (json['price'] as num).toDouble() : null,
      installmentFee: json['installmentFee']?.toString(),
      discountedFee: json['discountedFee']?.toString(),
    );
  }
}

class Diploma {
  final String id;
  final String title;
  final String? duration;
  final double? price;

  const Diploma({
    required this.id,
    required this.title,
    this.duration,
    this.price,
  });

  factory Diploma.fromJson(Map<String, dynamic> json) {
    return Diploma(
      id: json['_id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      duration: json['duration']?.toString(),
      price: json['price'] != null ? (json['price'] as num).toDouble() : null,
    );
  }
}

// ─────────────────────────────────────────────
// Main widget
// ─────────────────────────────────────────────

class FeeStructure extends StatefulWidget {
  const FeeStructure({super.key});

  @override
  State<FeeStructure> createState() => _FeeStructureState();
}

class _FeeStructureState extends State<FeeStructure>
    with SingleTickerProviderStateMixin {
  static const Color _primary = Color(0xFF22013A);

  late final TabController _tabController;

  // One horizontal ScrollController per tab
  final List<ScrollController> _scrollControllers = [
    ScrollController(),
    ScrollController(),
    ScrollController(),
  ];

  List<Program> _professional = [];
  List<Program> _short = [];
  List<Diploma> _diplomas = [];

  bool _loading = true;
  String _error = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    for (final c in _scrollControllers) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _loadData() async {
    setState(() {
      _loading = true;
      _error = '';
    });

    try {
      // ── Programs ──────────────────────────────
      final progResponse = await ApiService.getAllPrograms();

      if (progResponse != null) {
        List<dynamic> rawPrograms = [];

        if (progResponse['data'] is List) {
          rawPrograms = progResponse['data'] as List;
        } else if (progResponse['programs'] is List) {
          rawPrograms = progResponse['programs'] as List;
        } else if (progResponse['results'] is List) {
          rawPrograms = progResponse['results'] as List;
        }

        final all = rawPrograms
            .map((e) => Program.fromJson(e as Map<String, dynamic>))
            .toList();

        _professional =
            all.where((p) => p.category == 'professional').toList();
        _short = all.where((p) => p.category == 'short').toList();
      }

      // ── Diplomas ──────────────────────────────
      final dipResponse = await ApiService.getDiplomas();

      if (dipResponse != null) {
        _diplomas = dipResponse
            .map((e) => Diploma.fromJson(e as Map<String, dynamic>))
            .toList();
      }
    } catch (e) {
      _error = 'Failed to load fee structure.';
    }

    setState(() => _loading = false);
  }

  String _formatFee(double? price) {
    if (price == null) return '—';
    if (price == 0) return 'Free';
    return 'PKR ${price.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]},',
    )}';
  }

  void _scrollLeft() {
    final index = _tabController.index;
    final controller = _scrollControllers[index];
    if (controller.hasClients) {
      final target = (controller.offset - 120).clamp(
        controller.position.minScrollExtent,
        controller.position.maxScrollExtent,
      );
      controller.animateTo(
        target,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
      );
    }
  }

  void _scrollRight() {
    final index = _tabController.index;
    final controller = _scrollControllers[index];
    if (controller.hasClients) {
      final target = (controller.offset + 120).clamp(
        controller.position.minScrollExtent,
        controller.position.maxScrollExtent,
      );
      controller.animateTo(
        target,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final tabs = [
      _TabData('Professional Courses', _professional.length),
      _TabData('Short Courses', _short.length),
      _TabData('Diplomas', _diplomas.length),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TabBar(
              controller: _tabController,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              labelColor: _primary,
              unselectedLabelColor: const Color(0xFF888888),
              labelStyle: const TextStyle(
                  fontWeight: FontWeight.w700, fontSize: 13),
              unselectedLabelStyle: const TextStyle(
                  fontWeight: FontWeight.w700, fontSize: 13),
              indicator: const UnderlineTabIndicator(
                borderSide: BorderSide(width: 2, color: _primary),
              ),
              dividerColor: const Color(0xFFDDDDDD),
              tabs: tabs
                  .map((t) => Tab(text: '${t.label} (${t.count})'))
                  .toList(),
            ),

            // ── Scroll arrows row ──────────────────
            if (!_loading && _error.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 10, bottom: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    _ArrowButton(
                      icon: Icons.chevron_left_rounded,
                      onTap: _scrollLeft,
                      primary: _primary,
                    ),
                    const SizedBox(width: 6),
                    _ArrowButton(
                      icon: Icons.chevron_right_rounded,
                      onTap: _scrollRight,
                      primary: _primary,
                    ),
                  ],
                ),
              )
            else
              const SizedBox(height: 20),

            Expanded(
              child: _loading
                  ? const Center(
                      child:
                          CircularProgressIndicator(color: _primary))
                  : _error.isNotEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.error_outline,
                                  color: Colors.red, size: 48),
                              const SizedBox(height: 12),
                              Text(_error,
                                  style: const TextStyle(
                                      color: Colors.red)),
                              const SizedBox(height: 12),
                              ElevatedButton.icon(
                                onPressed: _loadData,
                                icon: const Icon(Icons.refresh,
                                    color: Colors.white),
                                label: const Text('Retry',
                                    style: TextStyle(
                                        color: Colors.white)),
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: _primary),
                              ),
                            ],
                          ),
                        )
                      : TabBarView(
                          controller: _tabController,
                          children: [
                            _ProgramTable(
                              rows: _professional,
                              scrollController: _scrollControllers[0],
                            ),
                            _ProgramTable(
                              rows: _short,
                              scrollController: _scrollControllers[1],
                            ),
                            _DiplomaTable(
                              rows: _diplomas,
                              formatFee: _formatFee,
                              scrollController: _scrollControllers[2],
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

// ─────────────────────────────────────────────
// Arrow button widget
// ─────────────────────────────────────────────

class _ArrowButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color primary;

  const _ArrowButton({
    required this.icon,
    required this.onTap,
    required this.primary,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFDDDDDD)),
          borderRadius: BorderRadius.circular(6),
          color: Colors.white,
        ),
        child: Icon(icon, size: 20, color: primary),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Program table  (professional / short)
// ─────────────────────────────────────────────

class _ProgramTable extends StatelessWidget {
  final List<Program> rows;
  final ScrollController scrollController;

  const _ProgramTable({
    required this.rows,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    if (rows.isEmpty) {
      return const Center(
        child: Text('No records found.',
            style: TextStyle(color: Color(0xFF888888))),
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        controller: scrollController,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Table(
            border: TableBorder.all(
                color: const Color(0xFFE0E0E0), width: 1),
            columnWidths: const {
              0: FixedColumnWidth(46),
              1: FixedColumnWidth(200),
              2: FixedColumnWidth(110),
              3: FixedColumnWidth(150),
              4: FixedColumnWidth(150),
            },
            children: [
              TableRow(
                decoration:
                    const BoxDecoration(color: Color(0xFFF5F5F5)),
                children: [
                  '#',
                  'Program Name',
                  'Duration',
                  'Installment Fee',
                  'Discounted Fee'
                ].map((h) => _HeaderCell(h)).toList(),
              ),
              ...List.generate(rows.length, (i) {
                final item = rows[i];
                final bg = i.isEven
                    ? Colors.white
                    : const Color(0xFFFAFAFA);
                return TableRow(
                  decoration: BoxDecoration(color: bg),
                  children: [
                    _Cell('${i + 1}',
                        align: TextAlign.center,
                        color: const Color(0xFF999999)),
                    _Cell(item.title, align: TextAlign.left),
                    _Cell(item.duration ?? '—',
                        align: TextAlign.center),
                    _Cell(item.installmentFee ?? '—',
                        align: TextAlign.center, bold: true),
                    _Cell(item.discountedFee ?? '—',
                        align: TextAlign.center,
                        bold: true,
                        color: const Color(0xFF22013A)),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Diploma table
// ─────────────────────────────────────────────

class _DiplomaTable extends StatelessWidget {
  final List<Diploma> rows;
  final String Function(double?) formatFee;
  final ScrollController scrollController;

  const _DiplomaTable({
    required this.rows,
    required this.formatFee,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    if (rows.isEmpty) {
      return const Center(
        child: Text('No records found.',
            style: TextStyle(color: Color(0xFF888888))),
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        controller: scrollController,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Table(
            border: TableBorder.all(
                color: const Color(0xFFE0E0E0), width: 1),
            columnWidths: const {
              0: FixedColumnWidth(46),
              1: FixedColumnWidth(250),
              2: FixedColumnWidth(110),
              3: FixedColumnWidth(140),
            },
            children: [
              TableRow(
                decoration:
                    const BoxDecoration(color: Color(0xFFF5F5F5)),
                children: ['#', 'Program Name', 'Duration', 'Fee']
                    .map((h) => _HeaderCell(h))
                    .toList(),
              ),
              ...List.generate(rows.length, (i) {
                final item = rows[i];
                final bg = i.isEven
                    ? Colors.white
                    : const Color(0xFFFAFAFA);
                return TableRow(
                  decoration: BoxDecoration(color: bg),
                  children: [
                    _Cell('${i + 1}',
                        align: TextAlign.center,
                        color: const Color(0xFF999999)),
                    _Cell(item.title, align: TextAlign.left),
                    _Cell(item.duration ?? '—',
                        align: TextAlign.center),
                    _Cell(formatFee(item.price),
                        align: TextAlign.center, bold: true),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Shared table cells
// ─────────────────────────────────────────────

class _HeaderCell extends StatelessWidget {
  final String text;
  const _HeaderCell(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      child: Text(
        text.toUpperCase(),
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 11,
          color: Color(0xFF333333),
          letterSpacing: 0.6,
        ),
      ),
    );
  }
}

class _Cell extends StatelessWidget {
  final String text;
  final TextAlign align;
  final bool bold;
  final Color color;

  const _Cell(
    this.text, {
    this.align = TextAlign.center,
    this.bold = false,
    this.color = const Color(0xFF222222),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      child: Text(
        text,
        textAlign: align,
        style: TextStyle(
          fontSize: 13,
          fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
          color: color,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Helper
// ─────────────────────────────────────────────

class _TabData {
  final String label;
  final int count;
  const _TabData(this.label, this.count);
}