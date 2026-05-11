// import 'package:flutter/material.dart';
// import 'package:itechskill_app/services/api_service.dart';
//  // adjust import path as needed

// // ─── DATA MODEL ───────────────────────────────────────────────────────────────

// class CourseItem {
//   final String id;
//   final String title;
//   final String installmentFee;
//   final String installmentDollar;
//   final String discountedFee;
//   final String discountedDollar;
//   final String duration;
//   final List<String> technologies;
//   final String projects;
//   final Color color;
//   final String description;
//   final String subDescription;
//   final List<CourseOutlineSection> outline;
//   final String category;

//   const CourseItem({
//     required this.id,
//     required this.title,
//     required this.installmentFee,
//     required this.installmentDollar,
//     required this.discountedFee,
//     required this.discountedDollar,
//     required this.duration,
//     required this.technologies,
//     required this.projects,
//     required this.color,
//     required this.description,
//     required this.subDescription,
//     required this.outline,
//     required this.category,
//   });

//   /// Maps a backend Program JSON object to a CourseItem.
//   /// [index] drives the alternating purple / brown colour pattern.
//   factory CourseItem.fromJson(Map<String, dynamic> json, int index) {
//     final color =
//         index.isEven ? const Color(0xFF22013A) : const Color(0xFF8E5203);

//     final List<String> techs =
//         (json['technologies'] as List? ?? []).map((t) => t.toString()).toList();

//     final List<CourseOutlineSection> outline =
//         (json['curriculum'] as List? ?? []).map((m) {
//       final topics =
//           (m['topics'] as List? ?? []).map((t) => t.toString()).toList();
//       return CourseOutlineSection(
//         title: m['moduleTitle']?.toString() ?? '',
//         topics: topics,
//       );
//     }).toList();

//     return CourseItem(
//       id: json['_id']?.toString() ?? '',
//       title: json['title']?.toString() ?? '',
//       installmentFee: json['installmentFee']?.toString() ?? '',
//       installmentDollar: json['installmentDollar']?.toString() ?? '',
//       discountedFee: json['discountedFee']?.toString() ?? '',
//       discountedDollar: json['discountedDollar']?.toString() ?? '',
//       duration: json['duration']?.toString() ?? '',
//       technologies: techs,
//       projects: json['projects']?.toString() ?? '5 Capstone Projects',
//       color: color,
//       description: json['description']?.toString() ?? '',
//       subDescription: json['overview']?.toString() ?? '',
//       outline: outline.isNotEmpty ? outline : _genericOutline,
//       category: json['category']?.toString() ?? 'professional',
//     );
//   }
// }

// class CourseOutlineSection {
//   final String title;
//   final List<String> topics;
//   const CourseOutlineSection({required this.title, required this.topics});
// }

// // ─── GENERIC FALLBACK OUTLINE ─────────────────────────────────────────────────

// const List<CourseOutlineSection> _genericOutline = [
//   CourseOutlineSection(title: 'Fundamentals', topics: [
//     'Introduction and core concepts',
//     'Tools and environment setup',
//     'Basic principles and workflows',
//     'Hands-on practice exercises',
//   ]),
//   CourseOutlineSection(title: 'Intermediate Skills', topics: [
//     'Real-world project structures',
//     'Industry best practices',
//     'Problem-solving techniques',
//     'Mini project implementation',
//   ]),
//   CourseOutlineSection(title: 'Advanced Topics', topics: [
//     'Advanced techniques and patterns',
//     'Performance optimization',
//     'Integration with other tools',
//     'Capstone project development',
//   ]),
// ];

// // ─── PROGRAMS FETCH HELPER ────────────────────────────────────────────────────

// /// Calls GET /api/programs and splits results into professional / short lists.
// Future<Map<String, List<CourseItem>>> fetchPrograms() async {
//   final dynamic raw = await ApiService.get('programs');

//   List<dynamic> list = [];
//   if (raw is List) {
//     list = raw;
//   } else if (raw is Map) {
//     list = (raw['programs'] ?? raw['data'] ?? raw['results'] ?? []) as List;
//   }

//   final List<CourseItem> professional = [];
//   final List<CourseItem> shortCourses = [];
//   int proIdx = 0;
//   int shortIdx = 0;

//   for (final item in list) {
//     if (item is! Map<String, dynamic>) continue;
//     if (item['isActive'] == false) continue;

//     final category = item['category']?.toString() ?? 'professional';
//     if (category == 'short') {
//       shortCourses.add(CourseItem.fromJson(item, shortIdx));
//       shortIdx++;
//     } else {
//       professional.add(CourseItem.fromJson(item, proIdx));
//       proIdx++;
//     }
//   }

//   return {'professional': professional, 'short': shortCourses};
// }

// // ═══════════════════════════════════════════════════════════════════════════════
// // ─── MAIN SCREEN ──────────────────────────────────────────────────────────────
// // ═══════════════════════════════════════════════════════════════════════════════

// class CoursesScreen extends StatefulWidget {
//   const CoursesScreen({super.key});

//   @override
//   State<CoursesScreen> createState() => _CoursesScreenState();
// }

// class _CoursesScreenState extends State<CoursesScreen> {
//   List<CourseItem> _professional = [];
//   List<CourseItem> _short = [];
//   bool _loading = true;
//   String? _error;

//   @override
//   void initState() {
//     super.initState();
//     _load();
//   }

//   Future<void> _load() async {
//     setState(() {
//       _loading = true;
//       _error = null;
//     });
//     try {
//       final data = await fetchPrograms();
//       setState(() {
//         _professional = data['professional'] ?? [];
//         _short = data['short'] ?? [];
//         _loading = false;
//       });
//     } catch (e) {
//       setState(() {
//         _error = e.toString().replaceFirst('Exception: ', '');
//         _loading = false;
//       });
//     }
//   }

//   int get _total => _professional.length + _short.length;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF22013A),
//         foregroundColor: Colors.white,
//         title: const Text(
//           'All Courses',
//           style: TextStyle(
//             fontStyle: FontStyle.italic,
//             fontWeight: FontWeight.w700,
//             fontSize: 18,
//           ),
//         ),
//         elevation: 0,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.refresh),
//             onPressed: _load,
//             tooltip: 'Refresh',
//           ),
//         ],
//       ),
//       body: _buildBody(),
//     );
//   }

//   Widget _buildBody() {
//     // ── Loading ──────────────────────────────────────────────────────────────
//     if (_loading) {
//       return const Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             CircularProgressIndicator(color: Color(0xFF22013A)),
//             SizedBox(height: 16),
//             Text('Loading courses...',
//                 style: TextStyle(color: Color(0xFF555555), fontSize: 14)),
//           ],
//         ),
//       );
//     }

//     // ── Error ────────────────────────────────────────────────────────────────
//     if (_error != null) {
//       return Center(
//         child: Padding(
//           padding: const EdgeInsets.all(32),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const Icon(Icons.wifi_off_rounded,
//                   size: 64, color: Color(0xFF22013A)),
//               const SizedBox(height: 16),
//               const Text('Could not load courses',
//                   style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w700,
//                       color: Color(0xFF1C1D1F))),
//               const SizedBox(height: 8),
//               Text(_error!,
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(
//                       fontSize: 13, color: Color(0xFF888888))),
//               const SizedBox(height: 24),
//               ElevatedButton.icon(
//                 onPressed: _load,
//                 icon: const Icon(Icons.refresh),
//                 label: const Text('Try Again'),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFF22013A),
//                   foregroundColor: Colors.white,
//                   padding: const EdgeInsets.symmetric(
//                       horizontal: 28, vertical: 13),
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8)),
//                   elevation: 0,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       );
//     }

//     // ── Empty ────────────────────────────────────────────────────────────────
//     if (_total == 0) {
//       return Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.school_outlined,
//                 size: 64,
//                 color: const Color(0xFF22013A).withOpacity(0.4)),
//             const SizedBox(height: 16),
//             const Text('No courses available',
//                 style: TextStyle(fontSize: 18, color: Color(0xFF888888))),
//           ],
//         ),
//       );
//     }

//     // ── Content ──────────────────────────────────────────────────────────────
//     return RefreshIndicator(
//       onRefresh: _load,
//       color: const Color(0xFF22013A),
//       child: SingleChildScrollView(
//         physics: const AlwaysScrollableScrollPhysics(),
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               'Browse Our Complete Course Catalog',
//               style: TextStyle(
//                 fontSize: 16,
//                 color: Color(0xFF555555),
//                 fontStyle: FontStyle.italic,
//               ),
//             ),
//             const SizedBox(height: 4),
//             Text(
//               '$_total courses available',
//               style: const TextStyle(
//                 fontSize: 14,
//                 color: Color(0xFF8E5203),
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//             const SizedBox(height: 24),

//             if (_professional.isNotEmpty) ...[
//               _sectionTitle('Professional Courses'),
//               const SizedBox(height: 16),
//               _CourseGrid(courses: _professional),
//               const SizedBox(height: 32),
//             ],

//             if (_short.isNotEmpty) ...[
//               _sectionTitle('Short Courses'),
//               const SizedBox(height: 16),
//               _CourseGrid(courses: _short),
//               const SizedBox(height: 40),
//             ],
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _sectionTitle(String title) => Text(
//         title,
//         style: const TextStyle(
//           fontSize: 20,
//           fontWeight: FontWeight.w700,
//           color: Color(0xFF1C1D1F),
//         ),
//       );
// }

// // ─── COURSE GRID ──────────────────────────────────────────────────────────────

// class _CourseGrid extends StatelessWidget {
//   final List<CourseItem> courses;
//   const _CourseGrid({required this.courses});

//   @override
//   Widget build(BuildContext context) {
//     final isTwoCol = MediaQuery.of(context).size.width > 700;

//     if (!isTwoCol) {
//       return Column(
//         children: courses
//             .map((c) => Padding(
//                   padding: const EdgeInsets.only(bottom: 16),
//                   child: _CourseCard(course: c),
//                 ))
//             .toList(),
//       );
//     }

//     final rows = <Widget>[];
//     for (int i = 0; i < courses.length; i += 2) {
//       final hasRight = i + 1 < courses.length;
//       rows.add(Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Expanded(child: _CourseCard(course: courses[i])),
//           const SizedBox(width: 16),
//           hasRight
//               ? Expanded(child: _CourseCard(course: courses[i + 1]))
//               : const Expanded(child: SizedBox()),
//         ],
//       ));
//       rows.add(const SizedBox(height: 16));
//     }
//     return Column(children: rows);
//   }
// }

// // ─── COURSE CARD ──────────────────────────────────────────────────────────────

// class _CourseCard extends StatelessWidget {
//   final CourseItem course;
//   const _CourseCard({required this.course});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: const Color(0xFFEDE9F8), width: 1.5),
//         boxShadow: const [
//           BoxShadow(
//               color: Colors.black12, blurRadius: 8, offset: Offset(0, 3)),
//         ],
//       ),
//       clipBehavior: Clip.antiAlias,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // ── Gradient header ───────────────────────────────────────────
//           Container(
//             width: double.infinity,
//             padding:
//                 const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 colors: [
//                   course.color,
//                   course.color == const Color(0xFF22013A)
//                       ? const Color(0xFF8E5203)
//                       : const Color(0xFF22013A),
//                 ],
//               ),
//             ),
//             child: Text(
//               course.title,
//               style: const TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w700,
//                 color: Colors.white,
//                 height: 1.3,
//               ),
//               textAlign: TextAlign.center,
//             ),
//           ),

//           // ── Card body ─────────────────────────────────────────────────
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 _feeRow('Total Fee (Installment):', course.installmentFee),
//                 const SizedBox(height: 2),
//                 _subText(course.installmentDollar),
//                 const SizedBox(height: 10),
//                 _feeRow('Discounted Fee (Advance):', course.discountedFee),
//                 const SizedBox(height: 2),
//                 _subText(course.discountedDollar),
//                 const Padding(
//                   padding: EdgeInsets.symmetric(vertical: 12),
//                   child: Divider(color: Color(0xFFE0E0E0), height: 1),
//                 ),
//                 _infoRow('Course Duration:', course.duration),
//                 const SizedBox(height: 8),
//                 _infoRow('🏆 Projects:', course.projects),
//                 const SizedBox(height: 12),
//                 const Text(
//                   'Technologies Covered:',
//                   style: TextStyle(
//                       fontSize: 12,
//                       color: Color(0xFF555555),
//                       fontWeight: FontWeight.w500),
//                 ),
//                 const SizedBox(height: 8),
//                 Wrap(
//                   spacing: 6,
//                   runSpacing: 6,
//                   children: course.technologies
//                       .map((t) => _TechTag(label: t))
//                       .toList(),
//                 ),
//                 const SizedBox(height: 16),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: ElevatedButton(
//                         onPressed: () => _showApplyDialog(context),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: const Color(0xFF22013A),
//                           foregroundColor: Colors.white,
//                           padding:
//                               const EdgeInsets.symmetric(vertical: 13),
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(6)),
//                           elevation: 0,
//                         ),
//                         child: const Text('Apply Now',
//                             style: TextStyle(
//                                 fontWeight: FontWeight.w700,
//                                 fontSize: 13)),
//                       ),
//                     ),
//                     const SizedBox(width: 10),
//                     Expanded(
//                       child: OutlinedButton(
//                         onPressed: () => _viewDetails(context),
//                         style: OutlinedButton.styleFrom(
//                           foregroundColor: const Color(0xFF22013A),
//                           side: const BorderSide(
//                               color: Color(0xFF22013A), width: 2),
//                           padding:
//                               const EdgeInsets.symmetric(vertical: 13),
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(6)),
//                         ),
//                         child: const Text('View Details',
//                             style: TextStyle(
//                                 fontWeight: FontWeight.w700,
//                                 fontSize: 13)),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _feeRow(String label, String amount) {
//     if (amount.isEmpty) return const SizedBox.shrink();
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Expanded(
//           flex: 5,
//           child: Text(label,
//               style: const TextStyle(
//                   fontSize: 11,
//                   color: Color(0xFF555555),
//                   fontWeight: FontWeight.w500)),
//         ),
//         const SizedBox(width: 8),
//         Text(amount,
//             style: const TextStyle(
//                 fontSize: 13,
//                 fontWeight: FontWeight.w800,
//                 color: Color(0xFF1C1D1F))),
//       ],
//     );
//   }

//   Widget _subText(String text) {
//     if (text.isEmpty) return const SizedBox.shrink();
//     return Align(
//       alignment: Alignment.centerRight,
//       child: Text(text,
//           style: const TextStyle(fontSize: 10, color: Color(0xFF8E5203))),
//     );
//   }

//   Widget _infoRow(String label, String value) {
//     if (value.isEmpty) return const SizedBox.shrink();
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(label,
//             style: const TextStyle(
//                 fontSize: 12,
//                 color: Color(0xFF555555),
//                 fontWeight: FontWeight.w500)),
//         Flexible(
//           child: Text(value,
//               textAlign: TextAlign.right,
//               style: const TextStyle(
//                   fontSize: 13,
//                   fontWeight: FontWeight.w700,
//                   color: Color(0xFF1C1D1F))),
//         ),
//       ],
//     );
//   }

//   void _showApplyDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       barrierDismissible: true,
//       builder: (_) => _ApplyDialog(course: course),
//     );
//   }

//   void _viewDetails(BuildContext context) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//           builder: (_) => CourseDetailScreen(course: course)),
//     );
//   }
// }

// // ─── TECH TAG ─────────────────────────────────────────────────────────────────

// class _TechTag extends StatelessWidget {
//   final String label;
//   const _TechTag({required this.label});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       decoration: BoxDecoration(
//         color: const Color(0xFF22013A).withOpacity(0.08),
//         borderRadius: BorderRadius.circular(20),
//         border:
//             Border.all(color: const Color(0xFF22013A).withOpacity(0.15)),
//       ),
//       child: Text(label,
//           style: const TextStyle(
//               fontSize: 10,
//               fontWeight: FontWeight.w600,
//               color: Color(0xFF22013A))),
//     );
//   }
// }

// // ═══════════════════════════════════════════════════════════════════════════════
// // ─── APPLY DIALOG ─────────────────────────────────────────────────────────────
// // ═══════════════════════════════════════════════════════════════════════════════

// class _ApplyDialog extends StatefulWidget {
//   final CourseItem course;
//   const _ApplyDialog({required this.course});

//   @override
//   State<_ApplyDialog> createState() => _ApplyDialogState();
// }

// class _ApplyDialogState extends State<_ApplyDialog> {
//   final _formKey   = GlobalKey<FormState>();
//   final _nameCtrl  = TextEditingController();
//   final _emailCtrl = TextEditingController();
//   final _phoneCtrl = TextEditingController();
//   final _msgCtrl   = TextEditingController();
//   bool  _loading   = false;
//   bool  _submitted = false;

//   static const _purple = Color(0xFF22013A);

//   @override
//   void dispose() {
//     _nameCtrl.dispose();
//     _emailCtrl.dispose();
//     _phoneCtrl.dispose();
//     _msgCtrl.dispose();
//     super.dispose();
//   }

//   Future<void> _submit() async {
//     if (!_formKey.currentState!.validate()) return;
//     setState(() => _loading = true);
//     await Future.delayed(const Duration(seconds: 2));
//     if (!mounted) return;
//     setState(() {
//       _loading = false;
//       _submitted = true;
//     });
//   }

//   void _closeDialog() => Navigator.of(context).pop();

//   @override
//   Widget build(BuildContext context) {
//     final mq = MediaQuery.of(context);
//     return Dialog(
//       backgroundColor: Colors.transparent,
//       insetPadding: EdgeInsets.only(
//         left: 16, right: 16,
//         top: mq.padding.top + 12, bottom: 12,
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(20),
//         child: Container(
//           color: Colors.white,
//           child: _submitted
//               ? _buildSuccessScreen(mq)
//               : _buildFormScreen(widget.course, mq),
//         ),
//       ),
//     );
//   }

//   // ── Gradient dialog header ─────────────────────────────────────────────────
//   Widget _dialogHeader(
//       {required IconData icon,
//       required String title,
//       String? subtitle}) {
//     return Container(
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Color(0xFFC8920A), Color(0xFFE4B84A)],
//           begin: Alignment.centerLeft,
//           end: Alignment.centerRight,
//         ),
//       ),
//       padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
//       child: Row(
//         children: [
//           Container(
//             width: 44, height: 44,
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.22),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Icon(icon, color: Colors.white, size: 24),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(title,
//                     style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 16,
//                         fontWeight: FontWeight.w800)),
//                 if (subtitle != null) ...[
//                   const SizedBox(height: 2),
//                   Text(subtitle,
//                       style: TextStyle(
//                           color: Colors.white.withOpacity(0.9),
//                           fontSize: 12.5)),
//                 ],
//               ],
//             ),
//           ),
//           GestureDetector(
//             onTap: _closeDialog,
//             child: Container(
//               width: 30, height: 30,
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.2),
//                 shape: BoxShape.circle,
//               ),
//               child: const Icon(Icons.close,
//                   color: Colors.white, size: 18),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildSuccessScreen(MediaQueryData mq) {
//     final firstName = _nameCtrl.text.trim().split(' ').first;
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         _dialogHeader(
//           icon: Icons.check_circle_outline,
//           title: 'Application Submitted!',
//         ),
//         Flexible(
//           child: SingleChildScrollView(
//             padding: EdgeInsets.only(
//               left: 20, right: 20, top: 24,
//               bottom: mq.viewInsets.bottom + 24,
//             ),
//             child: Column(
//               children: [
//                 Container(
//                   width: 70, height: 70,
//                   decoration: BoxDecoration(
//                       color: Colors.green.shade50,
//                       shape: BoxShape.circle),
//                   child: Icon(Icons.check_circle,
//                       color: Colors.green.shade600, size: 45),
//                 ),
//                 const SizedBox(height: 20),
//                 Text('Thank you $firstName!',
//                     style: const TextStyle(
//                         fontSize: 22,
//                         fontWeight: FontWeight.w800,
//                         color: Color(0xFF1C1D1F)),
//                     textAlign: TextAlign.center),
//                 const SizedBox(height: 12),
//                 Text(
//                     'We\'ve received your application for ${widget.course.title}.',
//                     style: const TextStyle(
//                         fontSize: 14,
//                         color: Color(0xFF555555),
//                         height: 1.4),
//                     textAlign: TextAlign.center),
//                 const SizedBox(height: 16),
//                 Text(
//                     'Our team will contact you at ${_emailCtrl.text} or ${_phoneCtrl.text} within 24 hours.',
//                     style: const TextStyle(
//                         fontSize: 13,
//                         color: Color(0xFF666666),
//                         height: 1.4),
//                     textAlign: TextAlign.center),
//                 const SizedBox(height: 28),
//                 SizedBox(
//                   width: double.infinity,
//                   child: TextButton(
//                     onPressed: _closeDialog,
//                     child: const Text('Close',
//                         style: TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w600,
//                             color: Color(0xFF888888))),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildFormScreen(CourseItem c, MediaQueryData mq) {
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         _dialogHeader(
//           icon: Icons.assignment_outlined,
//           title: 'Apply for a Course',
//           subtitle: c.title,
//         ),
//         Flexible(
//           child: SingleChildScrollView(
//             padding: EdgeInsets.only(
//               left: 20, right: 20, top: 18,
//               bottom: mq.viewInsets.bottom + 20,
//             ),
//             child: Form(
//               key: _formKey,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Fee summary chips
//                   Wrap(
//                     spacing: 8, runSpacing: 6,
//                     children: [
//                       if (c.installmentFee.isNotEmpty)
//                         _SummaryChip(
//                             icon: '💰',
//                             bold: c.installmentFee,
//                             sub: c.installmentDollar),
//                       if (c.discountedFee.isNotEmpty)
//                         _SummaryChip(
//                             icon: '🏷️',
//                             bold: c.discountedFee,
//                             sub: c.discountedDollar),
//                       if (c.duration.isNotEmpty)
//                         _SummaryChip(
//                             icon: '⏱️', bold: c.duration, sub: ''),
//                     ],
//                   ),
//                   const SizedBox(height: 22),

//                   _Label('Full Name', required: true),
//                   const SizedBox(height: 6),
//                   _AppField(
//                     ctrl: _nameCtrl,
//                     hint: 'e.g. Ali Hassan',
//                     icon: Icons.person_outline,
//                     type: TextInputType.name,
//                     validator: (v) =>
//                         (v == null || v.trim().isEmpty)
//                             ? 'Full name is required'
//                             : null,
//                   ),
//                   const SizedBox(height: 14),

//                   _Label('Email Address', required: true),
//                   const SizedBox(height: 6),
//                   _AppField(
//                     ctrl: _emailCtrl,
//                     hint: 'e.g. ali@gmail.com',
//                     icon: Icons.email_outlined,
//                     type: TextInputType.emailAddress,
//                     validator: (v) {
//                       if (v == null || v.trim().isEmpty) {
//                         return 'Email address is required';
//                       }
//                       if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$')
//                           .hasMatch(v.trim())) {
//                         return 'Enter a valid email address';
//                       }
//                       return null;
//                     },
//                   ),
//                   const SizedBox(height: 14),

//                   _Label('Phone Number', required: true),
//                   const SizedBox(height: 6),
//                   _AppField(
//                     ctrl: _phoneCtrl,
//                     hint: 'e.g. 0330-9998880',
//                     icon: Icons.phone_outlined,
//                     type: TextInputType.phone,
//                     validator: (v) =>
//                         (v == null || v.trim().isEmpty)
//                             ? 'Phone number is required'
//                             : null,
//                   ),
//                   const SizedBox(height: 14),

//                   _Label('Program', required: false),
//                   const SizedBox(height: 6),
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 14, vertical: 14),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFF0EBFF),
//                       borderRadius: BorderRadius.circular(10),
//                       border: Border.all(
//                           color: _purple.withOpacity(0.2)),
//                     ),
//                     child: Text(c.title,
//                         style: const TextStyle(
//                             color: _purple,
//                             fontWeight: FontWeight.w700,
//                             fontSize: 14)),
//                   ),
//                   const SizedBox(height: 14),

//                   _Label('Message',
//                       required: false, optional: true),
//                   const SizedBox(height: 6),
//                   TextFormField(
//                     controller: _msgCtrl,
//                     maxLines: 3,
//                     style: const TextStyle(fontSize: 14),
//                     decoration: InputDecoration(
//                       hintText:
//                           'Any questions or additional information...',
//                       hintStyle: const TextStyle(
//                           color: Color(0xFFAAAAAA), fontSize: 13),
//                       filled: true,
//                       fillColor: const Color(0xFFFAFAFA),
//                       contentPadding: const EdgeInsets.symmetric(
//                           horizontal: 14, vertical: 12),
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10),
//                           borderSide: const BorderSide(
//                               color: Color(0xFFDDDDDD))),
//                       enabledBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10),
//                           borderSide: const BorderSide(
//                               color: Color(0xFFDDDDDD))),
//                       focusedBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10),
//                           borderSide: const BorderSide(
//                               color: _purple, width: 1.5)),
//                     ),
//                   ),
//                   const SizedBox(height: 24),

//                   // Submit button
//                   SizedBox(
//                     width: double.infinity,
//                     height: 50,
//                     child: DecoratedBox(
//                       decoration: BoxDecoration(
//                         gradient: const LinearGradient(
//                           colors: [
//                             Color(0xFF22013A),
//                             Color(0xFF5B1FA8)
//                           ],
//                           begin: Alignment.centerLeft,
//                           end: Alignment.centerRight,
//                         ),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: ElevatedButton(
//                         onPressed: _loading ? null : _submit,
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.transparent,
//                           shadowColor: Colors.transparent,
//                           foregroundColor: Colors.white,
//                           shape: RoundedRectangleBorder(
//                               borderRadius:
//                                   BorderRadius.circular(12)),
//                         ),
//                         child: _loading
//                             ? const SizedBox(
//                                 width: 22, height: 22,
//                                 child: CircularProgressIndicator(
//                                     color: Colors.white,
//                                     strokeWidth: 2.5))
//                             : const Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.center,
//                                 children: [
//                                   Icon(Icons.send_rounded,
//                                       size: 16),
//                                   SizedBox(width: 8),
//                                   Text('Submit Application',
//                                       style: TextStyle(
//                                           fontSize: 15,
//                                           fontWeight:
//                                               FontWeight.w800,
//                                           letterSpacing: 0.3)),
//                                 ],
//                               ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 14),

//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(Icons.lock_outline_rounded,
//                           size: 12, color: Colors.grey.shade400),
//                       const SizedBox(width: 5),
//                       Flexible(
//                         child: Text(
//                           'Your information is safe with us and will only be used for enrollment purposes.',
//                           textAlign: TextAlign.center,
//                           style: TextStyle(
//                               fontSize: 11,
//                               color: Colors.grey.shade500),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// // ─── Small helper widgets ─────────────────────────────────────────────────────

// class _SummaryChip extends StatelessWidget {
//   final String icon, bold, sub;
//   const _SummaryChip(
//       {required this.icon, required this.bold, required this.sub});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding:
//           const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//       decoration: BoxDecoration(
//         color: const Color(0xFFFFF8EC),
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(
//             color: const Color(0xFFDAA520).withOpacity(0.35)),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Text(icon, style: const TextStyle(fontSize: 12)),
//           const SizedBox(width: 5),
//           Text(bold,
//               style: const TextStyle(
//                   fontSize: 12,
//                   fontWeight: FontWeight.w700,
//                   color: Color(0xFF333333))),
//           if (sub.isNotEmpty) ...[
//             const SizedBox(width: 3),
//             Text(sub,
//                 style: const TextStyle(
//                     fontSize: 10, color: Color(0xFF8E5203))),
//           ],
//         ],
//       ),
//     );
//   }
// }

// class _Label extends StatelessWidget {
//   final String text;
//   final bool required;
//   final bool optional;
//   const _Label(this.text,
//       {required this.required, this.optional = false});

//   @override
//   Widget build(BuildContext context) {
//     return Row(children: [
//       Text(text,
//           style: const TextStyle(
//               fontSize: 13,
//               fontWeight: FontWeight.w700,
//               color: Color(0xFF333333))),
//       if (required)
//         const Text(' *',
//             style: TextStyle(
//                 color: Colors.red, fontWeight: FontWeight.bold)),
//       if (optional)
//         const Text(' (optional)',
//             style: TextStyle(
//                 fontSize: 12, color: Color(0xFF888888))),
//     ]);
//   }
// }

// class _AppField extends StatelessWidget {
//   final TextEditingController ctrl;
//   final String hint;
//   final IconData icon;
//   final TextInputType type;
//   final String? Function(String?)? validator;
//   const _AppField({
//     required this.ctrl,
//     required this.hint,
//     required this.icon,
//     required this.type,
//     this.validator,
//   });

//   static const _purple = Color(0xFF22013A);

//   @override
//   Widget build(BuildContext context) {
//     return TextFormField(
//       controller: ctrl,
//       keyboardType: type,
//       validator: validator,
//       style: const TextStyle(fontSize: 14),
//       decoration: InputDecoration(
//         hintText: hint,
//         hintStyle:
//             const TextStyle(color: Color(0xFFAAAAAA), fontSize: 13),
//         prefixIcon:
//             Icon(icon, color: Colors.grey.shade400, size: 20),
//         filled: true,
//         fillColor: const Color(0xFFFAFAFA),
//         contentPadding: const EdgeInsets.symmetric(
//             horizontal: 14, vertical: 14),
//         border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide:
//                 const BorderSide(color: Color(0xFFDDDDDD))),
//         enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide:
//                 const BorderSide(color: Color(0xFFDDDDDD))),
//         focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide:
//                 const BorderSide(color: _purple, width: 1.5)),
//         errorBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide: const BorderSide(color: Colors.red)),
//         focusedErrorBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide:
//                 const BorderSide(color: Colors.red, width: 1.5)),
//       ),
//     );
//   }
// }

// // ═══════════════════════════════════════════════════════════════════════════════
// // ─── COURSE DETAIL SCREEN ─────────────────────────────────────────────────────
// // ═══════════════════════════════════════════════════════════════════════════════

// class CourseDetailScreen extends StatelessWidget {
//   final CourseItem course;
//   const CourseDetailScreen({super.key, required this.course});

//   Color get _accent => course.color == const Color(0xFF22013A)
//       ? const Color(0xFF8E5203)
//       : const Color(0xFF22013A);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF8F7FB),
//       body: CustomScrollView(
//         slivers: [
//           SliverAppBar(
//             expandedHeight: 220,
//             pinned: true,
//             backgroundColor: course.color,
//             foregroundColor: Colors.white,
//             elevation: 0,
//             flexibleSpace: FlexibleSpaceBar(
//               collapseMode: CollapseMode.parallax,
//               titlePadding: const EdgeInsets.only(
//                   left: 56, bottom: 14, right: 16),
//               title: Text(
//                 course.title,
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.w800,
//                   fontSize: 15,
//                 ),
//               ),
//               background: Stack(
//                 fit: StackFit.expand,
//                 children: [
//                   Container(
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                         colors: [course.color, _accent],
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     top: -40, right: -40,
//                     child: Container(
//                       width: 160, height: 160,
//                       decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           color: Colors.white.withOpacity(0.07)),
//                     ),
//                   ),
//                   Positioned(
//                     bottom: -30, left: -20,
//                     child: Container(
//                       width: 110, height: 110,
//                       decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           color: Colors.white.withOpacity(0.06)),
//                     ),
//                   ),
//                   Positioned(
//                     bottom: 16, left: 0, right: 0,
//                     child: Center(
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 14, vertical: 5),
//                         decoration: BoxDecoration(
//                           color: Colors.white.withOpacity(0.18),
//                           borderRadius: BorderRadius.circular(20),
//                           border: Border.all(
//                               color: Colors.white.withOpacity(0.3)),
//                         ),
//                         child: Text(
//                           '${course.title} Course in Islamabad',
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 11,
//                             fontWeight: FontWeight.w600,
//                             letterSpacing: 0.3,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           SliverToBoxAdapter(
//             child: Padding(
//               padding: const EdgeInsets.fromLTRB(16, 20, 16, 40),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Description
//                   _SectionCard(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           '${course.title} Course in Islamabad',
//                           style: TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.w800,
//                               color: course.color,
//                               height: 1.25),
//                         ),
//                         if (course.description.isNotEmpty) ...[
//                           const SizedBox(height: 12),
//                           Text(course.description,
//                               style: const TextStyle(
//                                   fontSize: 14,
//                                   color: Color(0xFF444444),
//                                   height: 1.65)),
//                         ],
//                         if (course.subDescription.isNotEmpty) ...[
//                           const SizedBox(height: 10),
//                           Text(course.subDescription,
//                               style: const TextStyle(
//                                   fontSize: 14,
//                                   color: Color(0xFF444444),
//                                   height: 1.65)),
//                         ],
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 16),

//                   // Fees & Duration
//                   _SectionHeader(
//                       icon: Icons.payments_outlined,
//                       label: 'Fees & Duration',
//                       color: course.color),
//                   const SizedBox(height: 10),
//                   Row(children: [
//                     Expanded(
//                         child: _InfoTile(
//                             emoji: '💰',
//                             label: 'Installment Fee',
//                             value: course.installmentFee,
//                             sub: course.installmentDollar,
//                             accentColor: course.color)),
//                     const SizedBox(width: 12),
//                     Expanded(
//                         child: _InfoTile(
//                             emoji: '🏷️',
//                             label: 'Discounted Fee',
//                             value: course.discountedFee,
//                             sub: course.discountedDollar,
//                             accentColor: _accent)),
//                   ]),
//                   const SizedBox(height: 12),
//                   Row(children: [
//                     Expanded(
//                         child: _InfoTile(
//                             emoji: '⏱️',
//                             label: 'Duration',
//                             value: course.duration,
//                             accentColor: course.color)),
//                     const SizedBox(width: 12),
//                     Expanded(
//                         child: _InfoTile(
//                             emoji: '🏆',
//                             label: 'Projects',
//                             value: course.projects,
//                             accentColor: _accent)),
//                   ]),
//                   const SizedBox(height: 24),

//                   // Course Outline
//                   if (course.outline.isNotEmpty) ...[
//                     _SectionHeader(
//                         icon: Icons.list_alt_outlined,
//                         label: 'Course Outline',
//                         color: course.color),
//                     const SizedBox(height: 12),
//                     ...course.outline.map((s) => _OutlineSection(
//                         section: s, accentColor: course.color)),
//                     const SizedBox(height: 24),
//                   ],

//                   // Technologies
//                   if (course.technologies.isNotEmpty) ...[
//                     _SectionHeader(
//                         icon: Icons.code_outlined,
//                         label: 'Technologies Covered',
//                         color: course.color),
//                     const SizedBox(height: 12),
//                     _SectionCard(
//                       child: Wrap(
//                         spacing: 8, runSpacing: 8,
//                         children: course.technologies
//                             .map((t) => _TechChip(
//                                 label: t,
//                                 accentColor: course.color))
//                             .toList(),
//                       ),
//                     ),
//                     const SizedBox(height: 24),
//                   ],

//                   // Career
//                   _SectionHeader(
//                       icon: Icons.work_outline_rounded,
//                       label: 'Freelancing & Career Opportunities',
//                       color: course.color),
//                   const SizedBox(height: 12),
//                   _SectionCard(
//                     child: Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Container(
//                           padding: const EdgeInsets.all(10),
//                           decoration: BoxDecoration(
//                             color: course.color.withOpacity(0.08),
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: Icon(Icons.rocket_launch_outlined,
//                               color: course.color, size: 22),
//                         ),
//                         const SizedBox(width: 14),
//                         Expanded(
//                           child: Text(
//                             'In this course, you\'ll also receive guidance on freelancing in the field of ${course.title}, including how to find clients, build a portfolio, and navigate the job market.',
//                             style: const TextStyle(
//                                 fontSize: 14,
//                                 color: Color(0xFF444444),
//                                 height: 1.65),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 16),

//                   // Certificate note
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 16, vertical: 14),
//                     decoration: BoxDecoration(
//                       color: course.color.withOpacity(0.06),
//                       borderRadius: BorderRadius.circular(14),
//                       border: Border.all(
//                           color: course.color.withOpacity(0.2)),
//                     ),
//                     child: Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Icon(Icons.verified_outlined,
//                             color: course.color, size: 20),
//                         const SizedBox(width: 10),
//                         Expanded(
//                           child: RichText(
//                             text: TextSpan(
//                               style: const TextStyle(
//                                   fontSize: 13.5,
//                                   color: Color(0xFF444444),
//                                   height: 1.55),
//                               children: const [
//                                 TextSpan(
//                                     text: 'Note: ',
//                                     style: TextStyle(
//                                         fontWeight: FontWeight.w700,
//                                         color: Color(0xFF1C1D1F))),
//                                 TextSpan(
//                                     text:
//                                         'Upon completion of this course, students will receive a '),
//                                 TextSpan(
//                                     text:
//                                         'certificate of achievement.',
//                                     style: TextStyle(
//                                         fontWeight: FontWeight.w700,
//                                         color: Color(0xFF1C1D1F))),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 32),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─── Shared detail-screen widgets ────────────────────────────────────────────

// class _SectionHeader extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final Color color;
//   const _SectionHeader(
//       {required this.icon, required this.label, required this.color});

//   @override
//   Widget build(BuildContext context) {
//     return Row(children: [
//       Container(
//         padding: const EdgeInsets.all(6),
//         decoration: BoxDecoration(
//           color: color.withOpacity(0.1),
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: Icon(icon, size: 18, color: color),
//       ),
//       const SizedBox(width: 10),
//       Expanded(
//         child: Text(label,
//             style: TextStyle(
//                 fontSize: 17,
//                 fontWeight: FontWeight.w800,
//                 color: color)),
//       ),
//     ]);
//   }
// }

// class _SectionCard extends StatelessWidget {
//   final Widget child;
//   const _SectionCard({required this.child});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: const Color(0xFFEEEEF5)),
//         boxShadow: const [
//           BoxShadow(
//               color: Colors.black12,
//               blurRadius: 6,
//               offset: Offset(0, 2)),
//         ],
//       ),
//       child: child,
//     );
//   }
// }

// class _InfoTile extends StatelessWidget {
//   final String emoji, label, value;
//   final String? sub;
//   final Color accentColor;
//   const _InfoTile({
//     required this.emoji,
//     required this.label,
//     required this.value,
//     this.sub,
//     required this.accentColor,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: const Color(0xFFEEEEF5)),
//         boxShadow: const [
//           BoxShadow(
//               color: Colors.black12,
//               blurRadius: 6,
//               offset: Offset(0, 2)),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(children: [
//             Text(emoji, style: const TextStyle(fontSize: 16)),
//             const SizedBox(width: 6),
//             Expanded(
//               child: Text(label,
//                   style: TextStyle(
//                       fontSize: 11,
//                       color: accentColor,
//                       fontWeight: FontWeight.w700,
//                       letterSpacing: 0.2)),
//             ),
//           ]),
//           const SizedBox(height: 8),
//           Text(value,
//               style: const TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w900,
//                   color: Color(0xFF1C1D1F))),
//           if (sub != null && sub!.isNotEmpty) ...[
//             const SizedBox(height: 2),
//             Text(sub!,
//                 style: const TextStyle(
//                     fontSize: 10, color: Color(0xFF8E5203))),
//           ],
//         ],
//       ),
//     );
//   }
// }

// class _OutlineSection extends StatefulWidget {
//   final CourseOutlineSection section;
//   final Color accentColor;
//   const _OutlineSection(
//       {required this.section, required this.accentColor});

//   @override
//   State<_OutlineSection> createState() => _OutlineSectionState();
// }

// class _OutlineSectionState extends State<_OutlineSection> {
//   bool _expanded = false;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 10),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: const Color(0xFFEEEEF5)),
//         boxShadow: const [
//           BoxShadow(
//               color: Colors.black12,
//               blurRadius: 6,
//               offset: Offset(0, 2)),
//         ],
//       ),
//       child: Column(children: [
//         InkWell(
//           borderRadius: BorderRadius.circular(14),
//           onTap: () => setState(() => _expanded = !_expanded),
//           child: Padding(
//             padding: const EdgeInsets.symmetric(
//                 horizontal: 16, vertical: 14),
//             child: Row(children: [
//               Container(
//                 width: 8, height: 8,
//                 decoration: BoxDecoration(
//                     color: widget.accentColor,
//                     shape: BoxShape.circle),
//               ),
//               const SizedBox(width: 10),
//               Expanded(
//                 child: Text(widget.section.title,
//                     style: TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w700,
//                         color: widget.accentColor)),
//               ),
//               Icon(
//                 _expanded
//                     ? Icons.keyboard_arrow_up_rounded
//                     : Icons.keyboard_arrow_down_rounded,
//                 color: widget.accentColor, size: 22,
//               ),
//             ]),
//           ),
//         ),
//         if (_expanded) ...[
//           const Divider(height: 1, color: Color(0xFFEEEEF5)),
//           Padding(
//             padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
//             child: Column(
//               children: widget.section.topics.map((topic) {
//                 return Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 5),
//                   child: Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.only(top: 6),
//                         child: Container(
//                           width: 5, height: 5,
//                           decoration: BoxDecoration(
//                             color: widget.accentColor
//                                 .withOpacity(0.5),
//                             shape: BoxShape.circle,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 10),
//                       Expanded(
//                         child: Text(topic,
//                             style: const TextStyle(
//                                 fontSize: 13.5,
//                                 color: Color(0xFF444444),
//                                 height: 1.5)),
//                       ),
//                     ],
//                   ),
//                 );
//               }).toList(),
//             ),
//           ),
//         ],
//       ]),
//     );
//   }
// }

// class _TechChip extends StatelessWidget {
//   final String label;
//   final Color accentColor;
//   const _TechChip(
//       {required this.label, required this.accentColor});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//       decoration: BoxDecoration(
//         color: accentColor.withOpacity(0.07),
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: accentColor.withOpacity(0.2)),
//       ),
//       child: Text(label,
//           style: TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w600,
//               color: accentColor)),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:itechskill_app/screens/cart_screen.dart';
// import 'package:itechskill_app/services/api_service.dart';

// // ─── DATA MODEL ───────────────────────────────────────────────────────────────

// class CourseItem {
//   final String id;
//   final String title;
//   final String installmentFee;
//   final String installmentDollar;
//   final String discountedFee;
//   final String discountedDollar;
//   final String duration;
//   final List<String> technologies;
//   final String projects;
//   final Color color;
//   final String description;
//   final String subDescription;
//   final List<CourseOutlineSection> outline;
//   final String category;

//   const CourseItem({
//     required this.id,
//     required this.title,
//     required this.installmentFee,
//     required this.installmentDollar,
//     required this.discountedFee,
//     required this.discountedDollar,
//     required this.duration,
//     required this.technologies,
//     required this.projects,
//     required this.color,
//     required this.description,
//     required this.subDescription,
//     required this.outline,
//     required this.category,
//   });

//   static String _stripHtml(String s) => s
//     .replaceAll(RegExp(r'<[^>]*>'), '')
//     .replaceAll('&nbsp;', ' ')
//     .replaceAll('&amp;', '&')
//     .replaceAll('&lt;', '<')
//     .replaceAll('&gt;', '>')
//     .trim();

//   factory CourseItem.fromJson(Map<String, dynamic> json, int index) {
//     final color =
//         index.isEven ? const Color(0xFF22013A) : const Color(0xFF8E5203);

//     final List<String> techs =
//         (json['technologies'] as List? ?? []).map((t) => t.toString()).toList();

//     final List<CourseOutlineSection> outline =
//         (json['curriculum'] as List? ?? []).map((m) {
//       final topics =
//           (m['topics'] as List? ?? []).map((t) => t.toString()).toList();
//       return CourseOutlineSection(
//         title: m['moduleTitle']?.toString() ?? '',
//         topics: topics,
//       );
//     }).toList();

//     return CourseItem(
//       id: json['_id']?.toString() ?? '',
//       title: json['title']?.toString() ?? '',
//       installmentFee: json['installmentFee']?.toString() ?? '',
//       installmentDollar: json['installmentDollar']?.toString() ?? '',
//       discountedFee: json['discountedFee']?.toString() ?? '',
//       discountedDollar: json['discountedDollar']?.toString() ?? '',
//       duration: json['duration']?.toString() ?? '',
//       technologies: techs,
//       projects: json['projects']?.toString() ?? '5 Capstone Projects',
//       color: color,
// description: _stripHtml(json['description']?.toString() ?? ''),
// subDescription: _stripHtml(json['overview']?.toString() ?? ''),
//       outline: outline.isNotEmpty ? outline : _genericOutline,
//       category: json['category']?.toString() ?? 'professional',
//     );
//   }
// }

// class CourseOutlineSection {
//   final String title;
//   final List<String> topics;
//   const CourseOutlineSection({required this.title, required this.topics});
// }

// // ─── GENERIC FALLBACK OUTLINE ─────────────────────────────────────────────────

// const List<CourseOutlineSection> _genericOutline = [
//   CourseOutlineSection(title: 'Fundamentals', topics: [
//     'Introduction and core concepts',
//     'Tools and environment setup',
//     'Basic principles and workflows',
//     'Hands-on practice exercises',
//   ]),
//   CourseOutlineSection(title: 'Intermediate Skills', topics: [
//     'Real-world project structures',
//     'Industry best practices',
//     'Problem-solving techniques',
//     'Mini project implementation',
//   ]),
//   CourseOutlineSection(title: 'Advanced Topics', topics: [
//     'Advanced techniques and patterns',
//     'Performance optimization',
//     'Integration with other tools',
//     'Capstone project development',
//   ]),
// ];

// // ─── PROGRAMS FETCH HELPER ────────────────────────────────────────────────────

// Future<Map<String, List<CourseItem>>> fetchPrograms() async {
//   final timestamp = DateTime.now().millisecondsSinceEpoch;
//   final dynamic raw = await ApiService.get('programs?_t=$timestamp');

//   List<dynamic> list = [];
//   if (raw is List) {
//     list = raw;
//   } else if (raw is Map) {
//     list = (raw['programs'] ?? raw['data'] ?? raw['results'] ?? []) as List;
//   }

//   final List<CourseItem> professional = [];
//   final List<CourseItem> shortCourses = [];
//   int proIdx = 0;
//   int shortIdx = 0;

//   for (final item in list) {
//     if (item is! Map<String, dynamic>) continue;
//     if (item['isActive'] == false) continue;

//     final category = item['category']?.toString() ?? 'professional';
//     if (category == 'short') {
//       shortCourses.add(CourseItem.fromJson(item, shortIdx));
//       shortIdx++;
//     } else {
//       professional.add(CourseItem.fromJson(item, proIdx));
//       proIdx++;
//     }
//   }

//   return {'professional': professional, 'short': shortCourses};
// }

// // ═══════════════════════════════════════════════════════════════════════════════
// // ─── MAIN SCREEN ──────────────────────────────────────────────────────────────
// // ═══════════════════════════════════════════════════════════════════════════════

// class CoursesScreen extends StatefulWidget {
//   const CoursesScreen({super.key});

//   @override
//   State<CoursesScreen> createState() => _CoursesScreenState();
// }

// class _CoursesScreenState extends State<CoursesScreen>
//     with WidgetsBindingObserver {
//   List<CourseItem> _professional = [];
//   List<CourseItem> _short = [];
//   bool _loading = true;
//   String? _error;
//   bool _initialLoadDone = false;

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addObserver(this);
//     _load();
//   }

//   @override
//   void dispose() {
//     WidgetsBinding.instance.removeObserver(this);
//     super.dispose();
//   }

//   @override
//   void didChangeAppLifecycleState(AppLifecycleState state) {
//     if (state == AppLifecycleState.resumed) {
//       _load();
//     }
//   }

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     if (_initialLoadDone) {
//       final route = ModalRoute.of(context);
//       if (route != null && route.isCurrent) {
//         _load();
//       }
//     }
//   }

//   Future<void> _load() async {
//     if (!mounted) return;
//     setState(() {
//       _loading = true;
//       _error = null;
//     });
//     try {
//       final data = await fetchPrograms();
//       if (!mounted) return;
//       setState(() {
//         _professional = data['professional'] ?? [];
//         _short = data['short'] ?? [];
//         _loading = false;
//         _initialLoadDone = true;
//       });
//     } catch (e) {
//       if (!mounted) return;
//       setState(() {
//         _error = e.toString().replaceFirst('Exception: ', '');
//         _loading = false;
//         _initialLoadDone = true;
//       });
//     }
//   }

//   int get _total => _professional.length + _short.length;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF22013A),
//         foregroundColor: Colors.white,
//         title: const Text(
//           'All Courses',
//           style: TextStyle(
//             fontStyle: FontStyle.italic,
//             fontWeight: FontWeight.w700,
//             fontSize: 18,
//           ),
//         ),
//         elevation: 0,
//         actions: [
//           _loading
//               ? const Padding(
//                   padding: EdgeInsets.all(14),
//                   child: SizedBox(
//                     width: 20,
//                     height: 20,
//                     child: CircularProgressIndicator(
//                       color: Colors.white,
//                       strokeWidth: 2,
//                     ),
//                   ),
//                 )
//               : IconButton(
//                   icon: const Icon(Icons.refresh),
//                   onPressed: _load,
//                   tooltip: 'Refresh',
//                 ),
//         ],
//       ),
//       body: _buildBody(),
//     );
//   }

//   Widget _buildBody() {
//     if (_loading) {
//       return const Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             CircularProgressIndicator(color: Color(0xFF22013A)),
//             SizedBox(height: 16),
//             Text(
//               'Loading courses...',
//               style: TextStyle(color: Color(0xFF555555), fontSize: 14),
//             ),
//           ],
//         ),
//       );
//     }

//     if (_error != null) {
//       return Center(
//         child: Padding(
//           padding: const EdgeInsets.all(32),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const Icon(Icons.wifi_off_rounded,
//                   size: 64, color: Color(0xFF22013A)),
//               const SizedBox(height: 16),
//               const Text(
//                 'Could not load courses',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.w700,
//                   color: Color(0xFF1C1D1F),
//                 ),
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 _error!,
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(fontSize: 13, color: Color(0xFF888888)),
//               ),
//               const SizedBox(height: 24),
//               ElevatedButton.icon(
//                 onPressed: _load,
//                 icon: const Icon(Icons.refresh),
//                 label: const Text('Try Again'),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFF22013A),
//                   foregroundColor: Colors.white,
//                   padding: const EdgeInsets.symmetric(
//                       horizontal: 28, vertical: 13),
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8)),
//                   elevation: 0,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       );
//     }

//     if (_total == 0) {
//       return Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.school_outlined,
//                 size: 64,
//                 color: const Color(0xFF22013A).withOpacity(0.4)),
//             const SizedBox(height: 16),
//             const Text('No courses available',
//                 style: TextStyle(fontSize: 18, color: Color(0xFF888888))),
//             const SizedBox(height: 16),
//             ElevatedButton.icon(
//               onPressed: _load,
//               icon: const Icon(Icons.refresh),
//               label: const Text('Refresh'),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color(0xFF22013A),
//                 foregroundColor: Colors.white,
//               ),
//             ),
//           ],
//         ),
//       );
//     }

//     return RefreshIndicator(
//       onRefresh: _load,
//       color: const Color(0xFF22013A),
//       child: SingleChildScrollView(
//         physics: const AlwaysScrollableScrollPhysics(),
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               'Browse Our Complete Course Catalog',
//               style: TextStyle(
//                 fontSize: 16,
//                 color: Color(0xFF555555),
//                 fontStyle: FontStyle.italic,
//               ),
//             ),
//             const SizedBox(height: 4),
//             Text(
//               '$_total courses available',
//               style: const TextStyle(
//                 fontSize: 14,
//                 color: Color(0xFF8E5203),
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//             const SizedBox(height: 24),
//             if (_professional.isNotEmpty) ...[
//               _sectionTitle('Professional Courses'),
//               const SizedBox(height: 16),
//               _CourseGrid(courses: _professional),
//               const SizedBox(height: 32),
//             ],
//             if (_short.isNotEmpty) ...[
//               _sectionTitle('Short Courses'),
//               const SizedBox(height: 16),
//               _CourseGrid(courses: _short),
//               const SizedBox(height: 40),
//             ],
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _sectionTitle(String title) => Text(
//         title,
//         style: const TextStyle(
//           fontSize: 20,
//           fontWeight: FontWeight.w700,
//           color: Color(0xFF1C1D1F),
//         ),
//       );
// }

// // ─── COURSE GRID ──────────────────────────────────────────────────────────────

// class _CourseGrid extends StatelessWidget {
//   final List<CourseItem> courses;
//   const _CourseGrid({required this.courses});

//   @override
//   Widget build(BuildContext context) {
//     final isTwoCol = MediaQuery.of(context).size.width > 700;

//     if (!isTwoCol) {
//       return Column(
//         children: courses
//             .map((c) => Padding(
//                   padding: const EdgeInsets.only(bottom: 16),
//                   child: _CourseCard(course: c),
//                 ))
//             .toList(),
//       );
//     }

//     final rows = <Widget>[];
//     for (int i = 0; i < courses.length; i += 2) {
//       final hasRight = i + 1 < courses.length;
//       rows.add(Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Expanded(child: _CourseCard(course: courses[i])),
//           const SizedBox(width: 16),
//           hasRight
//               ? Expanded(child: _CourseCard(course: courses[i + 1]))
//               : const Expanded(child: SizedBox()),
//         ],
//       ));
//       rows.add(const SizedBox(height: 16));
//     }
//     return Column(children: rows);
//   }
// }

// // ─── COURSE CARD ──────────────────────────────────────────────────────────────

// class _CourseCard extends StatefulWidget {
//   final CourseItem course;
//   const _CourseCard({required this.course});

//   @override
//   State<_CourseCard> createState() => _CourseCardState();
// }

// class _CourseCardState extends State<_CourseCard> {
//   bool _inCart = false;

//   void _toggleCart() {
//     setState(() => _inCart = !_inCart);

//     ScaffoldMessenger.of(context).clearSnackBars();
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(
//           _inCart
//               ? '${widget.course.title} added to cart'
//               : '${widget.course.title} removed from cart',
//         ),
//         backgroundColor: const Color(0xFF22013A),
//         duration: const Duration(seconds: 2),
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: const Color(0xFFEDE9F8), width: 1.5),
//         boxShadow: const [
//           BoxShadow(
//               color: Colors.black12, blurRadius: 8, offset: Offset(0, 3)),
//         ],
//       ),
//       clipBehavior: Clip.antiAlias,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // ── Gradient header ───────────────────────────────────────────
//           Container(
//             width: double.infinity,
//             padding:
//                 const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 colors: [
//                   widget.course.color,
//                   widget.course.color == const Color(0xFF22013A)
//                       ? const Color(0xFF8E5203)
//                       : const Color(0xFF22013A),
//                 ],
//               ),
//             ),
//             child: Text(
//               widget.course.title,
//               style: const TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w700,
//                 color: Colors.white,
//                 height: 1.3,
//               ),
//               textAlign: TextAlign.center,
//             ),
//           ),

//           // ── Card body ─────────────────────────────────────────────────
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 _feeRow('Total Fee (Installment):',
//                     widget.course.installmentFee),
//                 const SizedBox(height: 2),
//                 _subText(widget.course.installmentDollar),
//                 const SizedBox(height: 10),
//                 _feeRow('Discounted Fee (Advance):',
//                     widget.course.discountedFee),
//                 const SizedBox(height: 2),
//                 _subText(widget.course.discountedDollar),
//                 const Padding(
//                   padding: EdgeInsets.symmetric(vertical: 12),
//                   child: Divider(color: Color(0xFFE0E0E0), height: 1),
//                 ),
//                 _infoRow('Course Duration:', widget.course.duration),
//                 const SizedBox(height: 8),
//                 _infoRow('🏆 Projects:', widget.course.projects),
//                 const SizedBox(height: 12),
//                 const Text(
//                   'Technologies Covered:',
//                   style: TextStyle(
//                       fontSize: 12,
//                       color: Color(0xFF555555),
//                       fontWeight: FontWeight.w500),
//                 ),
//                 const SizedBox(height: 8),
//                 Wrap(
//                   spacing: 6,
//                   runSpacing: 6,
//                   children: widget.course.technologies
//                       .map((t) => _TechTag(label: t))
//                       .toList(),
//                 ),
//                 const SizedBox(height: 16),

//                 // ── Action buttons row ────────────────────────────────
//                 Row(
//                   children: [
//                     // Apply Now
//                     Expanded(
//                       child: ElevatedButton(
//                         onPressed: () => _showApplyDialog(context),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: const Color(0xFF22013A),
//                           foregroundColor: Colors.white,
//                           padding:
//                               const EdgeInsets.symmetric(vertical: 13),
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(6)),
//                           elevation: 0,
//                         ),
//                         child: const Text(
//                           'Apply Now',
//                           style: TextStyle(
//                               fontWeight: FontWeight.w700, fontSize: 13),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                     // View Details
//                     Expanded(
//                       child: OutlinedButton(
//                         onPressed: () => _viewDetails(context),
//                         style: OutlinedButton.styleFrom(
//                           foregroundColor: const Color(0xFF22013A),
//                           side: const BorderSide(
//                               color: Color(0xFF22013A), width: 2),
//                           padding:
//                               const EdgeInsets.symmetric(vertical: 13),
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(6)),
//                         ),
//                         child: const Text(
//                           'View Details',
//                           style: TextStyle(
//                               fontWeight: FontWeight.w700, fontSize: 13),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                     // ── Cart button (NEW) ─────────────────────────────
//                     Container(
//                       decoration: BoxDecoration(
//                         border: Border.all(
//                           color: _inCart
//                               ? const Color(0xFF22013A)
//                               : const Color(0xFFCCCCCC),
//                           width: 2,
//                         ),
//                         borderRadius: BorderRadius.circular(6),
//                         color: _inCart
//                             ? const Color(0xFF22013A)
//                             : Colors.white,
//                       ),
//                       child: IconButton(
//                         onPressed: _toggleCart,
//                         icon: Icon(
//                           _inCart
//                               ? Icons.shopping_cart
//                               : Icons.shopping_cart_outlined,
//                           color: _inCart
//                               ? Colors.white
//                               : const Color(0xFF22013A),
//                           size: 20,
//                         ),
//                         padding: const EdgeInsets.all(10),
//                         constraints: const BoxConstraints(
//                           minWidth: 44,
//                           minHeight: 44,
//                         ),
//                         tooltip: _inCart ? 'Remove from cart' : 'Add to cart',
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _feeRow(String label, String amount) {
//     if (amount.isEmpty) return const SizedBox.shrink();
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Expanded(
//           flex: 5,
//           child: Text(label,
//               style: const TextStyle(
//                   fontSize: 11,
//                   color: Color(0xFF555555),
//                   fontWeight: FontWeight.w500)),
//         ),
//         const SizedBox(width: 8),
//         Text(amount,
//             style: const TextStyle(
//                 fontSize: 13,
//                 fontWeight: FontWeight.w800,
//                 color: Color(0xFF1C1D1F))),
//       ],
//     );
//   }

//   Widget _subText(String text) {
//     if (text.isEmpty) return const SizedBox.shrink();
//     return Align(
//       alignment: Alignment.centerRight,
//       child: Text(text,
//           style: const TextStyle(fontSize: 10, color: Color(0xFF8E5203))),
//     );
//   }

//   Widget _infoRow(String label, String value) {
//     if (value.isEmpty) return const SizedBox.shrink();
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(label,
//             style: const TextStyle(
//                 fontSize: 12,
//                 color: Color(0xFF555555),
//                 fontWeight: FontWeight.w500)),
//         Flexible(
//           child: Text(value,
//               textAlign: TextAlign.right,
//               style: const TextStyle(
//                   fontSize: 13,
//                   fontWeight: FontWeight.w700,
//                   color: Color(0xFF1C1D1F))),
//         ),
//       ],
//     );
//   }

//   void _showApplyDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       barrierDismissible: true,
//       builder: (_) => _ApplyDialog(course: widget.course),
//     );
//   }

//   void _viewDetails(BuildContext context) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//           builder: (_) => CourseDetailScreen(course: widget.course)),
//     );
//   }
// }

// // ─── TECH TAG ─────────────────────────────────────────────────────────────────

// class _TechTag extends StatelessWidget {
//   final String label;
//   const _TechTag({required this.label});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       decoration: BoxDecoration(
//         color: const Color(0xFF22013A).withOpacity(0.08),
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: const Color(0xFF22013A).withOpacity(0.15)),
//       ),
//       child: Text(label,
//           style: const TextStyle(
//               fontSize: 10,
//               fontWeight: FontWeight.w600,
//               color: Color(0xFF22013A))),
//     );
//   }
// }

// // ═══════════════════════════════════════════════════════════════════════════════
// // ─── APPLY DIALOG ─────────────────────────────────────────────────────────────
// // ═══════════════════════════════════════════════════════════════════════════════

// class _ApplyDialog extends StatefulWidget {
//   final CourseItem course;
//   const _ApplyDialog({required this.course});

//   @override
//   State<_ApplyDialog> createState() => _ApplyDialogState();
// }

// class _ApplyDialogState extends State<_ApplyDialog> {
//   final _formKey = GlobalKey<FormState>();
//   final _nameCtrl = TextEditingController();
//   final _emailCtrl = TextEditingController();
//   final _phoneCtrl = TextEditingController();
//   final _msgCtrl = TextEditingController();
//   bool _loading = false;
//   bool _submitted = false;
//   String? _submitError;

//   static const _purple = Color(0xFF22013A);

//   @override
//   void dispose() {
//     _nameCtrl.dispose();
//     _emailCtrl.dispose();
//     _phoneCtrl.dispose();
//     _msgCtrl.dispose();
//     super.dispose();
//   }

//   Future<void> _submit() async {
//     if (!_formKey.currentState!.validate()) return;
//     setState(() {
//       _loading = true;
//       _submitError = null;
//     });
//     try {
//       await ApiService.post('applications', {
//         'name': _nameCtrl.text.trim(),
//         'email': _emailCtrl.text.trim(),
//         'phone': _phoneCtrl.text.trim(),
//         'message': _msgCtrl.text.trim(),
//         'programId': widget.course.id,
//         'programTitle': widget.course.title,
//       });
//       if (!mounted) return;
//       setState(() {
//         _loading = false;
//         _submitted = true;
//       });
//     } catch (e) {
//       if (!mounted) return;
//       setState(() {
//         _loading = false;
//         _submitError = e.toString().replaceFirst('Exception: ', '');
//       });
//     }
//   }

//   void _closeDialog() => Navigator.of(context).pop();

//   @override
//   Widget build(BuildContext context) {
//     final mq = MediaQuery.of(context);
//     return Dialog(
//       backgroundColor: Colors.transparent,
//       insetPadding: EdgeInsets.only(
//         left: 16,
//         right: 16,
//         top: mq.padding.top + 12,
//         bottom: 12,
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(20),
//         child: Container(
//           color: Colors.white,
//           child: _submitted
//               ? _buildSuccessScreen(mq)
//               : _buildFormScreen(widget.course, mq),
//         ),
//       ),
//     );
//   }

//   Widget _dialogHeader(
//       {required IconData icon, required String title, String? subtitle}) {
//     return Container(
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Color(0xFFC8920A), Color(0xFFE4B84A)],
//           begin: Alignment.centerLeft,
//           end: Alignment.centerRight,
//         ),
//       ),
//       padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
//       child: Row(
//         children: [
//           Container(
//             width: 44,
//             height: 44,
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.22),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Icon(icon, color: Colors.white, size: 24),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(title,
//                     style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 16,
//                         fontWeight: FontWeight.w800)),
//                 if (subtitle != null) ...[
//                   const SizedBox(height: 2),
//                   Text(subtitle,
//                       style: TextStyle(
//                           color: Colors.white.withOpacity(0.9),
//                           fontSize: 12.5)),
//                 ],
//               ],
//             ),
//           ),
//           GestureDetector(
//             onTap: _closeDialog,
//             child: Container(
//               width: 30,
//               height: 30,
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.2),
//                 shape: BoxShape.circle,
//               ),
//               child: const Icon(Icons.close, color: Colors.white, size: 18),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildSuccessScreen(MediaQueryData mq) {
//     final firstName = _nameCtrl.text.trim().split(' ').first;
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         _dialogHeader(
//           icon: Icons.check_circle_outline,
//           title: 'Application Submitted!',
//         ),
//         Flexible(
//           child: SingleChildScrollView(
//             padding: EdgeInsets.only(
//               left: 20,
//               right: 20,
//               top: 24,
//               bottom: mq.viewInsets.bottom + 24,
//             ),
//             child: Column(
//               children: [
//                 Container(
//                   width: 70,
//                   height: 70,
//                   decoration: BoxDecoration(
//                       color: Colors.green.shade50, shape: BoxShape.circle),
//                   child: Icon(Icons.check_circle,
//                       color: Colors.green.shade600, size: 45),
//                 ),
//                 const SizedBox(height: 20),
//                 Text(
//                   'Thank you $firstName!',
//                   style: const TextStyle(
//                       fontSize: 22,
//                       fontWeight: FontWeight.w800,
//                       color: Color(0xFF1C1D1F)),
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 12),
//                 Text(
//                   'We\'ve received your application for ${widget.course.title}.',
//                   style: const TextStyle(
//                       fontSize: 14, color: Color(0xFF555555), height: 1.4),
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 16),
//                 Text(
//                   'Our team will contact you at ${_emailCtrl.text} or ${_phoneCtrl.text} within 24 hours.',
//                   style: const TextStyle(
//                       fontSize: 13, color: Color(0xFF666666), height: 1.4),
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 28),
//                 SizedBox(
//                   width: double.infinity,
//                   child: TextButton(
//                     onPressed: _closeDialog,
//                     child: const Text('Close',
//                         style: TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w600,
//                             color: Color(0xFF888888))),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildFormScreen(CourseItem c, MediaQueryData mq) {
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         _dialogHeader(
//           icon: Icons.assignment_outlined,
//           title: 'Apply for a Course',
//           subtitle: c.title,
//         ),
//         Flexible(
//           child: SingleChildScrollView(
//             padding: EdgeInsets.only(
//               left: 20,
//               right: 20,
//               top: 18,
//               bottom: mq.viewInsets.bottom + 20,
//             ),
//             child: Form(
//               key: _formKey,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Wrap(
//                     spacing: 8,
//                     runSpacing: 6,
//                     children: [
//                       if (c.installmentFee.isNotEmpty)
//                         _SummaryChip(
//                             icon: '💰',
//                             bold: c.installmentFee,
//                             sub: c.installmentDollar),
//                       if (c.discountedFee.isNotEmpty)
//                         _SummaryChip(
//                             icon: '🏷️',
//                             bold: c.discountedFee,
//                             sub: c.discountedDollar),
//                       if (c.duration.isNotEmpty)
//                         _SummaryChip(icon: '⏱️', bold: c.duration, sub: ''),
//                     ],
//                   ),
//                   const SizedBox(height: 22),
//                   _Label('Full Name', required: true),
//                   const SizedBox(height: 6),
//                   _AppField(
//                     ctrl: _nameCtrl,
//                     hint: 'e.g. Ali Hassan',
//                     icon: Icons.person_outline,
//                     type: TextInputType.name,
//                     validator: (v) => (v == null || v.trim().isEmpty)
//                         ? 'Full name is required'
//                         : null,
//                   ),
//                   const SizedBox(height: 14),
//                   _Label('Email Address', required: true),
//                   const SizedBox(height: 6),
//                   _AppField(
//                     ctrl: _emailCtrl,
//                     hint: 'e.g. ali@gmail.com',
//                     icon: Icons.email_outlined,
//                     type: TextInputType.emailAddress,
//                     validator: (v) {
//                       if (v == null || v.trim().isEmpty) {
//                         return 'Email address is required';
//                       }
//                       if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$')
//                           .hasMatch(v.trim())) {
//                         return 'Enter a valid email address';
//                       }
//                       return null;
//                     },
//                   ),
//                   const SizedBox(height: 14),
//                   _Label('Phone Number', required: true),
//                   const SizedBox(height: 6),
//                   _AppField(
//                     ctrl: _phoneCtrl,
//                     hint: 'e.g. 0330-9998880',
//                     icon: Icons.phone_outlined,
//                     type: TextInputType.phone,
//                     validator: (v) => (v == null || v.trim().isEmpty)
//                         ? 'Phone number is required'
//                         : null,
//                   ),
//                   const SizedBox(height: 14),
//                   _Label('Program', required: false),
//                   const SizedBox(height: 6),
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 14, vertical: 14),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFF0EBFF),
//                       borderRadius: BorderRadius.circular(10),
//                       border: Border.all(
//                           color: _purple.withOpacity(0.2)),
//                     ),
//                     child: Text(c.title,
//                         style: const TextStyle(
//                             color: _purple,
//                             fontWeight: FontWeight.w700,
//                             fontSize: 14)),
//                   ),
//                   const SizedBox(height: 14),
//                   _Label('Message', required: false, optional: true),
//                   const SizedBox(height: 6),
//                   TextFormField(
//                     controller: _msgCtrl,
//                     maxLines: 3,
//                     style: const TextStyle(fontSize: 14),
//                     decoration: InputDecoration(
//                       hintText:
//                           'Any questions or additional information...',
//                       hintStyle: const TextStyle(
//                           color: Color(0xFFAAAAAA), fontSize: 13),
//                       filled: true,
//                       fillColor: const Color(0xFFFAFAFA),
//                       contentPadding: const EdgeInsets.symmetric(
//                           horizontal: 14, vertical: 12),
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10),
//                           borderSide:
//                               const BorderSide(color: Color(0xFFDDDDDD))),
//                       enabledBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10),
//                           borderSide:
//                               const BorderSide(color: Color(0xFFDDDDDD))),
//                       focusedBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10),
//                           borderSide: const BorderSide(
//                               color: _purple, width: 1.5)),
//                     ),
//                   ),
//                   if (_submitError != null) ...[
//                     const SizedBox(height: 14),
//                     Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 14, vertical: 12),
//                       decoration: BoxDecoration(
//                         color: Colors.red.shade50,
//                         borderRadius: BorderRadius.circular(10),
//                         border: Border.all(color: Colors.red.shade200),
//                       ),
//                       child: Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Icon(Icons.error_outline,
//                               color: Colors.red.shade600, size: 18),
//                           const SizedBox(width: 8),
//                           Expanded(
//                             child: Text(
//                               _submitError!,
//                               style: TextStyle(
//                                   fontSize: 13,
//                                   color: Colors.red.shade700,
//                                   height: 1.4),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                   const SizedBox(height: 24),
//                   SizedBox(
//                     width: double.infinity,
//                     height: 50,
//                     child: DecoratedBox(
//                       decoration: BoxDecoration(
//                         gradient: const LinearGradient(
//                           colors: [Color(0xFF22013A), Color(0xFF5B1FA8)],
//                           begin: Alignment.centerLeft,
//                           end: Alignment.centerRight,
//                         ),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: ElevatedButton(
//                         onPressed: _loading ? null : _submit,
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.transparent,
//                           shadowColor: Colors.transparent,
//                           foregroundColor: Colors.white,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12)),
//                         ),
//                         child: _loading
//                             ? const SizedBox(
//                                 width: 22,
//                                 height: 22,
//                                 child: CircularProgressIndicator(
//                                     color: Colors.white, strokeWidth: 2.5),
//                               )
//                             : const Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Icon(Icons.send_rounded, size: 16),
//                                   SizedBox(width: 8),
//                                   Text('Submit Application',
//                                       style: TextStyle(
//                                           fontSize: 15,
//                                           fontWeight: FontWeight.w800,
//                                           letterSpacing: 0.3)),
//                                 ],
//                               ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 14),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(Icons.lock_outline_rounded,
//                           size: 12, color: Colors.grey.shade400),
//                       const SizedBox(width: 5),
//                       Flexible(
//                         child: Text(
//                           'Your information is safe with us and will only be used for enrollment purposes.',
//                           textAlign: TextAlign.center,
//                           style: TextStyle(
//                               fontSize: 11, color: Colors.grey.shade500),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// // ─── Small helper widgets ─────────────────────────────────────────────────────

// class _SummaryChip extends StatelessWidget {
//   final String icon, bold, sub;
//   const _SummaryChip(
//       {required this.icon, required this.bold, required this.sub});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//       decoration: BoxDecoration(
//         color: const Color(0xFFFFF8EC),
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(
//             color: const Color(0xFFDAA520).withOpacity(0.35)),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Text(icon, style: const TextStyle(fontSize: 12)),
//           const SizedBox(width: 5),
//           Text(bold,
//               style: const TextStyle(
//                   fontSize: 12,
//                   fontWeight: FontWeight.w700,
//                   color: Color(0xFF333333))),
//           if (sub.isNotEmpty) ...[
//             const SizedBox(width: 3),
//             Text(sub,
//                 style: const TextStyle(
//                     fontSize: 10, color: Color(0xFF8E5203))),
//           ],
//         ],
//       ),
//     );
//   }
// }

// class _Label extends StatelessWidget {
//   final String text;
//   final bool required;
//   final bool optional;
//   const _Label(this.text, {required this.required, this.optional = false});

//   @override
//   Widget build(BuildContext context) {
//     return Row(children: [
//       Text(text,
//           style: const TextStyle(
//               fontSize: 13,
//               fontWeight: FontWeight.w700,
//               color: Color(0xFF333333))),
//       if (required)
//         const Text(' *',
//             style:
//                 TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
//       if (optional)
//         const Text(' (optional)',
//             style: TextStyle(fontSize: 12, color: Color(0xFF888888))),
//     ]);
//   }
// }

// class _AppField extends StatelessWidget {
//   final TextEditingController ctrl;
//   final String hint;
//   final IconData icon;
//   final TextInputType type;
//   final String? Function(String?)? validator;
//   const _AppField({
//     required this.ctrl,
//     required this.hint,
//     required this.icon,
//     required this.type,
//     this.validator,
//   });

//   static const _purple = Color(0xFF22013A);

//   @override
//   Widget build(BuildContext context) {
//     return TextFormField(
//       controller: ctrl,
//       keyboardType: type,
//       validator: validator,
//       style: const TextStyle(fontSize: 14),
//       decoration: InputDecoration(
//         hintText: hint,
//         hintStyle:
//             const TextStyle(color: Color(0xFFAAAAAA), fontSize: 13),
//         prefixIcon: Icon(icon, color: Colors.grey.shade400, size: 20),
//         filled: true,
//         fillColor: const Color(0xFFFAFAFA),
//         contentPadding:
//             const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
//         border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide: const BorderSide(color: Color(0xFFDDDDDD))),
//         enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide: const BorderSide(color: Color(0xFFDDDDDD))),
//         focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide: const BorderSide(color: _purple, width: 1.5)),
//         errorBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide: const BorderSide(color: Colors.red)),
//         focusedErrorBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide: const BorderSide(color: Colors.red, width: 1.5)),
//       ),
//     );
//   }
// }

// // ═══════════════════════════════════════════════════════════════════════════════
// // ─── COURSE DETAIL SCREEN ─────────────────────────────────────────────────────
// // ═══════════════════════════════════════════════════════════════════════════════

// class CourseDetailScreen extends StatelessWidget {
//   final CourseItem course;
//   const CourseDetailScreen({super.key, required this.course});

//   Color get _accent => course.color == const Color(0xFF22013A)
//       ? const Color(0xFF8E5203)
//       : const Color(0xFF22013A);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF8F7FB),
//       body: CustomScrollView(
//         slivers: [
//           SliverAppBar(
//             expandedHeight: 220,
//             pinned: true,
//             backgroundColor: course.color,
//             foregroundColor: Colors.white,
//             elevation: 0,
//             actions: [
//               IconButton(
//                 icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white),
//                 onPressed: (){
//                   Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => const CartScreen()),
//                   );
//           },
//               ),
//             ],
//             flexibleSpace: FlexibleSpaceBar(
//               collapseMode: CollapseMode.parallax,
//               titlePadding:
//                   const EdgeInsets.only(left: 56, bottom: 14, right: 16),
//               title: Text(
//                 course.title,
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.w800,
//                   fontSize: 15,
//                 ),
//               ),
//               background: Stack(
//                 fit: StackFit.expand,
//                 children: [
//                   Container(
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                         colors: [course.color, _accent],
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     top: -40, right: -40,
//                     child: Container(
//                       width: 160, height: 160,
//                       decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           color: Colors.white.withOpacity(0.07)),
//                     ),
//                   ),
//                   Positioned(
//                     bottom: -30, left: -20,
//                     child: Container(
//                       width: 110, height: 110,
//                       decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           color: Colors.white.withOpacity(0.06)),
//                     ),
//                   ),
//                   Positioned(
//                     bottom: 16, left: 0, right: 0,
//                     child: Center(
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 14, vertical: 5),
//                         decoration: BoxDecoration(
//                           color: Colors.white.withOpacity(0.18),
//                           borderRadius: BorderRadius.circular(20),
//                           border: Border.all(
//                               color: Colors.white.withOpacity(0.3)),
//                         ),
//                         child: Text(
//                           '${course.title} \nCourse in Islamabad',
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 11,
//                             fontWeight: FontWeight.w600,
//                             letterSpacing: 0.3,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           SliverToBoxAdapter(
//             child: Padding(
//               padding: const EdgeInsets.fromLTRB(16, 20, 16, 40),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   _SectionCard(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           '${course.title} Course in Islamabad',
//                           style: TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.w800,
//                               color: course.color,
//                               height: 1.25),
//                         ),
//                         if (course.description.isNotEmpty) ...[
//                           const SizedBox(height: 12),
//                           Text(course.description,
//                               style: const TextStyle(
//                                   fontSize: 14,
//                                   color: Color(0xFF444444),
//                                   height: 1.65)),
//                         ],
//                         if (course.subDescription.isNotEmpty) ...[
//                           const SizedBox(height: 10),
//                           Text(course.subDescription,
//                               style: const TextStyle(
//                                   fontSize: 14,
//                                   color: Color(0xFF444444),
//                                   height: 1.65)),
//                         ],
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 16),
//                   _SectionHeader(
//                       icon: Icons.payments_outlined,
//                       label: 'Fees & Duration',
//                       color: course.color),
//                   const SizedBox(height: 10),
//                   Row(children: [
//                     Expanded(
//                         child: _InfoTile(
//                             emoji: '💰',
//                             label: 'Installment Fee',
//                             value: course.installmentFee,
//                             sub: course.installmentDollar,
//                             accentColor: course.color)),
//                     const SizedBox(width: 12),
//                     Expanded(
//                         child: _InfoTile(
//                             emoji: '🏷️',
//                             label: 'Discounted Fee',
//                             value: course.discountedFee,
//                             sub: course.discountedDollar,
//                             accentColor: _accent)),
//                   ]),
//                   const SizedBox(height: 12),
//                   Row(children: [
//                     Expanded(
//                         child: _InfoTile(
//                             emoji: '⏱️',
//                             label: 'Duration',
//                             value: course.duration,
//                             accentColor: course.color)),
//                     const SizedBox(width: 12),
//                     Expanded(
//                         child: _InfoTile(
//                             emoji: '🏆',
//                             label: 'Projects',
//                             value: course.projects,
//                             accentColor: _accent)),
//                   ]),
//                   const SizedBox(height: 24),
//                   if (course.outline.isNotEmpty) ...[
//                     _SectionHeader(
//                         icon: Icons.list_alt_outlined,
//                         label: 'Course Outline',
//                         color: course.color),
//                     const SizedBox(height: 12),
//                     ...course.outline.map((s) => _OutlineSection(
//                         section: s, accentColor: course.color)),
//                     const SizedBox(height: 24),
//                   ],
//                   if (course.technologies.isNotEmpty) ...[
//                     _SectionHeader(
//                         icon: Icons.code_outlined,
//                         label: 'Technologies Covered',
//                         color: course.color),
//                     const SizedBox(height: 12),
//                     _SectionCard(
//                       child: Wrap(
//                         spacing: 8,
//                         runSpacing: 8,
//                         children: course.technologies
//                             .map((t) => _TechChip(
//                                 label: t, accentColor: course.color))
//                             .toList(),
//                       ),
//                     ),
//                     const SizedBox(height: 24),
//                   ],
//                   _SectionHeader(
//                       icon: Icons.work_outline_rounded,
//                       label: 'Freelancing & Career Opportunities',
//                       color: course.color),
//                   const SizedBox(height: 12),
//                   _SectionCard(
//                     child: Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Container(
//                           padding: const EdgeInsets.all(10),
//                           decoration: BoxDecoration(
//                             color: course.color.withOpacity(0.08),
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: Icon(Icons.rocket_launch_outlined,
//                               color: course.color, size: 22),
//                         ),
//                         const SizedBox(width: 14),
//                         Expanded(
//                           child: Text(
//                             'In this course, you\'ll also receive guidance on freelancing in the field of ${course.title}, including how to find clients, build a portfolio, and navigate the job market.',
//                             style: const TextStyle(
//                                 fontSize: 14,
//                                 color: Color(0xFF444444),
//                                 height: 1.65),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 16),
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 16, vertical: 14),
//                     decoration: BoxDecoration(
//                       color: course.color.withOpacity(0.06),
//                       borderRadius: BorderRadius.circular(14),
//                       border: Border.all(
//                           color: course.color.withOpacity(0.2)),
//                     ),
//                     child: Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Icon(Icons.verified_outlined,
//                             color: course.color, size: 20),
//                         const SizedBox(width: 10),
//                         Expanded(
//                           child: RichText(
//                             text: TextSpan(
//                               style: const TextStyle(
//                                   fontSize: 13.5,
//                                   color: Color(0xFF444444),
//                                   height: 1.55),
//                               children: const [
//                                 TextSpan(
//                                     text: 'Note: ',
//                                     style: TextStyle(
//                                         fontWeight: FontWeight.w700,
//                                         color: Color(0xFF1C1D1F))),
//                                 TextSpan(
//                                     text:
//                                         'Upon completion of this course, students will receive a '),
//                                 TextSpan(
//                                     text: 'certificate of achievement.',
//                                     style: TextStyle(
//                                         fontWeight: FontWeight.w700,
//                                         color: Color(0xFF1C1D1F))),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 32),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─── Shared detail-screen widgets ─────────────────────────────────────────────

// class _SectionHeader extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final Color color;
//   const _SectionHeader(
//       {required this.icon, required this.label, required this.color});

//   @override
//   Widget build(BuildContext context) {
//     return Row(children: [
//       Container(
//         padding: const EdgeInsets.all(6),
//         decoration: BoxDecoration(
//           color: color.withOpacity(0.1),
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: Icon(icon, size: 18, color: color),
//       ),
//       const SizedBox(width: 10),
//       Expanded(
//         child: Text(label,
//             style: TextStyle(
//                 fontSize: 17,
//                 fontWeight: FontWeight.w800,
//                 color: color)),
//       ),
//     ]);
//   }
// }

// class _SectionCard extends StatelessWidget {
//   final Widget child;
//   const _SectionCard({required this.child});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: const Color(0xFFEEEEF5)),
//         boxShadow: const [
//           BoxShadow(
//               color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
//         ],
//       ),
//       child: child,
//     );
//   }
// }

// class _InfoTile extends StatelessWidget {
//   final String emoji, label, value;
//   final String? sub;
//   final Color accentColor;
//   const _InfoTile({
//     required this.emoji,
//     required this.label,
//     required this.value,
//     this.sub,
//     required this.accentColor,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: const Color(0xFFEEEEF5)),
//         boxShadow: const [
//           BoxShadow(
//               color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(children: [
//             Text(emoji, style: const TextStyle(fontSize: 16)),
//             const SizedBox(width: 6),
//             Expanded(
//               child: Text(label,
//                   style: TextStyle(
//                       fontSize: 11,
//                       color: accentColor,
//                       fontWeight: FontWeight.w700,
//                       letterSpacing: 0.2)),
//             ),
//           ]),
//           const SizedBox(height: 8),
//           Text(value,
//               style: const TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w900,
//                   color: Color(0xFF1C1D1F))),
//           if (sub != null && sub!.isNotEmpty) ...[
//             const SizedBox(height: 2),
//             Text(sub!,
//                 style: const TextStyle(
//                     fontSize: 10, color: Color(0xFF8E5203))),
//           ],
//         ],
//       ),
//     );
//   }
// }

// class _OutlineSection extends StatefulWidget {
//   final CourseOutlineSection section;
//   final Color accentColor;
//   const _OutlineSection(
//       {required this.section, required this.accentColor});

//   @override
//   State<_OutlineSection> createState() => _OutlineSectionState();
// }

// class _OutlineSectionState extends State<_OutlineSection> {
//   bool _expanded = false;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 10),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: const Color(0xFFEEEEF5)),
//         boxShadow: const [
//           BoxShadow(
//               color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
//         ],
//       ),
//       child: Column(children: [
//         InkWell(
//           borderRadius: BorderRadius.circular(14),
//           onTap: () => setState(() => _expanded = !_expanded),
//           child: Padding(
//             padding:
//                 const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//             child: Row(children: [
//               Container(
//                 width: 8, height: 8,
//                 decoration: BoxDecoration(
//                     color: widget.accentColor, shape: BoxShape.circle),
//               ),
//               const SizedBox(width: 10),
//               Expanded(
//                 child: Text(widget.section.title,
//                     style: TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w700,
//                         color: widget.accentColor)),
//               ),
//               Icon(
//                 _expanded
//                     ? Icons.keyboard_arrow_up_rounded
//                     : Icons.keyboard_arrow_down_rounded,
//                 color: widget.accentColor,
//                 size: 22,
//               ),
//             ]),
//           ),
//         ),
//         if (_expanded) ...[
//           const Divider(height: 1, color: Color(0xFFEEEEF5)),
//           Padding(
//             padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
//             child: Column(
//               children: widget.section.topics.map((topic) {
//                 return Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 5),
//                   child: Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.only(top: 6),
//                         child: Container(
//                           width: 5, height: 5,
//                           decoration: BoxDecoration(
//                             color: widget.accentColor.withOpacity(0.5),
//                             shape: BoxShape.circle,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 10),
//                       Expanded(
//                         child: Text(topic,
//                             style: const TextStyle(
//                                 fontSize: 13.5,
//                                 color: Color(0xFF444444),
//                                 height: 1.5)),
//                       ),
//                     ],
//                   ),
//                 );
//               }).toList(),
//             ),
//           ),
//         ],
//       ]),
//     );
//   }
// }

// class _TechChip extends StatelessWidget {
//   final String label;
//   final Color accentColor;
//   const _TechChip({required this.label, required this.accentColor});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//       decoration: BoxDecoration(
//         color: accentColor.withOpacity(0.07),
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: accentColor.withOpacity(0.2)),
//       ),
//       child: Text(label,
//           style: TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w600,
//               color: accentColor)),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:itechskill_app/screens/cart_screen.dart' show CartScreen;
import 'package:itechskill_app/screens/checkout_screen.dart' as checkout;
import 'package:itechskill_app/screens/course_detail_screen.dart';
import 'package:itechskill_app/services/api_service.dart';
import 'package:itechskill_app/widgets/trending_courses.dart' as trending;

// ─── DATA MODEL ───────────────────────────────────────────────────────────────

class CourseItem {
  final String id;
  final String title;
  final String installmentFee;
  final String installmentDollar;
  final String discountedFee;
  final String discountedDollar;
  final String duration;
  final List<String> technologies;
  final String projects;
  final Color color;
  final String description;
  final String subDescription;
  final List<CourseOutlineSection> outline;
  final String category;

  const CourseItem({
    required this.id,
    required this.title,
    required this.installmentFee,
    required this.installmentDollar,
    required this.discountedFee,
    required this.discountedDollar,
    required this.duration,
    required this.technologies,
    required this.projects,
    required this.color,
    required this.description,
    required this.subDescription,
    required this.outline,
    required this.category,
  });

  static String _stripHtml(String s) => s
      .replaceAll(RegExp(r'<[^>]*>'), '')
      .replaceAll('&nbsp;', ' ')
      .replaceAll('&amp;', '&')
      .replaceAll('&lt;', '<')
      .replaceAll('&gt;', '>')
      .trim();

  factory CourseItem.fromJson(Map<String, dynamic> json, int index) {
    final color = index.isEven
        ? const Color(0xFF22013A)
        : const Color(0xFF8E5203);
    final List<String> techs = (json['technologies'] as List? ?? [])
        .map((t) => t.toString())
        .toList();
    final List<CourseOutlineSection> outline =
        (json['curriculum'] as List? ?? []).map((m) {
          final topics = (m['topics'] as List? ?? [])
              .map((t) => t.toString())
              .toList();
          return CourseOutlineSection(
            title: m['moduleTitle']?.toString() ?? '',
            topics: topics,
          );
        }).toList();

    return CourseItem(
      id: json['_id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      installmentFee: json['installmentFee']?.toString() ?? '',
      installmentDollar: json['installmentDollar']?.toString() ?? '',
      discountedFee: json['discountedFee']?.toString() ?? '',
      discountedDollar: json['discountedDollar']?.toString() ?? '',
      duration: json['duration']?.toString() ?? '',
      technologies: techs,
      projects: json['projects']?.toString() ?? '5 Capstone Projects',
      color: color,
      description: _stripHtml(json['description']?.toString() ?? ''),
      subDescription: _stripHtml(json['overview']?.toString() ?? ''),
      outline: outline.isNotEmpty ? outline : _genericOutline,
      category: json['category']?.toString() ?? 'professional',
    );
  }

  // ✅ Convert to the CheckoutPage's CourseItem type
  checkout.CourseItem toCheckoutItem() {
    final displayPrice = discountedFee.isNotEmpty ? discountedFee : installmentFee;
    // Create the checkout CourseItem object
    // Note: Adjust the parameters based on what checkout.CourseItem expects
    return checkout.CourseItem(
      id: id,
      title: title,
      price: displayPrice,
      // Add other required fields based on checkout_screen.dart's CourseItem constructor
    );
  }

  // ✅ Strip non-numeric chars and parse price to double
  double get numericPrice {
    final raw = discountedFee.isNotEmpty ? discountedFee : installmentFee;
    return double.tryParse(raw.replaceAll(RegExp(r'[^\d.]'), '')) ?? 0.0;
  }

  double get numericOriginalPrice {
    final raw = installmentFee;
    final v = double.tryParse(raw.replaceAll(RegExp(r'[^\d.]'), '')) ?? 0.0;
    return v > 0 ? v : numericPrice;
  }
}

class CourseOutlineSection {
  final String title;
  final List<String> topics;
  const CourseOutlineSection({required this.title, required this.topics});
}

// ─── GENERIC FALLBACK OUTLINE ─────────────────────────────────────────────────

const List<CourseOutlineSection> _genericOutline = [
  CourseOutlineSection(
    title: 'Fundamentals',
    topics: [
      'Introduction and core concepts',
      'Tools and environment setup',
      'Basic principles and workflows',
      'Hands-on practice exercises',
    ],
  ),
  CourseOutlineSection(
    title: 'Intermediate Skills',
    topics: [
      'Real-world project structures',
      'Industry best practices',
      'Problem-solving techniques',
      'Mini project implementation',
    ],
  ),
  CourseOutlineSection(
    title: 'Advanced Topics',
    topics: [
      'Advanced techniques and patterns',
      'Performance optimization',
      'Integration with other tools',
      'Capstone project development',
    ],
  ),
];

// ─── FETCH PROGRAMS ───────────────────────────────────────────────────────────

Future<Map<String, List<CourseItem>>> fetchPrograms() async {
  final timestamp = DateTime.now().millisecondsSinceEpoch;
  final dynamic raw = await ApiService.get('programs?_t=$timestamp');

  List<dynamic> list = [];
  if (raw is List) {
    list = raw;
  } else if (raw is Map) {
    list = (raw['programs'] ?? raw['data'] ?? raw['results'] ?? []) as List;
  }

  final List<CourseItem> professional = [];
  final List<CourseItem> shortCourses = [];
  int proIdx = 0, shortIdx = 0;

  for (final item in list) {
    if (item is! Map<String, dynamic>) continue;
    if (item['isActive'] == false) continue;
    final category = item['category']?.toString() ?? 'professional';
    if (category == 'short') {
      shortCourses.add(CourseItem.fromJson(item, shortIdx++));
    } else {
      professional.add(CourseItem.fromJson(item, proIdx++));
    }
  }

  return {'professional': professional, 'short': shortCourses};
}

// ─── SHARED HELPER: navigate to CheckoutPage for a single course ──────────────

void _goToCheckout(BuildContext context, CourseItem course) {
  // Ensure it's in globalCart
  final alreadyInCart = trending.globalCart.items.any((c) => c.id == course.id);
  if (!alreadyInCart) {
    trending.globalCart.add(
      trending.Course(
        id: course.id,
        courseRef: course.id,
        title: course.title,
        description: course.description,
        thumbnail: '',
        instructor: '',
        rating: 0,
        ratingCount: 0,
        price: course.discountedFee.isNotEmpty
            ? course.discountedFee
            : course.installmentFee,
        originalPrice:
            course.installmentFee.isNotEmpty && course.discountedFee.isNotEmpty
            ? course.installmentFee
            : null,
        hours: course.duration,
        level: 'All Levels',
        points: course.technologies,
        emoji: '📚',
      ),
    );
  }

  final displayPrice = course.discountedFee.isNotEmpty 
      ? course.discountedFee 
      : course.installmentFee;
  
  // Create checkout CourseItem directly
  final checkoutItem = checkout.CourseItem(
    id: course.id,
    title: course.title,
    price: displayPrice,
    // Add any other required parameters here based on checkout.CourseItem
  );

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => checkout.CheckoutPage(
        cartItems: [checkoutItem],
        cartTotal: course.numericPrice,
        cartOriginalTotal: course.numericOriginalPrice,
        clearCart: () => trending.globalCart.remove(course.id),
      ),
    ),
  );
}

// ═══════════════════════════════════════════════════════════════════════════════
// ─── COURSES SCREEN ───────────────────────────────────────────────────────────
// ═══════════════════════════════════════════════════════════════════════════════

class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen>
    with WidgetsBindingObserver {
  List<CourseItem> _professional = [];
  List<CourseItem> _short = [];
  bool _loading = true;
  String? _error;
  bool _initialLoadDone = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _load();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _load();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialLoadDone) {
      final route = ModalRoute.of(context);
      if (route != null && route.isCurrent) _load();
    }
  }

  Future<void> _load() async {
    if (!mounted) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final data = await fetchPrograms();
      if (!mounted) return;
      setState(() {
        _professional = data['professional'] ?? [];
        _short = data['short'] ?? [];
        _loading = false;
        _initialLoadDone = true;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString().replaceFirst('Exception: ', '');
        _loading = false;
        _initialLoadDone = true;
      });
    }
  }

  int get _total => _professional.length + _short.length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF22013A),
        foregroundColor: Colors.white,
        title: const Text(
          'All Courses',
          style: TextStyle(
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            tooltip: 'Cart',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartScreen()),
            ),
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Color(0xFF22013A)),
            SizedBox(height: 16),
            Text(
              'Loading courses...',
              style: TextStyle(color: Color(0xFF555555), fontSize: 14),
            ),
          ],
        ),
      );
    }

    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.wifi_off_rounded,
                size: 64,
                color: Color(0xFF22013A),
              ),
              const SizedBox(height: 16),
              const Text(
                'Could not load courses',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1C1D1F),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _error!,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 13, color: Color(0xFF888888)),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _load,
                icon: const Icon(Icons.refresh),
                label: const Text('Try Again'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF22013A),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 13,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 0,
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (_total == 0) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.school_outlined,
              size: 64,
              color: const Color(0xFF22013A).withOpacity(0.4),
            ),
            const SizedBox(height: 16),
            const Text(
              'No courses available',
              style: TextStyle(fontSize: 18, color: Color(0xFF888888)),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _load,
              icon: const Icon(Icons.refresh),
              label: const Text('Refresh'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF22013A),
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _load,
      color: const Color(0xFF22013A),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Browse Our Complete Course Catalog',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF555555),
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '$_total courses available',
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF8E5203),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 24),
            if (_professional.isNotEmpty) ...[
              _sectionTitle('Professional Courses'),
              const SizedBox(height: 16),
              _CourseGrid(courses: _professional),
              const SizedBox(height: 32),
            ],
            if (_short.isNotEmpty) ...[
              _sectionTitle('Short Courses'),
              const SizedBox(height: 16),
              _CourseGrid(courses: _short),
              const SizedBox(height: 40),
            ],
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) => Text(
    title,
    style: const TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w700,
      color: Color(0xFF1C1D1F),
    ),
  );
}

// ─── COURSE GRID ──────────────────────────────────────────────────────────────

class _CourseGrid extends StatelessWidget {
  final List<CourseItem> courses;
  const _CourseGrid({required this.courses});

  @override
  Widget build(BuildContext context) {
    final isTwoCol = MediaQuery.of(context).size.width > 700;
    if (!isTwoCol) {
      return Column(
        children: courses
            .map(
              (c) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: _CourseCard(course: c),
              ),
            )
            .toList(),
      );
    }
    final rows = <Widget>[];
    for (int i = 0; i < courses.length; i += 2) {
      final hasRight = i + 1 < courses.length;
      rows.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _CourseCard(course: courses[i])),
            const SizedBox(width: 16),
            hasRight
                ? Expanded(child: _CourseCard(course: courses[i + 1]))
                : const Expanded(child: SizedBox()),
          ],
        ),
      );
      rows.add(const SizedBox(height: 16));
    }
    return Column(children: rows);
  }
}

// ─── COURSE CARD ──────────────────────────────────────────────────────────────

class _CourseCard extends StatefulWidget {
  final CourseItem course;
  const _CourseCard({required this.course});

  @override
  State<_CourseCard> createState() => _CourseCardState();
}

class _CourseCardState extends State<_CourseCard> {
  bool get _inCart =>
      trending.globalCart.items.any((c) => c.id == widget.course.id);

  void _onCartTap(BuildContext context) {
    setState(() {});
    _goToCheckout(context, widget.course);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEDE9F8), width: 1.5),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 3)),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  widget.course.color,
                  widget.course.color == const Color(0xFF22013A)
                      ? const Color(0xFF8E5203)
                      : const Color(0xFF22013A),
                ],
              ),
            ),
            child: Text(
              widget.course.title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                height: 1.3,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _feeRow('Total Fee (Installment):', widget.course.installmentFee),
                const SizedBox(height: 2),
                _subText(widget.course.installmentDollar),
                const SizedBox(height: 10),
                _feeRow('Discounted Fee (Advance):', widget.course.discountedFee),
                const SizedBox(height: 2),
                _subText(widget.course.discountedDollar),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Divider(color: Color(0xFFE0E0E0), height: 1),
                ),
                _infoRow('Course Duration:', widget.course.duration),
                const SizedBox(height: 8),
                _infoRow('🏆 Projects:', widget.course.projects),
                const SizedBox(height: 12),
                const Text(
                  'Technologies Covered:',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF555555),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: widget.course.technologies
                      .map((t) => _TechTag(label: t))
                      .toList(),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => _showApplyDialog(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF22013A),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'Apply Now',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => _viewDetails(context),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF22013A),
                          side: const BorderSide(
                            color: Color(0xFF22013A),
                            width: 2,
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: const Text(
                          'View Details',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Tooltip(
                      message: 'Add to cart & checkout',
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: _inCart
                                ? const Color(0xFF22013A)
                                : const Color(0xFFCCCCCC),
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(6),
                          color: _inCart
                              ? const Color(0xFF22013A)
                              : Colors.white,
                        ),
                        child: IconButton(
                          onPressed: () => _onCartTap(context),
                          icon: Icon(
                            _inCart
                                ? Icons.shopping_cart
                                : Icons.shopping_cart_outlined,
                            color: _inCart
                                ? Colors.white
                                : const Color(0xFF22013A),
                            size: 20,
                          ),
                          padding: const EdgeInsets.all(10),
                          constraints: const BoxConstraints(
                            minWidth: 44,
                            minHeight: 44,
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

  Widget _feeRow(String label, String amount) {
    if (amount.isEmpty) return const SizedBox.shrink();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 5,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF555555),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          amount,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w800,
            color: Color(0xFF1C1D1F),
          ),
        ),
      ],
    );
  }

  Widget _subText(String text) {
    if (text.isEmpty) return const SizedBox.shrink();
    return Align(
      alignment: Alignment.centerRight,
      child: Text(
        text,
        style: const TextStyle(fontSize: 10, color: Color(0xFF8E5203)),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    if (value.isEmpty) return const SizedBox.shrink();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF555555),
            fontWeight: FontWeight.w500,
          ),
        ),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1C1D1F),
            ),
          ),
        ),
      ],
    );
  }

  void _showApplyDialog(BuildContext context) => showDialog(
    context: context,
    barrierDismissible: true,
    builder: (_) => _ApplyDialog(course: widget.course),
  );

  void _viewDetails(BuildContext context) => Navigator.push(
    context,
    MaterialPageRoute(
builder: (_) => CourseDetailScreen(course: widget.course), // ← pass object
  ),
);
}

// ─── TECH TAG ─────────────────────────────────────────────────────────────────

class _TechTag extends StatelessWidget {
  final String label;
  const _TechTag({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF22013A).withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF22013A).withOpacity(0.15)),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: Color(0xFF22013A),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// ─── APPLY DIALOG ─────────────────────────────────────────────────────────────
// ═══════════════════════════════════════════════════════════════════════════════

class _ApplyDialog extends StatefulWidget {
  final CourseItem course;
  const _ApplyDialog({required this.course});
  @override
  State<_ApplyDialog> createState() => _ApplyDialogState();
}

class _ApplyDialogState extends State<_ApplyDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _msgCtrl = TextEditingController();
  bool _loading = false;
  bool _submitted = false;
  String? _submitError;
  static const _purple = Color(0xFF22013A);

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _msgCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _loading = true;
      _submitError = null;
    });
    try {
      await ApiService.post('applications', {
        'name': _nameCtrl.text.trim(),
        'email': _emailCtrl.text.trim(),
        'phone': _phoneCtrl.text.trim(),
        'message': _msgCtrl.text.trim(),
        'programId': widget.course.id,
        'programTitle': widget.course.title,
      });
      if (!mounted) return;
      setState(() {
        _loading = false;
        _submitted = true;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _submitError = e.toString().replaceFirst('Exception: ', '');
      });
    }
  }

  void _closeDialog() => Navigator.of(context).pop();

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: mq.padding.top + 12,
        bottom: 12,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          color: Colors.white,
          child: _submitted
              ? _buildSuccessScreen(mq)
              : _buildFormScreen(widget.course, mq),
        ),
      ),
    );
  }

  Widget _dialogHeader({
    required IconData icon,
    required String title,
    String? subtitle,
  }) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFC8920A), Color(0xFFE4B84A)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.22),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 12.5,
                    ),
                  ),
                ],
              ],
            ),
          ),
          GestureDetector(
            onTap: _closeDialog,
            child: Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.close, color: Colors.white, size: 18),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessScreen(MediaQueryData mq) {
    final firstName = _nameCtrl.text.trim().split(' ').first;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _dialogHeader(
          icon: Icons.check_circle_outline,
          title: 'Application Submitted!',
        ),
        Flexible(
          child: SingleChildScrollView(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              top: 24,
              bottom: mq.viewInsets.bottom + 24,
            ),
            child: Column(
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check_circle,
                    color: Colors.green.shade600,
                    size: 45,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Thank you $firstName!',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1C1D1F),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  'We\'ve received your application for ${widget.course.title}.',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF555555),
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  'Our team will contact you at ${_emailCtrl.text} or ${_phoneCtrl.text} within 24 hours.',
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF666666),
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    onPressed: _closeDialog,
                    child: const Text(
                      'Close',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF888888),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFormScreen(CourseItem c, MediaQueryData mq) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _dialogHeader(
          icon: Icons.assignment_outlined,
          title: 'Apply for a Course',
          subtitle: c.title,
        ),
        Flexible(
          child: SingleChildScrollView(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              top: 18,
              bottom: mq.viewInsets.bottom + 20,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      if (c.installmentFee.isNotEmpty)
                        _SummaryChip(
                          icon: '💰',
                          bold: c.installmentFee,
                          sub: c.installmentDollar,
                        ),
                      if (c.discountedFee.isNotEmpty)
                        _SummaryChip(
                          icon: '🏷️',
                          bold: c.discountedFee,
                          sub: c.discountedDollar,
                        ),
                      if (c.duration.isNotEmpty)
                        _SummaryChip(icon: '⏱️', bold: c.duration, sub: ''),
                    ],
                  ),
                  const SizedBox(height: 22),
                  _Label('Full Name', required: true),
                  const SizedBox(height: 6),
                  _AppField(
                    ctrl: _nameCtrl,
                    hint: 'e.g. Ali Hassan',
                    icon: Icons.person_outline,
                    type: TextInputType.name,
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? 'Full name is required'
                        : null,
                  ),
                  const SizedBox(height: 14),
                  _Label('Email Address', required: true),
                  const SizedBox(height: 6),
                  _AppField(
                    ctrl: _emailCtrl,
                    hint: 'e.g. ali@gmail.com',
                    icon: Icons.email_outlined,
                    type: TextInputType.emailAddress,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty)
                        return 'Email address is required';
                      if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(v.trim())) {
                        return 'Enter a valid email address';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  _Label('Phone Number', required: true),
                  const SizedBox(height: 6),
                  _AppField(
                    ctrl: _phoneCtrl,
                    hint: 'e.g. 0330-9998880',
                    icon: Icons.phone_outlined,
                    type: TextInputType.phone,
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? 'Phone number is required'
                        : null,
                  ),
                  const SizedBox(height: 14),
                  _Label('Program', required: false),
                  const SizedBox(height: 6),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0EBFF),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: _purple.withOpacity(0.2)),
                    ),
                    child: Text(
                      c.title,
                      style: const TextStyle(
                        color: _purple,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  _Label('Message', required: false, optional: true),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _msgCtrl,
                    maxLines: 3,
                    style: const TextStyle(fontSize: 14),
                    decoration: InputDecoration(
                      hintText: 'Any questions or additional information...',
                      hintStyle: const TextStyle(
                        color: Color(0xFFAAAAAA),
                        fontSize: 13,
                      ),
                      filled: true,
                      fillColor: const Color(0xFFFAFAFA),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Color(0xFFDDDDDD)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Color(0xFFDDDDDD)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: _purple,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                  if (_submitError != null) ...[
                    const SizedBox(height: 14),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.red.shade200),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.error_outline,
                            color: Colors.red.shade600,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _submitError!,
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.red.shade700,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF22013A), Color(0xFF5B1FA8)],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ElevatedButton(
                        onPressed: _loading ? null : _submit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: _loading
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2.5,
                                ),
                              )
                            : const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.send_rounded, size: 16),
                                  SizedBox(width: 8),
                                  Text(
                                    'Submit Application',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 0.3,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.lock_outline_rounded,
                        size: 12,
                        color: Colors.grey.shade400,
                      ),
                      const SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          'Your information is safe with us and will only be used for enrollment purposes.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey.shade500,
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
      ],
    );
  }
}

// ─── Small helpers ────────────────────────────────────────────────────────────

class _SummaryChip extends StatelessWidget {
  final String icon, bold, sub;
  const _SummaryChip({
    required this.icon,
    required this.bold,
    required this.sub,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8EC),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFDAA520).withOpacity(0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(icon, style: const TextStyle(fontSize: 12)),
          const SizedBox(width: 5),
          Text(
            bold,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Color(0xFF333333),
            ),
          ),
          if (sub.isNotEmpty) ...[
            const SizedBox(width: 3),
            Text(
              sub,
              style: const TextStyle(fontSize: 10, color: Color(0xFF8E5203)),
            ),
          ],
        ],
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  final bool required;
  final bool optional;
  const _Label(this.text, {required this.required, this.optional = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          text,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: Color(0xFF333333),
          ),
        ),
        if (required)
          const Text(
            ' *',
            style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
          ),
        if (optional)
          const Text(
            ' (optional)',
            style: TextStyle(fontSize: 12, color: Color(0xFF888888)),
          ),
      ],
    );
  }
}

class _AppField extends StatelessWidget {
  final TextEditingController ctrl;
  final String hint;
  final IconData icon;
  final TextInputType type;
  final String? Function(String?)? validator;
  const _AppField({
    required this.ctrl,
    required this.hint,
    required this.icon,
    required this.type,
    this.validator,
  });
  static const _purple = Color(0xFF22013A);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: ctrl,
      keyboardType: type,
      validator: validator,
      style: const TextStyle(fontSize: 14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFFAAAAAA), fontSize: 13),
        prefixIcon: Icon(icon, color: Colors.grey.shade400, size: 20),
        filled: true,
        fillColor: const Color(0xFFFAFAFA),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFDDDDDD)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFDDDDDD)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: _purple, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// ─── COURSE DETAIL SCREEN ─────────────────────────────────────────────────────
// ═══════════════════════════════════════════════════════════════════════════════


// ─── Shared detail-screen widgets ─────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  const _SectionHeader({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 18, color: color),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}

class _SectionCard extends StatelessWidget {
  final Widget child;
  const _SectionCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFEEEEF5)),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: child,
    );
  }
}

class _InfoTile extends StatelessWidget {
  final String emoji, label, value;
  final String? sub;
  final Color accentColor;
  const _InfoTile({
    required this.emoji,
    required this.label,
    required this.value,
    this.sub,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFEEEEF5)),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 16)),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 11,
                    color: accentColor,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.2,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w900,
              color: Color(0xFF1C1D1F),
            ),
          ),
          if (sub != null && sub!.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              sub!,
              style: const TextStyle(fontSize: 10, color: Color(0xFF8E5203)),
            ),
          ],
        ],
      ),
    );
  }
}

class _OutlineSection extends StatefulWidget {
  final CourseOutlineSection section;
  final Color accentColor;
  const _OutlineSection({required this.section, required this.accentColor});

  @override
  State<_OutlineSection> createState() => _OutlineSectionState();
}

class _OutlineSectionState extends State<_OutlineSection> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFEEEEF5)),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => setState(() => _expanded = !_expanded),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: widget.accentColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      widget.section.title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: widget.accentColor,
                      ),
                    ),
                  ),
                  Icon(
                    _expanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    color: widget.accentColor,
                    size: 22,
                  ),
                ],
              ),
            ),
          ),
          if (_expanded) ...[
            const Divider(height: 1, color: Color(0xFFEEEEF5)),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
              child: Column(
                children: widget.section.topics.map((topic) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Container(
                            width: 5,
                            height: 5,
                            decoration: BoxDecoration(
                              color: widget.accentColor.withOpacity(0.5),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            topic,
                            style: const TextStyle(
                              fontSize: 13.5,
                              color: Color(0xFF444444),
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _TechChip extends StatelessWidget {
  final String label;
  final Color accentColor;
  const _TechChip({required this.label, required this.accentColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: accentColor.withOpacity(0.07),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: accentColor.withOpacity(0.2)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: accentColor,
        ),
      ),
    );
  }
}