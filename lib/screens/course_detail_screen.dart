// import 'package:flutter/material.dart';
// import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
// import 'package:itechskill_app/screens/courses_screen.dart';
// import 'package:itechskill_app/services/api_service.dart';
// import 'dart:convert';
// import 'package:http/http.dart' as http;

// const _hPurple    = Color(0xFF22013A);
// const _hPurpleMid = Color(0xFF7C1ABD);
// const _hGold      = Color(0xFF8E5203);
// const _hWhite     = Colors.white;
// const String _apiBase = 'https://itechskill.com/api';

// class CourseDetailScreen extends StatefulWidget {
//   final CourseItem? course;
//   final String? slug;

//   const CourseDetailScreen({this.course, this.slug, super.key})
//       : assert(course != null || slug != null);

//   @override
//   State<CourseDetailScreen> createState() => _CourseDetailScreenState();
// }

// class _CourseDetailScreenState extends State<CourseDetailScreen> {
//   Map<String, dynamic>? _apiData;
//   bool _loading = false;
//   bool _error = false;
//   bool _applyOpen = false;

//   CourseItem? get _course => widget.course;

//   // ── Getters that work for BOTH CourseItem and API data ──────────────────

//   String get _title =>
//       _course?.title ??
//       _apiData?['title'] ??
//       (widget.slug?.split('-').map((w) => w.isEmpty ? '' : w[0].toUpperCase() + w.substring(1)).join(' ') ?? '');

//   String get _installmentFee =>
//       _course?.installmentFee ?? _apiData?['installmentFee'] ?? '';

//   String get _discountedFee =>
//       _course?.discountedFee ?? _apiData?['discountedFee'] ?? '';

//   String get _duration =>
//       _course?.duration ?? _apiData?['duration'] ?? '';

//   String get _projects =>
//       _course?.projects ?? _apiData?['projects'] ?? '';

//   List<String> get _technologies {
//     if (_course != null) return _course!.technologies;
//     final raw = _apiData?['technologies'];
//     if (raw is List) return raw.map((e) => e.toString()).toList();
//     return [];
//   }

//   // ── FAQs from API ────────────────────────────────────────────────────────

//   List<Map<String, String>> get _faqs {
//     final raw = _apiData?['faqs'];
//     if (raw is List) {
//       return raw.map<Map<String, String>>((e) => {
//         'question': e['question']?.toString() ?? '',
//         'answer': e['answer']?.toString() ?? '',
//       }).toList();
//     }
//     return [];
//   }

//   @override
//   void initState() {
//     super.initState();
//     if (widget.course == null && widget.slug != null) {
//       _fetchBySlug();
//     }
//   }

//   Future<void> _fetchBySlug() async {
//     setState(() { _loading = true; _error = false; });
//     try {
//       final url = Uri.parse('$_apiBase/programs/slug/${widget.slug}');
//       final res = await http.get(url);
//       final data = jsonDecode(res.body);
//       if (data['success'] == true && data['data'] != null) {
//         setState(() { _apiData = Map<String, dynamic>.from(data['data']); _loading = false; });
//       } else {
//         setState(() { _error = true; _loading = false; });
//       }
//     } catch (e) {
//       setState(() { _error = true; _loading = false; });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F4F0),
//       appBar: AppBar(
//         backgroundColor: _hPurple,
//         foregroundColor: _hWhite,
//         elevation: 0,
//         title: Text(_title,
//           style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
//       ),
//       body: _buildBody(),
//     );
//   }

//   Widget _buildBody() {
//     if (_loading) {
//       return const Center(child: CircularProgressIndicator(color: _hPurple));
//     }

//     if (_error || (widget.course == null && _apiData == null)) {
//       return const Center(
//         child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
//           Text('😕', style: TextStyle(fontSize: 48)),
//           SizedBox(height: 12),
//           Text('Course Not Found',
//             style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: _hPurple)),
//         ]),
//       );
//     }

//     return Stack(
//       children: [
//         SingleChildScrollView(
//           padding: const EdgeInsets.fromLTRB(16, 24, 16, 120),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [

//               // ── Title ──
//               Text(_title,
//                 style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800,
//                   color: _hPurple, height: 1.25)),
//               const SizedBox(height: 8),

//               // ── Meta chips — works for both CourseItem and API data ──
//               _ApiMetaRow(
//                 installmentFee: _installmentFee,
//                 discountedFee: _discountedFee,
//                 duration: _duration,
//                 projects: _projects,
//               ),
//               const SizedBox(height: 24),

//               // ── Description ──
//               _buildDescription(),
//               const SizedBox(height: 32),

//               // ── Curriculum from CourseItem ──
//               if (_course != null && _course!.outline.isNotEmpty) ...[
//                 _SectionHeader(label: 'Course Curriculum', icon: Icons.list_alt_outlined),
//                 const SizedBox(height: 12),
//                 ..._course!.outline.map((section) => _CurriculumSection(section: section)),
//                 const SizedBox(height: 32),
//               ],

//               // ── Technologies — works for both CourseItem and API data ──
//               if (_technologies.isNotEmpty) ...[
//                 _SectionHeader(label: 'Technologies Covered', icon: Icons.code_outlined),
//                 const SizedBox(height: 12),
//                 Wrap(
//                   spacing: 8, runSpacing: 8,
//                   children: _technologies.map((t) => _TechChip(label: t)).toList(),
//                 ),
//                 const SizedBox(height: 32),
//               ],

//               // ── FAQs (API data only) ──
//               if (_course == null && _faqs.isNotEmpty) ...[
//                 _SectionHeader(label: 'FAQs', icon: Icons.help_outline),
//                 const SizedBox(height: 12),
//                 ..._faqs.map((faq) => _FaqItem(
//                   question: faq['question'] ?? '',
//                   answer: faq['answer'] ?? '',
//                 )),
//                 const SizedBox(height: 32),
//               ],

//               // ── Enrollment CTA — works for both CourseItem and API data ──
//               _ApiEnrollmentCta(
//                 title: _title,
//                 installmentFee: _installmentFee,
//                 discountedFee: _discountedFee,
//                 duration: _duration,
//                 onApply: () => setState(() => _applyOpen = true),
//               ),
//             ],
//           ),
//         ),

//         // ── Enrollment Modal ──
//         if (_applyOpen)
//           _ApiEnrollmentModal(
//             title: _title,
//             onClose: () => setState(() => _applyOpen = false),
//           ),

//         // ── Keep original modal for CourseItem ──
//         if (_applyOpen && _course != null)
//           _EnrollmentModal(
//             course: _course!,
//             onClose: () => setState(() => _applyOpen = false),
//           ),
//       ],
//     );
//   }

//   Widget _buildDescription() {
//     final rawHtml = _course != null
//         ? (_course!.description.isNotEmpty
//             ? _course!.description
//             : _course!.subDescription)
//         : (_apiData?['description'] ??
//            _apiData?['overview'] ??
//            _apiData?['content'] ?? '');

//     final hasContent = rawHtml.trim().isNotEmpty;

//     if (!hasContent) {
//       return const Text('No description available.',
//         style: TextStyle(color: Color(0xFF9CA3AF),
//           fontStyle: FontStyle.italic, fontSize: 16));
//     }

//     if (rawHtml.contains('<') && rawHtml.contains('>')) {
//       return HtmlWidget(rawHtml,
//         textStyle: const TextStyle(fontSize: 17, color: Color(0xFF374151), height: 1.9));
//     }

//     return Text(rawHtml,
//       style: const TextStyle(fontSize: 17, color: Color(0xFF374151), height: 1.9));
//   }
// }

// // ── API-aware Meta Row ─────────────────────────────────────────────────────

// class _ApiMetaRow extends StatelessWidget {
//   final String installmentFee, discountedFee, duration, projects;
//   const _ApiMetaRow({
//     required this.installmentFee,
//     required this.discountedFee,
//     required this.duration,
//     required this.projects,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Wrap(
//       spacing: 8, runSpacing: 6,
//       children: [
//         if (installmentFee.isNotEmpty) _MetaChip(icon: '💰', text: installmentFee),
//         if (discountedFee.isNotEmpty)  _MetaChip(icon: '🏷️', text: discountedFee),
//         if (duration.isNotEmpty)       _MetaChip(icon: '⏱', text: duration),
//         if (projects.isNotEmpty)       _MetaChip(icon: '🏆', text: projects),
//       ],
//     );
//   }
// }

// // ── FAQ Item ───────────────────────────────────────────────────────────────

// class _FaqItem extends StatefulWidget {
//   final String question, answer;
//   const _FaqItem({required this.question, required this.answer});

//   @override
//   State<_FaqItem> createState() => _FaqItemState();
// }

// class _FaqItemState extends State<_FaqItem> {
//   bool _open = false;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 10),
//       decoration: BoxDecoration(
//         color: _hWhite,
//         borderRadius: BorderRadius.circular(10),
//         border: Border.all(color: const Color(0xFFE5E7EB), width: 1.5),
//       ),
//       child: Column(children: [
//         InkWell(
//           onTap: () => setState(() => _open = !_open),
//           borderRadius: BorderRadius.circular(10),
//           child: Container(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//             decoration: BoxDecoration(
//               color: _open ? const Color(0xFFFAF5FF) : _hWhite,
//               borderRadius: _open
//                   ? const BorderRadius.vertical(top: Radius.circular(10))
//                   : BorderRadius.circular(10),
//             ),
//             child: Row(children: [
//               Container(width: 8, height: 8,
//                 decoration: const BoxDecoration(color: _hPurple, shape: BoxShape.circle)),
//               const SizedBox(width: 10),
//               Expanded(child: Text(widget.question,
//                 style: const TextStyle(fontWeight: FontWeight.w700,
//                   color: _hPurple, fontSize: 14))),
//               AnimatedRotation(
//                 turns: _open ? 0.125 : 0,
//                 duration: const Duration(milliseconds: 200),
//                 child: const Text('+',
//                   style: TextStyle(fontSize: 22, color: _hPurpleMid,
//                     fontWeight: FontWeight.w700)),
//               ),
//             ]),
//           ),
//         ),
//         if (_open)
//           Container(
//             width: double.infinity,
//             padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
//             decoration: const BoxDecoration(
//               color: Color(0xFFFAF5FF),
//               borderRadius: BorderRadius.vertical(bottom: Radius.circular(10)),
//             ),
//             child: Text(widget.answer,
//               style: const TextStyle(fontSize: 14,
//                 color: Color(0xFF374151), height: 1.6)),
//           ),
//       ]),
//     );
//   }
// }

// // ── API-aware Enrollment CTA ───────────────────────────────────────────────

// class _ApiEnrollmentCta extends StatelessWidget {
//   final String title, installmentFee, discountedFee, duration;
//   final VoidCallback onApply;
//   const _ApiEnrollmentCta({
//     required this.title,
//     required this.installmentFee,
//     required this.discountedFee,
//     required this.duration,
//     required this.onApply,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(28),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(16),
//         gradient: const LinearGradient(
//           colors: [_hPurple, _hPurpleMid, _hGold],
//           stops: [0.0, 0.55, 1.0],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         boxShadow: [BoxShadow(color: _hPurple.withOpacity(0.25),
//           blurRadius: 32, offset: const Offset(0, 8))],
//       ),
//       child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//         Text('Ready to enroll in $title?',
//           style: const TextStyle(color: _hWhite, fontSize: 20,
//             fontWeight: FontWeight.w800)),
//         const SizedBox(height: 10),
//         if (installmentFee.isNotEmpty)
//           Text('💰 Fee: $installmentFee',
//             style: TextStyle(color: _hWhite.withOpacity(0.85), fontSize: 13)),
//         if (discountedFee.isNotEmpty) ...[
//           const SizedBox(height: 4),
//           Text('🏷️ Advance: $discountedFee',
//             style: TextStyle(color: _hWhite.withOpacity(0.85), fontSize: 13)),
//         ],
//         if (duration.isNotEmpty) ...[
//           const SizedBox(height: 4),
//           Text('⏱ $duration',
//             style: TextStyle(color: _hWhite.withOpacity(0.85), fontSize: 13)),
//         ],
//         const SizedBox(height: 20),
//         SizedBox(
//           width: double.infinity,
//           child: ElevatedButton(
//             onPressed: onApply,
//             style: ElevatedButton.styleFrom(
//               backgroundColor: _hWhite,
//               foregroundColor: _hPurple,
//               padding: const EdgeInsets.symmetric(vertical: 16),
//               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//               elevation: 4,
//             ),
//             child: const Text('Apply Now',
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
//           ),
//         ),
//       ]),
//     );
//   }
// }

// // ── API-aware Enrollment Modal ─────────────────────────────────────────────

// class _ApiEnrollmentModal extends StatefulWidget {
//   final String title;
//   final VoidCallback onClose;
//   const _ApiEnrollmentModal({required this.title, required this.onClose});

//   @override
//   State<_ApiEnrollmentModal> createState() => _ApiEnrollmentModalState();
// }

// class _ApiEnrollmentModalState extends State<_ApiEnrollmentModal> {
//   final _nameCtrl  = TextEditingController();
//   final _emailCtrl = TextEditingController();
//   final _phoneCtrl = TextEditingController();
//   bool _submitting = false;
//   bool _submitted  = false;

//   @override
//   void dispose() {
//     _nameCtrl.dispose(); _emailCtrl.dispose(); _phoneCtrl.dispose();
//     super.dispose();
//   }

//   Future<void> _submit() async {
//     if (_nameCtrl.text.isEmpty || _emailCtrl.text.isEmpty) return;
//     setState(() => _submitting = true);
//     await Future.delayed(const Duration(seconds: 1));
//     setState(() { _submitting = false; _submitted = true; });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: widget.onClose,
//       child: Container(
//         color: Colors.black54,
//         child: Center(
//           child: GestureDetector(
//             onTap: () {},
//             child: Container(
//               margin: const EdgeInsets.symmetric(horizontal: 20),
//               child: SingleChildScrollView(
//                 child: Container(
//                   padding: const EdgeInsets.all(24),
//                   decoration: BoxDecoration(color: _hWhite,
//                     borderRadius: BorderRadius.circular(16)),
//                   child: _submitted ? _successView() : _formView(),
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _formView() {
//     return Column(mainAxisSize: MainAxisSize.min,
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(children: [
//           Expanded(child: Text('Enroll in ${widget.title}',
//             style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800,
//               color: _hPurple))),
//           IconButton(onPressed: widget.onClose,
//             icon: const Icon(Icons.close, color: Colors.grey)),
//         ]),
//         const SizedBox(height: 16),
//         _field('Full Name', _nameCtrl, Icons.person_outline),
//         const SizedBox(height: 12),
//         _field('Email Address', _emailCtrl, Icons.email_outlined,
//           type: TextInputType.emailAddress),
//         const SizedBox(height: 12),
//         _field('Phone Number', _phoneCtrl, Icons.phone_outlined,
//           type: TextInputType.phone),
//         const SizedBox(height: 20),
//         SizedBox(
//           width: double.infinity,
//           child: ElevatedButton(
//             onPressed: _submitting ? null : _submit,
//             style: ElevatedButton.styleFrom(backgroundColor: _hPurple,
//               padding: const EdgeInsets.symmetric(vertical: 14),
//               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
//             child: _submitting
//                 ? const SizedBox(width: 20, height: 20,
//                     child: CircularProgressIndicator(color: _hWhite, strokeWidth: 2))
//                 : const Text('Apply Now',
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800,
//                       color: _hWhite)),
//           ),
//         ),
//       ]);
//   }

//   Widget _successView() {
//     return Column(mainAxisSize: MainAxisSize.min, children: [
//       const Text('🎉', style: TextStyle(fontSize: 48)),
//       const SizedBox(height: 12),
//       const Text('Application Submitted!',
//         style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: _hPurple)),
//       const SizedBox(height: 8),
//       const Text('We will contact you shortly.',
//         style: TextStyle(color: Colors.grey)),
//       const SizedBox(height: 20),
//       ElevatedButton(
//         onPressed: widget.onClose,
//         style: ElevatedButton.styleFrom(backgroundColor: _hPurple,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
//         child: const Text('Close', style: TextStyle(color: _hWhite)),
//       ),
//     ]);
//   }

//   Widget _field(String label, TextEditingController ctrl, IconData icon,
//       {TextInputType type = TextInputType.text}) {
//     return TextField(
//       controller: ctrl, keyboardType: type,
//       decoration: InputDecoration(
//         labelText: label,
//         prefixIcon: Icon(icon, color: _hPurple, size: 20),
//         filled: true, fillColor: const Color(0xFFFAF5FF),
//         border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
//           borderSide: const BorderSide(color: Color(0xFFE5E7EB))),
//         focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
//           borderSide: const BorderSide(color: _hPurpleMid, width: 2)),
//         labelStyle: const TextStyle(color: Colors.grey, fontSize: 14),
//       ),
//     );
//   }
// }

// // ── Original widgets below — UNCHANGED ────────────────────────────────────

// class _MetaRow extends StatelessWidget {
//   final CourseItem course;
//   const _MetaRow({required this.course});

//   @override
//   Widget build(BuildContext context) {
//     return Wrap(
//       spacing: 8, runSpacing: 6,
//       children: [
//         if (course.installmentFee.isNotEmpty)
//           _MetaChip(icon: '💰', text: course.installmentFee),
//         if (course.discountedFee.isNotEmpty)
//           _MetaChip(icon: '🏷️', text: course.discountedFee),
//         if (course.duration.isNotEmpty)
//           _MetaChip(icon: '⏱', text: course.duration),
//         if (course.projects.isNotEmpty)
//           _MetaChip(icon: '🏆', text: course.projects),
//       ],
//     );
//   }
// }

// class _MetaChip extends StatelessWidget {
//   final String icon, text;
//   const _MetaChip({required this.icon, required this.text});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//       decoration: BoxDecoration(
//         color: const Color(0xFFFFF8EC),
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: const Color(0xFFDAA520).withOpacity(0.4)),
//       ),
//       child: Row(mainAxisSize: MainAxisSize.min, children: [
//         Text(icon, style: const TextStyle(fontSize: 12)),
//         const SizedBox(width: 5),
//         Text(text, style: const TextStyle(fontSize: 12,
//           fontWeight: FontWeight.w700, color: Color(0xFF333333))),
//       ]),
//     );
//   }
// }

// class _SectionHeader extends StatelessWidget {
//   final String label;
//   final IconData icon;
//   const _SectionHeader({required this.label, required this.icon});

//   @override
//   Widget build(BuildContext context) {
//     return Row(children: [
//       Container(
//         padding: const EdgeInsets.all(6),
//         decoration: BoxDecoration(
//           color: _hPurple.withOpacity(0.1),
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: Icon(icon, size: 18, color: _hPurple),
//       ),
//       const SizedBox(width: 10),
//       Text(label, style: const TextStyle(fontSize: 18,
//         fontWeight: FontWeight.w800, color: _hPurple)),
//     ]);
//   }
// }

// class _CurriculumSection extends StatefulWidget {
//   final CourseOutlineSection section;
//   const _CurriculumSection({required this.section});

//   @override
//   State<_CurriculumSection> createState() => _CurriculumSectionState();
// }

// class _CurriculumSectionState extends State<_CurriculumSection> {
//   bool _open = false;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 10),
//       decoration: BoxDecoration(
//         color: _hWhite,
//         borderRadius: BorderRadius.circular(10),
//         border: Border.all(color: const Color(0xFFE5E7EB), width: 1.5),
//       ),
//       child: Column(children: [
//         InkWell(
//           onTap: () => setState(() => _open = !_open),
//           borderRadius: BorderRadius.circular(10),
//           child: Container(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//             decoration: BoxDecoration(
//               color: _open ? const Color(0xFFFAF5FF) : _hWhite,
//               borderRadius: _open
//                   ? const BorderRadius.vertical(top: Radius.circular(10))
//                   : BorderRadius.circular(10),
//             ),
//             child: Row(children: [
//               Container(width: 8, height: 8,
//                 decoration: const BoxDecoration(color: _hPurple, shape: BoxShape.circle)),
//               const SizedBox(width: 10),
//               Expanded(child: Text(widget.section.title,
//                 style: const TextStyle(fontWeight: FontWeight.w700,
//                   color: _hPurple, fontSize: 15))),
//               AnimatedRotation(
//                 turns: _open ? 0.125 : 0,
//                 duration: const Duration(milliseconds: 200),
//                 child: const Text('+',
//                   style: TextStyle(fontSize: 22, color: _hPurpleMid,
//                     fontWeight: FontWeight.w700)),
//               ),
//             ]),
//           ),
//         ),
//         if (_open)
//           Container(
//             width: double.infinity,
//             padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
//             decoration: const BoxDecoration(
//               color: Color(0xFFFAF5FF),
//               borderRadius: BorderRadius.vertical(bottom: Radius.circular(10)),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: widget.section.topics.map((topic) => Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 4),
//                 child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
//                   const Padding(
//                     padding: EdgeInsets.only(top: 7),
//                     child: CircleAvatar(radius: 3, backgroundColor: _hPurpleMid),
//                   ),
//                   const SizedBox(width: 10),
//                   Expanded(child: Text(topic,
//                     style: const TextStyle(fontSize: 14,
//                       color: Color(0xFF374151), height: 1.6))),
//                 ]),
//               )).toList(),
//             ),
//           ),
//       ]),
//     );
//   }
// }

// class _TechChip extends StatelessWidget {
//   final String label;
//   const _TechChip({required this.label});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//       decoration: BoxDecoration(
//         color: _hPurple.withOpacity(0.07),
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: _hPurple.withOpacity(0.2)),
//       ),
//       child: Text(label, style: const TextStyle(fontSize: 12,
//         fontWeight: FontWeight.w600, color: _hPurple)),
//     );
//   }
// }

// class _EnrollmentCta extends StatelessWidget {
//   final CourseItem course;
//   final VoidCallback onApply;
//   const _EnrollmentCta({required this.course, required this.onApply});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(28),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(16),
//         gradient: const LinearGradient(
//           colors: [_hPurple, _hPurpleMid, _hGold],
//           stops: [0.0, 0.55, 1.0],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         boxShadow: [BoxShadow(color: _hPurple.withOpacity(0.25),
//           blurRadius: 32, offset: const Offset(0, 8))],
//       ),
//       child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//         Text('Ready to enroll in ${course.title}?',
//           style: const TextStyle(color: _hWhite, fontSize: 20,
//             fontWeight: FontWeight.w800)),
//         const SizedBox(height: 10),
//         if (course.installmentFee.isNotEmpty)
//           Text('💰 Fee: ${course.installmentFee}',
//             style: TextStyle(color: _hWhite.withOpacity(0.85), fontSize: 13)),
//         if (course.discountedFee.isNotEmpty) ...[
//           const SizedBox(height: 4),
//           Text('🏷️ Advance: ${course.discountedFee}',
//             style: TextStyle(color: _hWhite.withOpacity(0.85), fontSize: 13)),
//         ],
//         if (course.duration.isNotEmpty) ...[
//           const SizedBox(height: 4),
//           Text('⏱ ${course.duration}',
//             style: TextStyle(color: _hWhite.withOpacity(0.85), fontSize: 13)),
//         ],
//         const SizedBox(height: 20),
//         SizedBox(
//           width: double.infinity,
//           child: ElevatedButton(
//             onPressed: onApply,
//             style: ElevatedButton.styleFrom(
//               backgroundColor: _hWhite,
//               foregroundColor: _hPurple,
//               padding: const EdgeInsets.symmetric(vertical: 16),
//               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//               elevation: 4,
//             ),
//             child: const Text('Apply Now',
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
//           ),
//         ),
//       ]),
//     );
//   }
// }

// class _EnrollmentModal extends StatefulWidget {
//   final CourseItem course;
//   final VoidCallback onClose;
//   const _EnrollmentModal({required this.course, required this.onClose});

//   @override
//   State<_EnrollmentModal> createState() => _EnrollmentModalState();
// }

// class _EnrollmentModalState extends State<_EnrollmentModal> {
//   final _nameCtrl  = TextEditingController();
//   final _emailCtrl = TextEditingController();
//   final _phoneCtrl = TextEditingController();
//   bool _submitting = false;
//   bool _submitted  = false;

//   @override
//   void dispose() {
//     _nameCtrl.dispose(); _emailCtrl.dispose(); _phoneCtrl.dispose();
//     super.dispose();
//   }

//   Future<void> _submit() async {
//     if (_nameCtrl.text.isEmpty || _emailCtrl.text.isEmpty) return;
//     setState(() => _submitting = true);
//     await Future.delayed(const Duration(seconds: 1));
//     setState(() { _submitting = false; _submitted = true; });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: widget.onClose,
//       child: Container(
//         color: Colors.black54,
//         child: Center(
//           child: GestureDetector(
//             onTap: () {},
//             child: Container(
//               margin: const EdgeInsets.symmetric(horizontal: 20),
//               child: SingleChildScrollView(
//                 child: Container(
//                   padding: const EdgeInsets.all(24),
//                   decoration: BoxDecoration(color: _hWhite,
//                     borderRadius: BorderRadius.circular(16)),
//                   child: _submitted ? _successView() : _formView(),
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _formView() {
//     return Column(mainAxisSize: MainAxisSize.min,
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(children: [
//           Expanded(child: Text('Enroll in ${widget.course.title}',
//             style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800,
//               color: _hPurple))),
//           IconButton(onPressed: widget.onClose,
//             icon: const Icon(Icons.close, color: Colors.grey)),
//         ]),
//         const SizedBox(height: 16),
//         _field('Full Name', _nameCtrl, Icons.person_outline),
//         const SizedBox(height: 12),
//         _field('Email Address', _emailCtrl, Icons.email_outlined,
//           type: TextInputType.emailAddress),
//         const SizedBox(height: 12),
//         _field('Phone Number', _phoneCtrl, Icons.phone_outlined,
//           type: TextInputType.phone),
//         const SizedBox(height: 20),
//         SizedBox(
//           width: double.infinity,
//           child: ElevatedButton(
//             onPressed: _submitting ? null : _submit,
//             style: ElevatedButton.styleFrom(backgroundColor: _hPurple,
//               padding: const EdgeInsets.symmetric(vertical: 14),
//               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
//             child: _submitting
//                 ? const SizedBox(width: 20, height: 20,
//                     child: CircularProgressIndicator(color: _hWhite, strokeWidth: 2))
//                 : const Text('Apply Now',
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800,
//                       color: _hWhite)),
//           ),
//         ),
//       ]);
//   }

//   Widget _successView() {
//     return Column(mainAxisSize: MainAxisSize.min, children: [
//       const Text('🎉', style: TextStyle(fontSize: 48)),
//       const SizedBox(height: 12),
//       const Text('Application Submitted!',
//         style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: _hPurple)),
//       const SizedBox(height: 8),
//       const Text('We will contact you shortly.',
//         style: TextStyle(color: Colors.grey)),
//       const SizedBox(height: 20),
//       ElevatedButton(
//         onPressed: widget.onClose,
//         style: ElevatedButton.styleFrom(backgroundColor: _hPurple,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
//         child: const Text('Close', style: TextStyle(color: _hWhite)),
//       ),
//     ]);
//   }

//   Widget _field(String label, TextEditingController ctrl, IconData icon,
//       {TextInputType type = TextInputType.text}) {
//     return TextField(
//       controller: ctrl, keyboardType: type,
//       decoration: InputDecoration(
//         labelText: label,
//         prefixIcon: Icon(icon, color: _hPurple, size: 20),
//         filled: true, fillColor: const Color(0xFFFAF5FF),
//         border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
//           borderSide: const BorderSide(color: Color(0xFFE5E7EB))),
//         focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
//           borderSide: const BorderSide(color: _hPurpleMid, width: 2)),
//         labelStyle: const TextStyle(color: Colors.grey, fontSize: 14),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:itechskill_app/screens/courses_screen.dart';
import 'package:itechskill_app/services/api_service.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

const _hPurple    = Color(0xFF22013A);
const _hPurpleMid = Color(0xFF7C1ABD);
const _hGold      = Color(0xFF8E5203);
const _hWhite     = Colors.white;
const String _apiBase = 'https://itechskill.com/api';

class CourseDetailScreen extends StatefulWidget {
  final CourseItem? course;
  final String? slug;

  const CourseDetailScreen({this.course, this.slug, super.key})
      : assert(course != null || slug != null);

  @override
  State<CourseDetailScreen> createState() => _CourseDetailScreenState();
}

class _CourseDetailScreenState extends State<CourseDetailScreen> {
  Map<String, dynamic>? _apiData;
  bool _loading = false;
  bool _error = false;
  bool _applyOpen = false;

  CourseItem? get _course => widget.course;

  String get _title =>
      _course?.title ??
      _apiData?['title'] ??
      (widget.slug?.split('-').map((w) => w.isEmpty ? '' : w[0].toUpperCase() + w.substring(1)).join(' ') ?? '');

  String get _installmentFee => _course?.installmentFee ?? _apiData?['installmentFee'] ?? '';
  String get _discountedFee => _course?.discountedFee ?? _apiData?['discountedFee'] ?? '';
  String get _duration => _course?.duration ?? _apiData?['duration'] ?? '';
  String get _projects => _course?.projects ?? _apiData?['projects'] ?? '';

  List<String> get _technologies {
    if (_course != null) return _course!.technologies;
    final raw = _apiData?['technologies'];
    if (raw is List) return raw.map((e) => e.toString()).toList();
    return [];
  }

  List<Map<String, String>> get _faqs {
    final raw = _apiData?['faqs'];
    if (raw is List) {
      return raw.map<Map<String, String>>((e) => {
        'question': e['question']?.toString() ?? '',
        'answer': e['answer']?.toString() ?? '',
      }).toList();
    }
    return [];
  }

  @override
  void initState() {
    super.initState();
    if (widget.course == null && widget.slug != null) {
      _fetchBySlug();
    }
  }

  Future<void> _fetchBySlug() async {
    if (!mounted) return;
    setState(() { _loading = true; _error = false; });
    try {
      final url = Uri.parse('$_apiBase/programs/slug/${widget.slug}');
      final res = await http.get(url);
      print('API response status: ${res.statusCode}');
      print('API response body: ${res.body}'); // Debug

      if (res.statusCode == 304 || res.statusCode == 200) {
        // Even 304 is okay – Flutter will use the cached body if available.
        // But the body may be empty for 304. Force a fresh request by adding a cache buster?
        // For now, try to parse anyway.
      }

      final data = jsonDecode(res.body);
      if (data['success'] == true && data['data'] != null) {
        if (mounted) {
          setState(() {
            _apiData = Map<String, dynamic>.from(data['data']);
            _loading = false;
          });
        }
      } else {
        if (mounted) setState(() { _error = true; _loading = false; });
      }
    } catch (e, stack) {
      print('Error fetching course: $e');
      print(stack);
      if (mounted) setState(() { _error = true; _loading = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F4F0),
      appBar: AppBar(
        backgroundColor: _hPurple,
        foregroundColor: _hWhite,
        elevation: 0,
        title: Text(_title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator(color: _hPurple));
    }

    if (_error || (widget.course == null && _apiData == null)) {
      return Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Text('😕', style: TextStyle(fontSize: 48)),
          const SizedBox(height: 12),
          const Text('Course Not Found',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: _hPurple)),
          if (widget.slug != null) ...[
            const SizedBox(height: 8),
            Text('Slug: ${widget.slug}', style: const TextStyle(fontSize: 13, color: Colors.grey)),
            const SizedBox(height: 4),
            const Text('Check console for details.', style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ]),
      );
    }

    return Stack(
      children: [
        SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(_title, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: _hPurple, height: 1.25)),
              const SizedBox(height: 8),
              _MetaRow(
                installmentFee: _installmentFee,
                discountedFee: _discountedFee,
                duration: _duration,
                projects: _projects,
              ),
              const SizedBox(height: 24),
              _buildDescription(),
              const SizedBox(height: 32),
              if (_course != null && _course!.outline.isNotEmpty) ...[
                _SectionHeader(label: 'Course Curriculum', icon: Icons.list_alt_outlined),
                const SizedBox(height: 12),
                ..._course!.outline.map((section) => _CurriculumSection(section: section)),
                const SizedBox(height: 32),
              ],
              if (_technologies.isNotEmpty) ...[
                _SectionHeader(label: 'Technologies Covered', icon: Icons.code_outlined),
                const SizedBox(height: 12),
                Wrap(spacing: 8, runSpacing: 8, children: _technologies.map((t) => _TechChip(label: t)).toList()),
                const SizedBox(height: 32),
              ],
              if (_course == null && _faqs.isNotEmpty) ...[
                _SectionHeader(label: 'FAQs', icon: Icons.help_outline),
                const SizedBox(height: 12),
                ..._faqs.map((faq) => _FaqItem(question: faq['question'] ?? '', answer: faq['answer'] ?? '')),
                const SizedBox(height: 32),
              ],
              _EnrollmentCta(
                title: _title,
                installmentFee: _installmentFee,
                discountedFee: _discountedFee,
                duration: _duration,
                onApply: () => setState(() => _applyOpen = true),
              ),
            ],
          ),
        ),
        if (_applyOpen)
          _EnrollmentModal(
            courseTitle: _title,
            onClose: () => setState(() => _applyOpen = false),
          ),
      ],
    );
  }

  Widget _buildDescription() {
    final rawHtml = _course != null
        ? (_course!.description.isNotEmpty ? _course!.description : _course!.subDescription)
        : (_apiData?['description'] ?? _apiData?['overview'] ?? _apiData?['content'] ?? '');
    final hasContent = rawHtml.trim().isNotEmpty;
    if (!hasContent) {
      return const Text('No description available.', style: TextStyle(color: Color(0xFF9CA3AF), fontStyle: FontStyle.italic, fontSize: 16));
    }
    if (rawHtml.contains('<') && rawHtml.contains('>')) {
      return HtmlWidget(rawHtml, textStyle: const TextStyle(fontSize: 17, color: Color(0xFF374151), height: 1.9));
    }
    return Text(rawHtml, style: const TextStyle(fontSize: 17, color: Color(0xFF374151), height: 1.9));
  }
}

// ---------- Meta Row ----------
class _MetaRow extends StatelessWidget {
  final String installmentFee, discountedFee, duration, projects;
  const _MetaRow({required this.installmentFee, required this.discountedFee, required this.duration, required this.projects});
  @override
  Widget build(BuildContext context) {
    return Wrap(spacing: 8, runSpacing: 6, children: [
      if (installmentFee.isNotEmpty) _MetaChip(icon: '💰', text: installmentFee),
      if (discountedFee.isNotEmpty) _MetaChip(icon: '🏷️', text: discountedFee),
      if (duration.isNotEmpty) _MetaChip(icon: '⏱', text: duration),
      if (projects.isNotEmpty) _MetaChip(icon: '🏆', text: projects),
    ]);
  }
}

class _MetaChip extends StatelessWidget {
  final String icon, text;
  const _MetaChip({required this.icon, required this.text});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: const Color(0xFFFFF8EC), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFDAA520).withOpacity(0.4))),
      child: Row(mainAxisSize: MainAxisSize.min, children: [Text(icon, style: const TextStyle(fontSize: 12)), const SizedBox(width: 5), Text(text, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF333333)))]),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String label;
  final IconData icon;
  const _SectionHeader({required this.label, required this.icon});
  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Container(padding: const EdgeInsets.all(6), decoration: BoxDecoration(color: _hPurple.withOpacity(0.1), borderRadius: BorderRadius.circular(8)), child: Icon(icon, size: 18, color: _hPurple)),
      const SizedBox(width: 10),
      Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: _hPurple)),
    ]);
  }
}

class _CurriculumSection extends StatefulWidget {
  final CourseOutlineSection section;
  const _CurriculumSection({required this.section});
  @override
  State<_CurriculumSection> createState() => _CurriculumSectionState();
}

class _CurriculumSectionState extends State<_CurriculumSection> {
  bool _open = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(color: _hWhite, borderRadius: BorderRadius.circular(10), border: Border.all(color: const Color(0xFFE5E7EB), width: 1.5)),
      child: Column(children: [
        InkWell(
          onTap: () => setState(() => _open = !_open),
          borderRadius: BorderRadius.circular(10),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(color: _open ? const Color(0xFFFAF5FF) : _hWhite, borderRadius: _open ? const BorderRadius.vertical(top: Radius.circular(10)) : BorderRadius.circular(10)),
            child: Row(children: [
              Container(width: 8, height: 8, decoration: const BoxDecoration(color: _hPurple, shape: BoxShape.circle)),
              const SizedBox(width: 10),
              Expanded(child: Text(widget.section.title, style: const TextStyle(fontWeight: FontWeight.w700, color: _hPurple, fontSize: 15))),
              AnimatedRotation(turns: _open ? 0.125 : 0, duration: const Duration(milliseconds: 200), child: const Text('+', style: TextStyle(fontSize: 22, color: _hPurpleMid, fontWeight: FontWeight.w700))),
            ]),
          ),
        ),
        if (_open)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
            decoration: const BoxDecoration(color: Color(0xFFFAF5FF), borderRadius: BorderRadius.vertical(bottom: Radius.circular(10))),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: widget.section.topics.map((topic) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Padding(padding: EdgeInsets.only(top: 7), child: CircleAvatar(radius: 3, backgroundColor: _hPurpleMid)),
                  const SizedBox(width: 10),
                  Expanded(child: Text(topic, style: const TextStyle(fontSize: 14, color: Color(0xFF374151), height: 1.6))),
                ]),
              )).toList(),
            ),
          ),
      ]),
    );
  }
}

class _TechChip extends StatelessWidget {
  final String label;
  const _TechChip({required this.label});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: _hPurple.withOpacity(0.07), borderRadius: BorderRadius.circular(20), border: Border.all(color: _hPurple.withOpacity(0.2))),
      child: Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: _hPurple)),
    );
  }
}

class _FaqItem extends StatefulWidget {
  final String question, answer;
  const _FaqItem({required this.question, required this.answer});
  @override
  State<_FaqItem> createState() => _FaqItemState();
}

class _FaqItemState extends State<_FaqItem> {
  bool _open = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(color: _hWhite, borderRadius: BorderRadius.circular(10), border: Border.all(color: const Color(0xFFE5E7EB), width: 1.5)),
      child: Column(children: [
        InkWell(
          onTap: () => setState(() => _open = !_open),
          borderRadius: BorderRadius.circular(10),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(color: _open ? const Color(0xFFFAF5FF) : _hWhite, borderRadius: _open ? const BorderRadius.vertical(top: Radius.circular(10)) : BorderRadius.circular(10)),
            child: Row(children: [
              Container(width: 8, height: 8, decoration: const BoxDecoration(color: _hPurple, shape: BoxShape.circle)),
              const SizedBox(width: 10),
              Expanded(child: Text(widget.question, style: const TextStyle(fontWeight: FontWeight.w700, color: _hPurple, fontSize: 14))),
              AnimatedRotation(turns: _open ? 0.125 : 0, duration: const Duration(milliseconds: 200), child: const Text('+', style: TextStyle(fontSize: 22, color: _hPurpleMid, fontWeight: FontWeight.w700))),
            ]),
          ),
        ),
        if (_open)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
            decoration: const BoxDecoration(color: Color(0xFFFAF5FF), borderRadius: BorderRadius.vertical(bottom: Radius.circular(10))),
            child: Text(widget.answer, style: const TextStyle(fontSize: 14, color: Color(0xFF374151), height: 1.6)),
          ),
      ]),
    );
  }
}

class _EnrollmentCta extends StatelessWidget {
  final String title, installmentFee, discountedFee, duration;
  final VoidCallback onApply;
  const _EnrollmentCta({required this.title, required this.installmentFee, required this.discountedFee, required this.duration, required this.onApply});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(colors: [_hPurple, _hPurpleMid, _hGold], stops: [0.0, 0.55, 1.0], begin: Alignment.topLeft, end: Alignment.bottomRight),
        boxShadow: [BoxShadow(color: _hPurple.withOpacity(0.25), blurRadius: 32, offset: const Offset(0, 8))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Ready to enroll in $title?', style: const TextStyle(color: _hWhite, fontSize: 20, fontWeight: FontWeight.w800)),
        const SizedBox(height: 10),
        if (installmentFee.isNotEmpty) Text('💰 Fee: $installmentFee', style: TextStyle(color: _hWhite.withOpacity(0.85), fontSize: 13)),
        if (discountedFee.isNotEmpty) ...[const SizedBox(height: 4), Text('🏷️ Advance: $discountedFee', style: TextStyle(color: _hWhite.withOpacity(0.85), fontSize: 13))],
        if (duration.isNotEmpty) ...[const SizedBox(height: 4), Text('⏱ $duration', style: TextStyle(color: _hWhite.withOpacity(0.85), fontSize: 13))],
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: onApply,
            style: ElevatedButton.styleFrom(backgroundColor: _hWhite, foregroundColor: _hPurple, padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)), elevation: 4),
            child: const Text('Apply Now', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
          ),
        ),
      ]),
    );
  }
}

// ---------- REAL ENROLLMENT MODAL (with HTTP POST) ----------
class _EnrollmentModal extends StatefulWidget {
  final String courseTitle;
  final VoidCallback onClose;
  const _EnrollmentModal({required this.courseTitle, required this.onClose});
  @override
  State<_EnrollmentModal> createState() => _EnrollmentModalState();
}

class _EnrollmentModalState extends State<_EnrollmentModal> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  bool _submitting = false;
  bool _submitted = false;
  String? _errorMsg;

  @override
  void dispose() {
    _nameCtrl.dispose(); _emailCtrl.dispose(); _phoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final name = _nameCtrl.text.trim();
    final email = _emailCtrl.text.trim();
    final phone = _phoneCtrl.text.trim();
    if (name.isEmpty || email.isEmpty) {
      setState(() => _errorMsg = 'Please enter your name and email.');
      return;
    }
    setState(() { _submitting = true; _errorMsg = null; });
    try {
      final url = Uri.parse('$_apiBase/enrollments');
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'name': name, 'email': email, 'phone': phone, 'course': widget.courseTitle}),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        if (mounted) setState(() => _submitted = true);
      } else {
        String errorMessage = 'Submission failed. Please try again.';
        try {
          final errorData = jsonDecode(response.body);
          errorMessage = errorData['message'] ?? errorMessage;
        } catch (_) {}
        throw Exception(errorMessage);
      }
    } catch (e) {
      if (mounted) setState(() { _errorMsg = e.toString().replaceFirst('Exception: ', ''); _submitting = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onClose,
      child: Container(
        color: Colors.black54,
        child: Center(
          child: GestureDetector(
            onTap: () {},
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              child: SingleChildScrollView(
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(color: _hWhite, borderRadius: BorderRadius.circular(16)),
                  child: _submitted ? _successView() : _formView(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _formView() {
    return Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Expanded(child: Text('Enroll in ${widget.courseTitle}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: _hPurple))),
        IconButton(onPressed: widget.onClose, icon: const Icon(Icons.close, color: Colors.grey)),
      ]),
      const SizedBox(height: 16),
      _field('Full Name', _nameCtrl, Icons.person_outline),
      const SizedBox(height: 12),
      _field('Email Address', _emailCtrl, Icons.email_outlined, type: TextInputType.emailAddress),
      const SizedBox(height: 12),
      _field('Phone Number', _phoneCtrl, Icons.phone_outlined, type: TextInputType.phone),
      if (_errorMsg != null) ...[const SizedBox(height: 12), Text(_errorMsg!, style: const TextStyle(color: Colors.red, fontSize: 13))],
      const SizedBox(height: 20),
      SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: _submitting ? null : _submit,
          style: ElevatedButton.styleFrom(backgroundColor: _hPurple, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
          child: _submitting ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: _hWhite, strokeWidth: 2)) : const Text('Apply Now', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: _hWhite)),
        ),
      ),
    ]);
  }

  Widget _successView() {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      const Text('🎉', style: TextStyle(fontSize: 48)),
      const SizedBox(height: 12),
      const Text('Application Submitted!', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: _hPurple)),
      const SizedBox(height: 8),
      const Text('We will contact you shortly.', style: TextStyle(color: Colors.grey)),
      const SizedBox(height: 20),
      ElevatedButton(onPressed: widget.onClose, style: ElevatedButton.styleFrom(backgroundColor: _hPurple, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))), child: const Text('Close', style: TextStyle(color: _hWhite))),
    ]);
  }

  Widget _field(String label, TextEditingController ctrl, IconData icon, {TextInputType type = TextInputType.text}) {
    return TextField(
      controller: ctrl,
      keyboardType: type,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: _hPurple, size: 20),
        filled: true,
        fillColor: const Color(0xFFFAF5FF),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFFE5E7EB))),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: _hPurpleMid, width: 2)),
        labelStyle: const TextStyle(color: Colors.grey, fontSize: 14),
      ),
    );
  }
}