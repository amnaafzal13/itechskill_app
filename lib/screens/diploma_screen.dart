


// // lib/screens/diplomas_screen.dart
// // ✅ Exact match to DiplomasScreen.jsx + DiplomasScreen.css
// // ✅ Hero with gradient + chip + stats row
// // ✅ Cards with gradient top, abbr, category badge, tags, footer
// // ✅ API fetch with fallback data
// // ✅ Loading / Error / Empty states
// // ✅ View Program → detail screen
// // ✅ Uses ApiService.get() — same pattern as courses_screen.dart

// import 'package:flutter/material.dart';
// import 'package:itechskill_app/services/api_service.dart';

// // ─── MODEL ────────────────────────────────────────────────────────────────────

// class _Diploma {
//   final String id;
//   final String title;
//   final String shortTitle;
//   final String category;
//   final String description;
//   final String duration;
//   final String level;
//   final double price;
//   final List<String> learningOutcomes;

//   const _Diploma({
//     required this.id,
//     required this.title,
//     required this.shortTitle,
//     required this.category,
//     required this.description,
//     required this.duration,
//     required this.level,
//     required this.price,
//     required this.learningOutcomes,
//   });

//   bool get isFree => price == 0;

//   static String _stripHtml(String s) => s
//       .replaceAll(RegExp(r'<[^>]*>'), '')
//       .replaceAll('&nbsp;', ' ')
//       .replaceAll('&amp;', '&')
//       .trim();

//   factory _Diploma.fromJson(Map<String, dynamic> j) {
//     final outcomes = <String>[];
//     if (j['learningOutcomes'] is List) {
//       for (final o in j['learningOutcomes'] as List) {
//         outcomes.add(o.toString());
//       }
//     }
//     return _Diploma(
//       id:               (j['_id'] ?? j['id'] ?? '').toString(),
//       title:            (j['title'] ?? '').toString(),
//       shortTitle:       (j['shortTitle'] ?? j['category'] ?? 'Diploma').toString(),
//       category:         (j['category'] ?? '').toString(),
//       description:      _stripHtml((j['description'] ?? '').toString()),
//       duration:         (j['duration'] ?? '12 Months').toString(),
//       level:            (j['level'] ?? 'All Levels').toString(),
//       price:            double.tryParse(j['price']?.toString() ?? '0') ?? 0,
//       learningOutcomes: outcomes,
//     );
//   }
// }

// // ─── FALLBACK DATA ────────────────────────────────────────────────────────────

// const List<_Diploma> _fallback = [
//   _Diploma(
//     id: '1',
//     title: 'Software Project Management',
//     shortTitle: 'SPM',
//     category: 'Management',
//     description: 'Master software project management methodologies including Agile, Scrum, and PMP. Learn to lead teams, manage budgets, and deliver projects on time with industry-standard tools.',
//     duration: '12 Months',
//     level: 'All Levels',
//     price: 0,
//     learningOutcomes: ['Agile & Scrum', 'Risk Management', 'Team Leadership'],
//   ),
//   _Diploma(
//     id: '2',
//     title: 'Artificial Intelligence & Data Science',
//     shortTitle: 'AI/DS',
//     category: 'Technology',
//     description: 'A comprehensive 1-year program covering AI, Machine Learning, Deep Learning, Data Science. Build production-ready AI systems from scratch with real-world projects.',
//     duration: '12 Months',
//     level: 'All Levels',
//     price: 160,
//     learningOutcomes: ['Machine Learning', 'Deep Learning', 'Data Pipelines'],
//   ),
//   _Diploma(
//     id: '3',
//     title: 'Full Stack Web Development',
//     shortTitle: 'FSWD',
//     category: 'Development',
//     description: 'Complete web development from HTML to deployment. Master React, Node.js, MongoDB, and cloud hosting. Build and launch real-world web applications.',
//     duration: '12 Months',
//     level: 'Beginner to Advanced',
//     price: 160,
//     learningOutcomes: ['React & Node.js', 'MongoDB', 'Cloud Deployment'],
//   ),
// ];

// // ─── DIPLOMAS FETCH HELPER ────────────────────────────────────────────────────

// /// Calls GET /api/diplomas using ApiService — same pattern as courses_screen.dart
// /// ⚠️ Change 'diplomas' below if your backend endpoint name is different.
// Future<List<_Diploma>> _fetchDiplomas() async {
//   final dynamic raw = await ApiService.get('diplomas');

//   List<dynamic> list = [];
//   if (raw is List) {
//     list = raw;
//   } else if (raw is Map) {
//     list = (raw['diplomas'] ?? raw['data'] ?? raw['results'] ?? []) as List;
//   }

//   final List<_Diploma> diplomas = [];
//   for (final item in list) {
//     if (item is! Map<String, dynamic>) continue;
//     if (item['isActive'] == false) continue;
//     diplomas.add(_Diploma.fromJson(item));
//   }

//   return diplomas;
// }

// // ═══════════════════════════════════════════════════════════════════════════════
// // ─── MAIN SCREEN ──────────────────────────────────────────────────────────────
// // ═══════════════════════════════════════════════════════════════════════════════

// class DiplomasScreen extends StatefulWidget {
//   const DiplomasScreen({super.key});

//   @override
//   State<DiplomasScreen> createState() => _DiplomasScreenState();
// }

// class _DiplomasScreenState extends State<DiplomasScreen> {
//   List<_Diploma> _diplomas = [];
//   bool _loading = true;
//   String? _error;

//   @override
//   void initState() {
//     super.initState();
//     _fetch();
//   }

//   Future<void> _fetch() async {
//     setState(() { _loading = true; _error = null; });
//     try {
//       final data = await _fetchDiplomas();
//       if (data.isNotEmpty) {
//         setState(() { _diplomas = data; _loading = false; });
//         return;
//       }
//       // Backend returned empty → use fallback
//       setState(() { _diplomas = _fallback; _loading = false; });
//     } catch (e) {
//       // Network/parse error → use fallback
//       setState(() { _diplomas = _fallback; _loading = false; });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F4F0),
//       body: RefreshIndicator(
//         color: const Color(0xFF22013A),
//         onRefresh: _fetch,
//         child: CustomScrollView(
//           slivers: [

//             // ── Hero ──────────────────────────────────────────────────────
//             SliverToBoxAdapter(child: _Hero(count: _diplomas.length)),

//             // ── Section header ────────────────────────────────────────────
//             SliverToBoxAdapter(
//               child: Padding(
//                 padding: const EdgeInsets.fromLTRB(20, 32, 20, 20),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     RichText(
//                       text: const TextSpan(
//                         style: TextStyle(
//                           fontSize: 22,
//                           fontWeight: FontWeight.w700,
//                           color: Color(0xFF0F0524),
//                           letterSpacing: -0.3,
//                         ),
//                         children: [
//                           TextSpan(text: 'All '),
//                           TextSpan(
//                             text: 'Diploma ',
//                             style: TextStyle(
//                               fontStyle: FontStyle.italic,
//                               color: Color(0xFF22013A),
//                             ),
//                           ),
//                           TextSpan(text: 'Programs'),
//                         ],
//                       ),
//                     ),
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
//                       decoration: BoxDecoration(
//                         color: const Color(0xFF22013A).withOpacity(0.07),
//                         borderRadius: BorderRadius.circular(50),
//                         border: Border.all(color: const Color(0xFF22013A).withOpacity(0.15)),
//                       ),
//                       child: Text(
//                         _loading ? '...' : '${_diplomas.length} Available',
//                         style: const TextStyle(
//                           fontSize: 12,
//                           fontWeight: FontWeight.w700,
//                           color: Color(0xFF22013A),
//                           letterSpacing: 0.5,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             // ── Loading ───────────────────────────────────────────────────
//             if (_loading)
//               const SliverToBoxAdapter(
//                 child: SizedBox(
//                   height: 300,
//                   child: Center(
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         CircularProgressIndicator(
//                           color: Color(0xFF6B3FA0),
//                           strokeWidth: 3,
//                         ),
//                         SizedBox(height: 14),
//                         Text('Loading programs',
//                             style: TextStyle(
//                               color: Color(0xFF9B8DB0),
//                               fontSize: 14,
//                               letterSpacing: 0.5,
//                             )),
//                       ],
//                     ),
//                   ),
//                 ),
//               )

//             // ── Error ─────────────────────────────────────────────────────
//             else if (_error != null)
//               SliverToBoxAdapter(
//                 child: Center(
//                   child: Container(
//                     margin: const EdgeInsets.all(24),
//                     padding: const EdgeInsets.all(24),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFFFF0F0),
//                       border: Border.all(color: const Color(0xFFFECACA)),
//                       borderRadius: BorderRadius.circular(14),
//                     ),
//                     child: Text(
//                       _error!,
//                       textAlign: TextAlign.center,
//                       style: const TextStyle(color: Color(0xFFDC2626), fontSize: 14),
//                     ),
//                   ),
//                 ),
//               )

//             // ── Empty ─────────────────────────────────────────────────────
//             else if (_diplomas.isEmpty)
//               const SliverToBoxAdapter(
//                 child: SizedBox(
//                   height: 300,
//                   child: Center(
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Text('📚', style: TextStyle(fontSize: 56)),
//                         SizedBox(height: 16),
//                         Text('No Programs Yet',
//                             style: TextStyle(
//                               fontSize: 20,
//                               fontWeight: FontWeight.w700,
//                               color: Color(0xFF4A3060),
//                             )),
//                         SizedBox(height: 6),
//                         Text('New diplomas are being added soon!',
//                             style: TextStyle(color: Color(0xFF9B8DB0), fontSize: 14)),
//                       ],
//                     ),
//                   ),
//                 ),
//               )

//             // ── Cards ─────────────────────────────────────────────────────
//             else
//               SliverPadding(
//                 padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
//                 sliver: SliverList(
//                   delegate: SliverChildBuilderDelegate(
//                     (context, i) => _DiplomaCard(
//                       diploma: _diplomas[i],
//                       index: i,
//                       onTap: () => Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => _DiplomaDetailScreen(diploma: _diplomas[i]),
//                         ),
//                       ),
//                     ),
//                     childCount: _diplomas.length,
//                   ),
//                 ),
//               ),

//             const SliverToBoxAdapter(child: SizedBox(height: 20)),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─── HERO ─────────────────────────────────────────────────────────────────────

// class _Hero extends StatelessWidget {
//   final int count;
//   const _Hero({required this.count});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
// colors: [Color(0xFF4A0870), Color(0xFF6B1FA0), Color(0xFF8E5203)],
//           stops: [0.0, 0.5, 1.0],
//         ),
//       ),
//       child: SafeArea(
//         bottom: false,
//         child: Padding(
//           padding: const EdgeInsets.fromLTRB(24, 16, 24, 40),
//           child: Column(
//             children: [
//               Row(
//                 children: [
//                   Builder(builder: (ctx) {
//                     return GestureDetector(
//                       onTap: () => Navigator.pop(ctx),
//                       child: Container(
//                         padding: const EdgeInsets.all(8),
//                         decoration: BoxDecoration(
//                           color: Colors.white.withOpacity(0.1),
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
//                       ),
//                     );
//                   }),
//                 ],
//               ),
//               const SizedBox(height: 20),
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(50),
//                   border: Border.all(color: Colors.white.withOpacity(0.18)),
//                 ),
//                 child: const Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Text('🎓', style: TextStyle(fontSize: 12)),
//                     SizedBox(width: 6),
//                     Text(
//                       'PROFESSIONAL PROGRAMS',
//                       style: TextStyle(
//                         fontSize: 11,
//                         fontWeight: FontWeight.w700,
//                         color: Color(0xFFFCD34D),
//                         letterSpacing: 2,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 16),
//               const Text(
//                 'Diploma Programs',
//                 style: TextStyle(
//                   fontSize: 30,
//                   fontWeight: FontWeight.w800,
//                   color: Colors.white,
//                   height: 1.1,
//                   letterSpacing: -0.5,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               const SizedBox(height: 4),
//               const Text(
//                 'Built for Your Career',
//                 style: TextStyle(
//                   fontSize: 22,
//                   fontWeight: FontWeight.w700,
//                   fontStyle: FontStyle.italic,
//                   color: Color(0xFFFCD34D),
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               const SizedBox(height: 12),
//               const Text(
//                 'Industry-aligned, expert-led diplomas designed to give you\nreal skills, real confidence, and a real career edge.',
//                 style: TextStyle(
//                   fontSize: 13,
//                   color: Colors.white,
//                   height: 1.7,
//                   fontWeight: FontWeight.w300,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               const SizedBox(height: 24),
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.07),
//                   borderRadius: BorderRadius.circular(14),
//                   border: Border.all(color: Colors.white.withOpacity(0.12)),
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     _stat(count > 0 ? '$count' : '—', 'PROGRAMS'),
//                     _vDivider(),
//                     _stat('1 Yr', 'DURATION'),
//                     _vDivider(),
//                     _stat('AI', 'CURRICULUM'),
//                     _vDivider(),
//                     _stat('100%', 'JOB FOCUSED'),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _stat(String value, String label) {
//     return Column(
//       children: [
//         Text(value,
//             style: const TextStyle(
//               fontSize: 20, fontWeight: FontWeight.w700,
//               color: Color(0xFFFCD34D), height: 1,
//             )),
//         const SizedBox(height: 4),
//         Text(label,
//             style: const TextStyle(
//               fontSize: 8, fontWeight: FontWeight.w600,
//               color: Colors.white, letterSpacing: 1,
//             )),
//       ],
//     );
//   }

//   Widget _vDivider() => Container(
//         width: 1, height: 36,
//         color: Colors.white.withOpacity(0.12),
//       );
// }

// // ─── DIPLOMA CARD ─────────────────────────────────────────────────────────────

// class _DiplomaCard extends StatefulWidget {
//   final _Diploma diploma;
//   final int index;
//   final VoidCallback onTap;

//   const _DiplomaCard({
//     required this.diploma,
//     required this.index,
//     required this.onTap,
//   });

//   @override
//   State<_DiplomaCard> createState() => _DiplomaCardState();
// }

// class _DiplomaCardState extends State<_DiplomaCard> {
//   bool _hovered = false;

//   @override
//   Widget build(BuildContext context) {
//     final d = widget.diploma;

//     return MouseRegion(
//       onEnter: (_) => setState(() => _hovered = true),
//       onExit:  (_) => setState(() => _hovered = false),
//       child: GestureDetector(
//         onTap: widget.onTap,
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 280),
//           margin: const EdgeInsets.only(bottom: 12),
//           transform: Matrix4.identity()
//             ..translate(0.0, _hovered ? -5.0 : 0.0),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(12),
//             border: Border.all(
//               color: _hovered
//                   ? const Color(0xFF22013A).withOpacity(0.25)
//                   : const Color(0xFFECE9F1),
//               width: 1,
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: _hovered
//                     ? const Color(0xFF22013A).withOpacity(0.13)
//                     : Colors.black.withOpacity(0.05),
//                 blurRadius: _hovered ? 48 : 12,
//                 offset: const Offset(0, 4),
//               ),
//             ],
//           ),
//           clipBehavior: Clip.antiAlias,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               _CardBanner(diploma: d),
//               Padding(
//                 padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(d.title,
//                         style: const TextStyle(
//                           fontSize: 13, fontWeight: FontWeight.w700,
//                           color: Color(0xFF0F0524), height: 1.3,
//                         )),
//                     const SizedBox(height: 3),
//                     Text(d.description,
//                         style: const TextStyle(
//                           fontSize: 11, color: Color(0xFF6B7280),
//                           height: 1.4, fontWeight: FontWeight.w400,
//                         ),
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis),
//                     if (d.learningOutcomes.isNotEmpty) ...[
//                       const SizedBox(height: 6),
//                       Wrap(
//                         spacing: 4, runSpacing: 4,
//                         children: d.learningOutcomes
//                             .take(2)
//                             .map((o) => _Tag(
//                                   label: o.length > 14
//                                       ? '${o.substring(0, 14)}…'
//                                       : o,
//                                 ))
//                             .toList(),
//                       ),
//                     ],
//                   ],
//                 ),
//               ),
//               _CardFooter(diploma: d, onTap: widget.onTap),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ─── CARD BANNER ─────────────────────────────────────────────────────────────

// class _CardBanner extends StatelessWidget {
//   final _Diploma diploma;
//   const _CardBanner({required this.diploma});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 64,
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [Color(0xFF22013A), Color(0xFF8E5203), Color(0xFFF9F493)],
//           stops: [0.2, 0.5, 1.0],
//         ),
//       ),
//       child: Stack(
//         children: [
//           Positioned.fill(
//             child: Container(
//               decoration: BoxDecoration(
//                 gradient: RadialGradient(
//                   center: const Alignment(0.7, -0.6),
//                   radius: 0.9,
//                   colors: [
//                     const Color(0xFFFCD34D).withOpacity(0.15),
//                     Colors.transparent,
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           Positioned(
//             top: 10, right: 14,
//             child: Row(
//               children: [
//                 _dot(const Color(0xFFFCD34D).withOpacity(0.5)),
//                 const SizedBox(width: 5),
//                 _dot(Colors.white.withOpacity(0.2)),
//                 const SizedBox(width: 5),
//                 _dot(Colors.white.withOpacity(0.2)),
//               ],
//             ),
//           ),
//           if (diploma.category.isNotEmpty)
//             Positioned(
//               top: 12, left: 16,
//               child: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFFFCD34D).withOpacity(0.15),
//                   borderRadius: BorderRadius.circular(50),
//                   border: Border.all(color: const Color(0xFFFCD34D).withOpacity(0.3)),
//                 ),
//                 child: Text(
//                   diploma.category.toUpperCase(),
//                   style: const TextStyle(
//                     fontSize: 8, fontWeight: FontWeight.w700,
//                     color: Color(0xFFFCD34D), letterSpacing: 1.5,
//                   ),
//                 ),
//               ),
//             ),
//           Positioned(
//             bottom: 12, left: 18,
//             child: Text(
//               diploma.shortTitle.isNotEmpty
//                   ? diploma.shortTitle
//                   : diploma.title.split(' ').first,
//               style: const TextStyle(
//                 fontSize: 20, fontWeight: FontWeight.w700,
//                 color: Colors.white, letterSpacing: 0.5,
//                 shadows: [Shadow(color: Colors.black38, blurRadius: 8)],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _dot(Color color) => Container(
//         width: 7, height: 7,
//         decoration: BoxDecoration(shape: BoxShape.circle, color: color),
//       );
// }

// // ─── CARD FOOTER ──────────────────────────────────────────────────────────────

// class _CardFooter extends StatelessWidget {
//   final _Diploma diploma;
//   final VoidCallback onTap;
//   const _CardFooter({required this.diploma, required this.onTap});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(top: 6),
//       padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
//       decoration: const BoxDecoration(
//         border: Border(top: BorderSide(color: Color(0xFFF3F4F6), width: 1)),
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     const Icon(Icons.access_time, size: 10, color: Color(0xFF6B7280)),
//                     const SizedBox(width: 3),
//                     Flexible(
//                       child: Text(diploma.duration,
//                           style: const TextStyle(fontSize: 10, color: Color(0xFF6B7280)),
//                           overflow: TextOverflow.ellipsis),
//                     ),
//                     const SizedBox(width: 5),
//                     const Icon(Icons.show_chart, size: 10, color: Color(0xFF6B7280)),
//                     const SizedBox(width: 3),
//                     Flexible(
//                       child: Text(diploma.level,
//                           style: const TextStyle(fontSize: 10, color: Color(0xFF6B7280)),
//                           overflow: TextOverflow.ellipsis),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 3),
//                 Text(
//                   diploma.isFree
//                       ? 'Free Enrollment'
//                       : '\$${diploma.price.toStringAsFixed(0)}',
//                   style: TextStyle(
//                     fontSize: 11, fontWeight: FontWeight.w700,
//                     color: diploma.isFree
//                         ? const Color(0xFF16A34A)
//                         : const Color(0xFF22013A),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(width: 8),
//           GestureDetector(
//             onTap: onTap,
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
//               decoration: BoxDecoration(
//                 gradient: const LinearGradient(
//                   colors: [Color(0xFF22013A), Color(0xFF8E5203)],
//                 ),
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: const Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Text('View Program',
//                       style: TextStyle(
//                           fontSize: 10, fontWeight: FontWeight.w700,
//                           color: Colors.white)),
//                   SizedBox(width: 4),
//                   Icon(Icons.arrow_forward, size: 10, color: Colors.white),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─── TAG CHIP ─────────────────────────────────────────────────────────────────

// class _Tag extends StatelessWidget {
//   final String label;
//   const _Tag({required this.label});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
//       decoration: BoxDecoration(
//         color: const Color(0xFF22013A).withOpacity(0.06),
//         borderRadius: BorderRadius.circular(6),
//         border: Border.all(color: const Color(0xFF22013A).withOpacity(0.12)),
//       ),
//       child: Text(label,
//           style: const TextStyle(
//             fontSize: 11, fontWeight: FontWeight.w500,
//             color: Color(0xFF22013A),
//           )),
//     );
//   }
// }

// // ─── DETAIL SCREEN ────────────────────────────────────────────────────────────

// class _DiplomaDetailScreen extends StatelessWidget {
//   final _Diploma diploma;
//   const _DiplomaDetailScreen({required this.diploma});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F4F0),
//       body: CustomScrollView(
//         slivers: [
//           SliverAppBar(
//             expandedHeight: 220,
//             pinned: true,
//             backgroundColor: const Color(0xFF22013A),
//             foregroundColor: Colors.white,
//             flexibleSpace: FlexibleSpaceBar(
//               title: Text(
//                 diploma.shortTitle.isNotEmpty ? diploma.shortTitle : diploma.title,
//                 style: const TextStyle(
//                   color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16,
//                 ),
//               ),
//               background: Stack(
//                 fit: StackFit.expand,
//                 children: [
//                   Container(
//                     decoration: const BoxDecoration(
//                       gradient: LinearGradient(
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                         colors: [Color(0xFF22013A), Color(0xFF8E5203), Color(0xFFF9F493)],
//                         stops: [0.2, 0.5, 1.0],
//                       ),
//                     ),
//                   ),
//                   Center(
//                     child: Text(
//                       diploma.shortTitle.isNotEmpty
//                           ? diploma.shortTitle
//                           : diploma.title.split(' ').first,
//                       style: TextStyle(
//                         fontSize: 72, fontWeight: FontWeight.w900,
//                         color: Colors.white.withOpacity(0.12), letterSpacing: -2,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           SliverToBoxAdapter(
//             child: Padding(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(diploma.title,
//                       style: const TextStyle(
//                         fontSize: 22, fontWeight: FontWeight.w800,
//                         color: Color(0xFF0F0524), height: 1.3,
//                       )),
//                   const SizedBox(height: 6),
//                   if (diploma.category.isNotEmpty) ...[
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//                       decoration: BoxDecoration(
//                         color: const Color(0xFF22013A).withOpacity(0.07),
//                         borderRadius: BorderRadius.circular(6),
//                         border: Border.all(color: const Color(0xFF22013A).withOpacity(0.15)),
//                       ),
//                       child: Text(
//                         diploma.category.toUpperCase(),
//                         style: const TextStyle(
//                           fontSize: 10, fontWeight: FontWeight.w700,
//                           color: Color(0xFF22013A), letterSpacing: 1,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 14),
//                   ],
//                   Wrap(
//                     spacing: 10, runSpacing: 10,
//                     children: [
//                       _statChip(Icons.access_time, diploma.duration),
//                       _statChip(Icons.show_chart, diploma.level),
//                       if (diploma.isFree)
//                         _statChip(Icons.money_off, 'Free Enrollment',
//                             color: const Color(0xFF16A34A))
//                       else
//                         _statChip(Icons.attach_money,
//                             '\$${diploma.price.toStringAsFixed(0)}'),
//                     ],
//                   ),
//                   const SizedBox(height: 20),
//                   const Text('About this Program',
//                       style: TextStyle(
//                         fontSize: 16, fontWeight: FontWeight.w700,
//                         color: Color(0xFF0F0524),
//                       )),
//                   const SizedBox(height: 8),
//                   Text(diploma.description,
//                       style: const TextStyle(
//                         fontSize: 14, color: Color(0xFF6B7280), height: 1.7,
//                       )),
//                   if (diploma.learningOutcomes.isNotEmpty) ...[
//                     const SizedBox(height: 20),
//                     const Text("What You'll Learn",
//                         style: TextStyle(
//                           fontSize: 16, fontWeight: FontWeight.w700,
//                           color: Color(0xFF0F0524),
//                         )),
//                     const SizedBox(height: 12),
//                     ...diploma.learningOutcomes.map((o) => Padding(
//                           padding: const EdgeInsets.only(bottom: 8),
//                           child: Row(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Container(
//                                 width: 20, height: 20,
//                                 margin: const EdgeInsets.only(top: 2),
//                                 decoration: const BoxDecoration(
//                                   gradient: LinearGradient(
//                                     colors: [Color(0xFF22013A), Color(0xFF8E5203)],
//                                   ),
//                                   shape: BoxShape.circle,
//                                 ),
//                                 child: const Center(
//                                   child: Text('✓',
//                                       style: TextStyle(
//                                         fontSize: 10, color: Color(0xFFFCD34D),
//                                         fontWeight: FontWeight.w900,
//                                       )),
//                                 ),
//                               ),
//                               const SizedBox(width: 10),
//                               Expanded(
//                                 child: Text(o,
//                                     style: const TextStyle(
//                                       fontSize: 14, color: Color(0xFF374151), height: 1.5,
//                                     )),
//                               ),
//                             ],
//                           ),
//                         )),
//                   ],
//                   const SizedBox(height: 28),
//                   SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton(
//                       onPressed: () => _showApply(context),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.transparent,
//                         shadowColor: Colors.transparent,
//                         padding: EdgeInsets.zero,
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12)),
//                       ),
//                       child: Ink(
//                         decoration: BoxDecoration(
//                           gradient: const LinearGradient(
//                             colors: [Color(0xFF22013A), Color(0xFF8E5203)],
//                           ),
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: Container(
//                           padding: const EdgeInsets.symmetric(vertical: 16),
//                           alignment: Alignment.center,
//                           child: const Text('Apply for this Program',
//                               style: TextStyle(
//                                 fontSize: 16, fontWeight: FontWeight.w700,
//                                 color: Colors.white,
//                               )),
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 40),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _statChip(IconData icon, String label,
//       {Color color = const Color(0xFF374151)}) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: const Color(0xFFE2E8F0)),
//         boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, size: 13, color: color),
//           const SizedBox(width: 5),
//           Text(label,
//               style: TextStyle(
//                   fontSize: 12, fontWeight: FontWeight.w600, color: color)),
//         ],
//       ),
//     );
//   }

//   void _showApply(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (_) => _ApplySheet(diploma: diploma),
//     );
//   }
// }

// // ─── APPLY SHEET ──────────────────────────────────────────────────────────────

// class _ApplySheet extends StatefulWidget {
//   final _Diploma diploma;
//   const _ApplySheet({required this.diploma});

//   @override
//   State<_ApplySheet> createState() => _ApplySheetState();
// }

// class _ApplySheetState extends State<_ApplySheet> {
//   final _name  = TextEditingController();
//   final _email = TextEditingController();
//   final _phone = TextEditingController();
//   bool _loading = false;

//   @override
//   void dispose() {
//     _name.dispose(); _email.dispose(); _phone.dispose();
//     super.dispose();
//   }

//   Future<void> _submit() async {
//     if (_name.text.isEmpty || _email.text.isEmpty || _phone.text.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
//         content: Text('Please fill in all fields'),
//         backgroundColor: Colors.red,
//         behavior: SnackBarBehavior.floating,
//       ));
//       return;
//     }
//     setState(() => _loading = true);
//     await Future.delayed(const Duration(seconds: 2));
//     if (!mounted) return;
//     setState(() => _loading = false);
//     Navigator.pop(context);
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//       content: Text('✅ Applied for "${widget.diploma.title}"!'),
//       backgroundColor: const Color(0xFF16A34A),
//       behavior: SnackBarBehavior.floating,
//     ));
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
//       child: Container(
//         decoration: const BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//         ),
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Center(
//               child: Container(
//                 width: 40, height: 4,
//                 decoration: BoxDecoration(
//                     color: Colors.grey.shade300,
//                     borderRadius: BorderRadius.circular(2)),
//               ),
//             ),
//             const SizedBox(height: 16),
//             Text('Apply for ${widget.diploma.title}',
//                 style: const TextStyle(
//                     fontSize: 17, fontWeight: FontWeight.w800,
//                     color: Color(0xFF22013A))),
//             const SizedBox(height: 4),
//             Text('${widget.diploma.duration}  •  ${widget.diploma.level}',
//                 style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280))),
//             const SizedBox(height: 20),
//             _field(_name,  'Full Name',     Icons.person_outline),
//             const SizedBox(height: 12),
//             _field(_email, 'Email Address', Icons.email_outlined,
//                 type: TextInputType.emailAddress),
//             const SizedBox(height: 12),
//             _field(_phone, 'Phone Number',  Icons.phone_outlined,
//                 type: TextInputType.phone),
//             const SizedBox(height: 20),
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: _loading ? null : _submit,
//                 style: ElevatedButton.styleFrom(
//                   // backgroundColor: const Color(0xFF22013A),
//                   // foregroundColor: Colors.white,
//                   padding: const EdgeInsets.symmetric(vertical: 14),
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10)),
//                   elevation: 0,
//                 ),
//                 child: _loading
//                     ? const SizedBox(
//                         width: 20, height: 20,
//                         child: CircularProgressIndicator(
//                             color: Colors.white, strokeWidth: 2))
//                     : const Text('Submit Application',
//                         style: TextStyle(
//                             fontWeight: FontWeight.w700, fontSize: 15)),
//               ),
//             ),
//             const SizedBox(height: 8),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _field(TextEditingController ctrl, String hint, IconData icon,
//       {TextInputType type = TextInputType.text}) {
//     return TextField(
//       controller: ctrl,
//       keyboardType: type,
//       decoration: InputDecoration(
//         hintText: hint,
//         hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
//         prefixIcon: Icon(icon, color: Colors.grey.shade400, size: 20),
//         filled: true,
//         fillColor: Colors.grey.shade50,
//         border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide: BorderSide(color: Colors.grey.shade200)),
//         enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide: BorderSide(color: Colors.grey.shade200)),
//         focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide: const BorderSide(color: Color(0xFF22013A), width: 1.5)),
//         contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:itechskill_app/screens/diplomas_detail_screen.dart';
import 'package:itechskill_app/screens/enrollment_screen.dart'; // ← ADDED
import 'package:itechskill_app/services/api_service.dart';

import 'dart:convert';
import 'package:http/http.dart' as http;

const String _apiBase = 'https://itechskill.com/api';

// ─── MODEL (same as before, but with phases extraction) ─────────────────────

class Diploma {
  final String id;
  final String title;
  final String shortTitle;
  final String category;
  final String description;     // raw HTML
  final String duration;
  final String level;
  final double price;
  final List<String> learningOutcomes;
  final String slug;

  Diploma({
    required this.id,
    required this.title,
    required this.shortTitle,
    required this.category,
    required this.description,
    required this.duration,
    required this.level,
    required this.price,
    required this.learningOutcomes,
    required this.slug,
  });

  bool get isFree => price == 0;

  static String _stripHtml(String s) => s
      .replaceAll(RegExp(r'<[^>]*>'), '')
      .replaceAll('&nbsp;', ' ')
      .replaceAll('&amp;', '&')
      .trim();

  List<String> get phases {
    final plain = _stripHtml(description);
    final reg = RegExp(r'Phase\s*\d+[:\s]+([^\n\d]+)', caseSensitive: false);
    final matches = reg.allMatches(plain).toList();
    return matches.take(3).map((m) => m.group(1)?.trim() ?? '').toList();
  }

  String get cardDescription {
    final plain = _stripHtml(description);
    final idx = plain.toLowerCase().indexOf(RegExp(r'phase\s*\d'));
    final intro = idx > 0 ? plain.substring(0, idx).trim() : plain;
    return intro.length > 160 ? '${intro.substring(0, 160)}…' : intro;
  }

  factory Diploma.fromJson(Map<String, dynamic> j) {
    final outcomes = <String>[];
    if (j['learningOutcomes'] is List) {
      for (final o in j['learningOutcomes'] as List) {
        outcomes.add(o.toString());
      }
    }
    return Diploma(
      id:               (j['_id'] ?? j['id'] ?? '').toString(),
      title:            (j['title'] ?? '').toString(),
      shortTitle:       (j['shortTitle'] ?? j['category'] ?? 'Diploma').toString(),
      category:         (j['category'] ?? '').toString(),
      description:      j['description']?.toString() ?? '',
      duration:         (j['duration'] ?? '12 Months').toString(),
      level:            (j['level'] ?? 'All Levels').toString(),
      price:            double.tryParse(j['price']?.toString() ?? '0') ?? 0,
      learningOutcomes: outcomes,
      slug:             (j['slug'] ?? '').toString(),
    );
  }
}

// ─── FETCH DIPLOMAS ──────────────────────────────────────────────────────────

Future<List<Diploma>> _fetchDiplomas() async {
  final rawList = await ApiService.getDiplomas();
  return rawList.whereType<Map<String, dynamic>>().map(Diploma.fromJson).toList();
}

// ═══════════════════════════════════════════════════════════════════════════════
// ─── MAIN DIPLOMAS SCREEN ─────────────────────────────────────────────────────
// ═══════════════════════════════════════════════════════════════════════════════

class DiplomasScreen extends StatefulWidget {
  const DiplomasScreen({super.key});

  @override
  State<DiplomasScreen> createState() => _DiplomasScreenState();
}

class _DiplomasScreenState extends State<DiplomasScreen> {
  List<Diploma> _diplomas = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetch();
  }

  Future<void> _fetch() async {
    setState(() { _loading = true; _error = null; });
    try {
      final data = await _fetchDiplomas();
      setState(() { _diplomas = data; _loading = false; });
    } catch (e) {
      setState(() { _error = 'Failed to load diplomas. Please try again.'; _loading = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F4F0),
      body: RefreshIndicator(
        color: const Color(0xFF22013A),
        onRefresh: _fetch,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _Hero(count: _diplomas.length)),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 32, 20, 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: RichText(
                        text: const TextSpan(
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Color(0xFF0F0524), letterSpacing: -0.3),
                          children: [
                            TextSpan(text: 'All '),
                            TextSpan(text: 'Diploma ', style: TextStyle(fontStyle: FontStyle.italic, color: Color(0xFF22013A))),
                            TextSpan(text: 'Programs'),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0xFF22013A).withOpacity(0.07),
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(color: const Color(0xFF22013A).withOpacity(0.15)),
                      ),
                      child: Text(
                        _loading ? '...' : '${_diplomas.length} Available',
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF22013A), letterSpacing: 0.5),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (_loading)
              const SliverToBoxAdapter(
                child: SizedBox(
                  height: 300,
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularProgressIndicator(color: Color(0xFF6B3FA0), strokeWidth: 3),
                        SizedBox(height: 14),
                        Text('Loading programs', style: TextStyle(color: Color(0xFF9B8DB0), fontSize: 14)),
                      ],
                    ),
                  ),
                ),
              )
            else if (_error != null)
              SliverToBoxAdapter(
                child: Center(
                  child: Container(
                    margin: const EdgeInsets.all(24),
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(color: const Color(0xFFFFF0F0), border: Border.all(color: const Color(0xFFFECACA)), borderRadius: BorderRadius.circular(14)),
                    child: Text(_error!, textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFFDC2626), fontSize: 14)),
                  ),
                ),
              )
            else if (_diplomas.isEmpty)
              const SliverToBoxAdapter(
                child: SizedBox(
                  height: 300,
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('📚', style: TextStyle(fontSize: 56)),
                        SizedBox(height: 16),
                        Text('No Programs Yet', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFF4A3060))),
                        SizedBox(height: 6),
                        Text('New diplomas are being added soon!', style: TextStyle(color: Color(0xFF9B8DB0), fontSize: 14)),
                      ],
                    ),
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, i) => _DiplomaCard(diploma: _diplomas[i], index: i),
                    childCount: _diplomas.length,
                  ),
                ),
              ),
            const SliverToBoxAdapter(child: SizedBox(height: 20)),
          ],
        ),
      ),
    );
  }
}

// ─── HERO SECTION ─────────────────────────────────────────────────────────────

class _Hero extends StatelessWidget {
  final int count;
  const _Hero({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2A043B), Color(0xFF4A0870), Color(0xFF868528)],
          stops: [0.0, 0.5, 1.0],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 40),
          child: Column(
            children: [
              Row(
                children: [
                  Builder(builder: (ctx) {
                    return GestureDetector(
                      onTap: () => Navigator.pop(ctx),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                        child: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
                      ),
                    );
                  }),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(color: Colors.white.withOpacity(0.18)),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('🎓', style: TextStyle(fontSize: 12)),
                    SizedBox(width: 6),
                    Text('PROFESSIONAL PROGRAMS', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFFFCD34D), letterSpacing: 2)),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Text('Diploma Programs', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Colors.white, height: 1.1, letterSpacing: -0.5), textAlign: TextAlign.center),
              const SizedBox(height: 4),
              const Text('Built for Your Career', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, fontStyle: FontStyle.italic, color: Color(0xFFFCD34D)), textAlign: TextAlign.center),
              const SizedBox(height: 12),
              const Text(
                'Industry-aligned, expert-led diplomas designed to give you real skills, real confidence, and a real career edge.',
                style: TextStyle(fontSize: 13, color: Colors.white, height: 1.7, fontWeight: FontWeight.w300),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.07),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.white.withOpacity(0.12)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _stat(count > 0 ? '$count' : '—', 'PROGRAMS'),
                      _vDivider(),
                      _stat('1 Yr', 'DURATION'),
                      _vDivider(),
                      _stat('100%', 'JOB FOCUSED'),
                      _vDivider(),
                      _stat('Live', '+ Recorded'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _stat(String value, String label) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [
            Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFFFCD34D), height: 1)),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 8, fontWeight: FontWeight.w600, color: Colors.white, letterSpacing: 1)),
          ],
        ),
      );

  Widget _vDivider() => Container(width: 1, height: 36, color: Colors.white.withOpacity(0.12));
}

// ─── DIPLOMA CARD ─────────────────────────────────────────────────────────────

class _DiplomaCard extends StatefulWidget {
  final Diploma diploma;
  final int index;
  const _DiplomaCard({required this.diploma, required this.index});

  @override
  State<_DiplomaCard> createState() => _DiplomaCardState();
}

class _DiplomaCardState extends State<_DiplomaCard> {
  bool _hovered = false;

  void _openDetail() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DiplomaDetailScreen(slug: widget.diploma.slug)),
    );
  }

  // ── ONLY CHANGE: show EnrollmentModal dialog instead of _ApplySheet ────────
void _showEnroll() {
    final d = widget.diploma;
    showDialog(
      context: context,
      builder: (_) => EnrollmentModal(        // ← CORRECT
        course: {
          'title':          d.title,
          'category':       'diploma',
          'installmentFee': d.isFree ? 'Free' : 'PKR ${d.price.toStringAsFixed(0)}',
          'discountedFee':  '',
          'duration':       d.duration,
        },
        onClose: () => Navigator.pop(context),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.diploma;
    final abbr = d.shortTitle.isNotEmpty ? d.shortTitle : d.category;
    final phases = d.phases;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: _openDetail,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 280),
          margin: const EdgeInsets.only(bottom: 12),
          transform: Matrix4.identity()..translate(0.0, _hovered ? -5.0 : 0.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: _hovered ? const Color(0xFF22013A).withOpacity(0.25) : const Color(0xFFECE9F1), width: 1),
            boxShadow: [
              BoxShadow(
                color: _hovered ? const Color(0xFF22013A).withOpacity(0.13) : Colors.black.withOpacity(0.05),
                blurRadius: _hovered ? 48 : 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Card Top Banner
              Container(
                height: 90,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF22013A), Color(0xFF8E5203), Color(0xFFF9F493)],
                    stops: [0.2, 0.5, 1.0],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            center: const Alignment(0.85, 0.2),
                            radius: 0.9,
                            colors: [const Color(0xFFFCD34D).withOpacity(0.15), Colors.transparent],
                          ),
                        ),
                      ),
                    ),
                    Positioned(top: 10, right: 16, child: Row(children: List.generate(3, (_) => _dot(Colors.white.withOpacity(0.2)))..insert(0, _dot(const Color(0xFFFCD34D).withOpacity(0.5))))),
                    if (d.category.isNotEmpty)
                      Positioned(
                        top: 14, left: 20,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFCD34D).withOpacity(0.15),
                            borderRadius: BorderRadius.circular(50),
                            border: Border.all(color: const Color(0xFFFCD34D).withOpacity(0.3)),
                          ),
                          child: Text(d.category.toUpperCase(), style: const TextStyle(fontSize: 8, fontWeight: FontWeight.w700, color: Color(0xFFFCD34D), letterSpacing: 1.5)),
                        ),
                      ),
                    Positioned(
                      bottom: 12, left: 20,
                      child: Text(abbr, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white, letterSpacing: 0.5, shadows: [Shadow(color: Colors.black38, blurRadius: 8)])),
                    ),
                  ],
                ),
              ),
              // Card Body
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 18, 22, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(d.title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF0F0524), height: 1.3)),
                    const SizedBox(height: 6),
                    Text(d.cardDescription, maxLines: 3, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280), height: 1.5)),
                    if (phases.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 5, runSpacing: 5,
                        children: phases.map((p) => Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(color: const Color(0xFF22013A).withOpacity(0.06), borderRadius: BorderRadius.circular(6), border: Border.all(color: const Color(0xFF22013A).withOpacity(0.12))),
                          child: Text(p.length > 30 ? '${p.substring(0, 30)}…' : p, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500, color: Color(0xFF22013A))),
                        )).toList(),
                      ),
                    ],
                  ],
                ),
              ),
              // Card Footer
              Container(
                padding: const EdgeInsets.fromLTRB(22, 12, 22, 18),
                decoration: const BoxDecoration(border: Border(top: BorderSide(color: Color(0xFFF3F4F6), width: 1))),
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 8,
                          children: [
                            Row(mainAxisSize: MainAxisSize.min, children: [
                              _metaIcon(Icons.access_time), const SizedBox(width: 4),
                              Text(d.duration, style: const TextStyle(fontSize: 11, color: Color(0xFF6B7280))),
                            ]),
                            Row(mainAxisSize: MainAxisSize.min, children: [
                              _metaIcon(Icons.show_chart), const SizedBox(width: 4),
                              Text(d.level, style: const TextStyle(fontSize: 11, color: Color(0xFF6B7280))),
                            ]),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(d.isFree ? 'Free Enrollment' : 'PKR-${d.price.toStringAsFixed(0)}',
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: d.isFree ? const Color(0xFF16A34A) : const Color(0xFF22013A))),
                      ],
                    ),
                    Row(
                      children: [
                        _actionButton('View', Icons.arrow_forward, onTap: _openDetail),
                        const SizedBox(width: 8),
                        _actionButton('Enroll', Icons.school, onTap: _showEnroll, isPrimary: true),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _metaIcon(IconData icon) => Icon(icon, size: 11, color: const Color(0xFF6B7280));
  Widget _dot(Color color) => Container(width: 7, height: 7, decoration: BoxDecoration(shape: BoxShape.circle, color: color));

  Widget _actionButton(String label, IconData icon, {required VoidCallback onTap, bool isPrimary = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          gradient: isPrimary ? const LinearGradient(colors: [Color(0xFF22013A), Color(0xFF8E5203)]) : null,
          color: isPrimary ? null : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: isPrimary ? null : Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: isPrimary ? [BoxShadow(color: const Color(0xFF22013A).withOpacity(0.2), blurRadius: 8)] : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: isPrimary ? Colors.white : const Color(0xFF22013A))),
            const SizedBox(width: 4),
            Icon(icon, size: 12, color: isPrimary ? Colors.white : const Color(0xFF22013A)),
          ],
        ),
      ),
    );
  }
}

// ─── APPLY SHEET (unchanged) ──────────────────────────────────────────────────

class _ApplySheet extends StatefulWidget {
  final Diploma diploma;
  const _ApplySheet({required this.diploma});

  @override
  State<_ApplySheet> createState() => _ApplySheetState();
}

class _ApplySheetState extends State<_ApplySheet> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _name.dispose(); _email.dispose(); _phone.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final name = _name.text.trim();
    final email = _email.text.trim();
    final phone = _phone.text.trim();
    if (name.isEmpty || email.isEmpty || phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please fill in all fields'), backgroundColor: Colors.red));
      return;
    }
    setState(() => _loading = true);
    try {
      final url = Uri.parse('$_apiBase/enrollments');
      final response = await http.post(url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name, 'email': email, 'phone': phone,
          'course': widget.diploma.title, 'programType': 'diploma',
          'duration': widget.diploma.duration, 'level': widget.diploma.level,
        }),
      );
      if (!mounted) return;
      if (response.statusCode == 200 || response.statusCode == 201) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('✅ Application submitted for "${widget.diploma.title}"!'), backgroundColor: const Color(0xFF16A34A)));
      } else {
        throw Exception('Submission failed');
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('❌ ${e.toString().replaceFirst('Exception: ', '')}'), backgroundColor: Colors.red));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 16),
            Text('Apply for ${widget.diploma.title}', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: Color(0xFF22013A))),
            const SizedBox(height: 4),
            Text('${widget.diploma.duration}  •  ${widget.diploma.level}', style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280))),
            const SizedBox(height: 20),
            _buildField(_name, 'Full Name', Icons.person_outline),
            const SizedBox(height: 12),
            _buildField(_email, 'Email Address', Icons.email_outlined, type: TextInputType.emailAddress),
            const SizedBox(height: 12),
            _buildField(_phone, 'Phone Number', Icons.phone_outlined, type: TextInputType.phone),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _loading ? null : _submit,
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF22013A), padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                child: _loading ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)) : const Text('Submit Application', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField(TextEditingController ctrl, String hint, IconData icon, {TextInputType type = TextInputType.text}) {
    return TextField(
      controller: ctrl,
      keyboardType: type,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon, color: Colors.grey.shade400, size: 20),
        filled: true, fillColor: Colors.grey.shade50,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Colors.grey.shade200)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Colors.grey.shade200)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFF22013A), width: 1.5)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }
}