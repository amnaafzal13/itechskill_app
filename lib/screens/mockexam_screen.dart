

// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:itechskill_app/screens/examattempt_screen.dart';
// import '../services/api_service.dart';

// // ─────────────────────────────────────────────
// // DATA MODEL
// // ─────────────────────────────────────────────
// class ExamModel {
//   final String id;
//   final String title;
//   final String description;
//   final int durationMinutes;
//   final int totalMarks;
//   final int passingMarks;

//   const ExamModel({
//     required this.id,
//     required this.title,
//     required this.description,
//     required this.durationMinutes,
//     required this.totalMarks,
//     required this.passingMarks,
//   });

//   factory ExamModel.fromJson(Map<String, dynamic> json) {
//     return ExamModel(
//       id: json['_id']?.toString() ?? '',
//       title: json['title']?.toString() ?? '',
//       description: json['description']?.toString() ?? '',
//       durationMinutes: _parseInt(json['duration'] ?? json['durationMinutes']),
//       totalMarks: _parseInt(json['totalMarks'] ?? json['total_marks']),
//       passingMarks: _parseInt(json['passingMarks'] ?? json['passing_marks']),
//     );
//   }

//   static int _parseInt(dynamic value) {
//     if (value == null) return 0;
//     if (value is int) return value;
//     return int.tryParse(value.toString()) ?? 0;
//   }
// }

// // ─────────────────────────────────────────────
// // ATTEMPT STATUS MODEL (from /api/attempts/status)
// // ─────────────────────────────────────────────
// class AttemptStatus {
//   final bool canAttempt;
//   final bool passed;
//   final bool failed;
//   final int attemptsLeft;
//   final int score;
//   final bool hasCooldown;
//   final int hoursRemaining;
//   final DateTime? nextAttemptTime;

//   const AttemptStatus({
//     required this.canAttempt,
//     required this.passed,
//     required this.failed,
//     required this.attemptsLeft,
//     required this.score,
//     required this.hasCooldown,
//     required this.hoursRemaining,
//     this.nextAttemptTime,
//   });

//   // No attempt yet
//   factory AttemptStatus.initial() => const AttemptStatus(
//         canAttempt: true,
//         passed: false,
//         failed: false,
//         attemptsLeft: 3,
//         score: -1,
//         hasCooldown: false,
//         hoursRemaining: 0,
//       );

//   factory AttemptStatus.fromJson(Map<String, dynamic> json) {
//     final data = json['data'] as Map<String, dynamic>? ?? {};
//     final cooldownInfo = data['cooldownInfo'] as Map<String, dynamic>? ?? {};
//     final nextAttemptTimeStr = cooldownInfo['nextAttemptTime']?.toString();
//     DateTime? nextAttemptTime;
//     if (nextAttemptTimeStr != null) {
//       nextAttemptTime = DateTime.tryParse(nextAttemptTimeStr)?.toLocal();
//     }

//     final passed = data['passed'] as bool? ?? false;
//     final canAttempt = data['canAttempt'] as bool? ?? true;

//     return AttemptStatus(
//       canAttempt: canAttempt,
//       passed: passed,
//       failed: !passed && !canAttempt || (data['attemptsLeft'] != null && !passed && (data['attemptsLeft'] as num).toInt() < 3),
//       attemptsLeft: (data['attemptsLeft'] as num?)?.toInt() ?? 0,
//       score: (data['score'] as num?)?.toInt() ?? -1,
//       hasCooldown: cooldownInfo['hasCooldown'] as bool? ?? false,
//       hoursRemaining: (cooldownInfo['hoursRemaining'] as num?)?.toInt() ?? 0,
//       nextAttemptTime: nextAttemptTime,
//     );
//   }

//   String get statusLabel {
//     if (passed) return 'Passed';
//     if (hasCooldown || !canAttempt) return 'Failed';
//     if (score >= 0) return 'Failed';
//     return 'Pending';
//   }
// }

// // ─────────────────────────────────────────────
// // MOCK EXAMS SCREEN
// // ─────────────────────────────────────────────
// class MockExamsScreen extends StatefulWidget {
//   const MockExamsScreen({super.key});

//   @override
//   State<MockExamsScreen> createState() => _MockExamsScreenState();
// }

// class _MockExamsScreenState extends State<MockExamsScreen> {
//   final TextEditingController _searchController = TextEditingController();
//   String _selectedFilter = 'All Status';
//   String _searchQuery = '';
//   List<ExamModel> _allExams = [];
//   Map<String, AttemptStatus> _statusMap = {};
//   bool _isLoading = true;
//   String? _error;
//   String _userId = '';

//   final List<String> _filterOptions = ['All Status', 'Pending', 'Passed', 'Failed'];

//   @override
//   void initState() {
//     super.initState();
//     _initUserId();
//   }

//   Future<void> _initUserId() async {
//     final userData = await ApiService.getUserData();
//     if (userData != null) {
//       setState(() {
//         _userId = userData['_id']?.toString() ??
//             userData['id']?.toString() ??
//             userData['userId']?.toString() ?? '';
//       });
//       debugPrint('✅ Logged-in userId: $_userId');
//     }
//     _loadExams();
//   }

//   @override
//   void dispose() {
//     _searchController.dispose();
//     super.dispose();
//   }

//   Future<void> _loadExams() async {
//     setState(() { _isLoading = true; _error = null; });

//     try {
//       final dynamic response = await ApiService.get('exams');
//       List<dynamic> examList = [];

//       if (response is List) {
//         examList = response;
//       } else if (response is Map<String, dynamic>) {
//         if (response['exams'] is List) examList = response['exams'];
//         else if (response['data'] is List) examList = response['data'];
//         else examList = [response];
//       }

//       final List<ExamModel> exams = examList
//           .whereType<Map>()
//           .map((json) => ExamModel.fromJson(Map<String, dynamic>.from(json)))
//           .toList();

//       if (!mounted) return;
//       setState(() { _allExams = exams; });

//       await _loadAllStatuses(exams);

//       if (!mounted) return;
//       setState(() { _isLoading = false; });
//       debugPrint('✅ Loaded ${exams.length} exams with statuses');
//     } catch (e) {
//       debugPrint('❌ Error loading exams: $e');
//       if (!mounted) return;
//       setState(() { _error = 'Failed to load exams. Please try again.'; _isLoading = false; });
//     }
//   }

//   Future<void> _loadAllStatuses(List<ExamModel> exams) async {
//     if (_userId.isEmpty) return;
//     final Map<String, AttemptStatus> statusMap = {};

//     await Future.wait(exams.map((exam) async {
//       try {
//         final res = await ApiService.get('attempts/status/$_userId/${exam.id}');
//         if (res is Map<String, dynamic>) {
//           statusMap[exam.id] = AttemptStatus.fromJson(res);
//         } else {
//           statusMap[exam.id] = AttemptStatus.initial();
//         }
//       } catch (_) {
//         statusMap[exam.id] = AttemptStatus.initial();
//       }
//     }));

//     if (!mounted) return;
//     setState(() { _statusMap = statusMap; });
//   }

//   List<ExamModel> get _filteredExams {
//     return _allExams.where((exam) {
//       final status = _statusMap[exam.id]?.statusLabel ?? 'Pending';
//       final matchSearch = exam.title.toLowerCase().contains(_searchQuery.toLowerCase());
//       final matchFilter = _selectedFilter == 'All Status' || status == _selectedFilter;
//       return matchSearch && matchFilter;
//     }).toList();
//   }

//   int get _totalExams => _allExams.length;
//   int get _passed => _statusMap.values.where((s) => s.passed).length;
//   int get _failed => _statusMap.values.where((s) => s.statusLabel == 'Failed').length;
//   int get _pending => _statusMap.values.where((s) => s.statusLabel == 'Pending').length;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF0F2F8),
//       body: RefreshIndicator(
//         onRefresh: _loadExams,
//         child: SingleChildScrollView(
//           physics: const AlwaysScrollableScrollPhysics(),
//           padding: const EdgeInsets.all(12),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Header
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Row(children: [
//                     Text('📋', style: TextStyle(fontSize: 20)),
//                     SizedBox(width: 8),
//                     Text('Mock Exams', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1A1035))),
//                   ]),
//                   GestureDetector(
//                     onTap: _loadExams,
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//                       decoration: BoxDecoration(color: const Color(0xFF3D1A6E), borderRadius: BorderRadius.circular(20)),
//                       child: Row(children: [
//                         Container(width: 6, height: 6, decoration: const BoxDecoration(color: Color(0xFF4CAF50), shape: BoxShape.circle)),
//                         const SizedBox(width: 5),
//                         const Text('Live Data', style: TextStyle(fontSize: 10, color: Colors.white)),
//                       ]),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 4),
//               const Text('Test your knowledge and track your progress. Each exam can be attempted once every 24 hours if failed.', style: TextStyle(fontSize: 11, color: Colors.grey)),
//               const SizedBox(height: 14),

//               // Stats
//               Row(children: [
//                 _StatCard(label: 'Total Exams', value: '$_totalExams', color: const Color(0xFF3D1A6E), bgColor: const Color(0xFFEDE7F6)),
//                 const SizedBox(width: 8),
//                 _StatCard(label: 'Passed', value: '$_passed', color: const Color(0xFF2E7D32), bgColor: const Color(0xFFE8F5E9)),
//                 const SizedBox(width: 8),
//                 _StatCard(label: 'Failed', value: '$_failed', color: const Color(0xFFC62828), bgColor: const Color(0xFFFFEBEE)),
//                 const SizedBox(width: 8),
//                 _StatCard(label: 'Pending', value: '$_pending', color: const Color(0xFFE65100), bgColor: const Color(0xFFFFF3E0)),
//               ]),
//               const SizedBox(height: 14),

//               // Search + Filter
//               Row(children: [
//                 Expanded(
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 10),
//                     decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey.shade200)),
//                     child: Row(children: [
//                       Icon(Icons.search, color: Colors.grey.shade400, size: 17),
//                       const SizedBox(width: 6),
//                       Expanded(
//                         child: TextField(
//                           controller: _searchController,
//                           onChanged: (val) => setState(() => _searchQuery = val),
//                           style: const TextStyle(fontSize: 12),
//                           decoration: InputDecoration(
//                             hintText: 'Search exams...',
//                             hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 12),
//                             border: InputBorder.none, isDense: true,
//                             contentPadding: const EdgeInsets.symmetric(vertical: 10),
//                           ),
//                         ),
//                       ),
//                     ]),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 10),
//                   decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey.shade200)),
//                   child: Row(children: [
//                     const Icon(Icons.filter_alt_outlined, color: Color(0xFF3D1A6E), size: 16),
//                     const SizedBox(width: 4),
//                     DropdownButtonHideUnderline(
//                       child: DropdownButton<String>(
//                         value: _selectedFilter, isDense: true,
//                         style: const TextStyle(fontSize: 12, color: Color(0xFF1A1035), fontWeight: FontWeight.w500),
//                         items: _filterOptions.map((f) => DropdownMenuItem(value: f, child: Text(f, style: const TextStyle(fontSize: 12)))).toList(),
//                         onChanged: (val) => setState(() => _selectedFilter = val!),
//                       ),
//                     ),
//                   ]),
//                 ),
//               ]),
//               const SizedBox(height: 14),

//               // Exam Cards
//               if (_isLoading)
//                 const Center(child: Padding(padding: EdgeInsets.all(40), child: CircularProgressIndicator(color: Color(0xFF3D1A6E))))
//               else if (_error != null)
//                 Center(child: Padding(
//                   padding: const EdgeInsets.all(30),
//                   child: Column(children: [
//                     const Icon(Icons.error_outline, color: Colors.red, size: 48),
//                     const SizedBox(height: 12),
//                     Text(_error!, textAlign: TextAlign.center, style: const TextStyle(color: Colors.red)),
//                     const SizedBox(height: 12),
//                     ElevatedButton(onPressed: _loadExams, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF3D1A6E)), child: const Text('Retry', style: TextStyle(color: Colors.white))),
//                   ]),
//                 ))
//               else if (_filteredExams.isEmpty)
//                 Center(child: Padding(
//                   padding: const EdgeInsets.only(top: 40),
//                   child: Column(children: [
//                     Icon(Icons.search_off_rounded, size: 48, color: Colors.grey.shade400),
//                     const SizedBox(height: 12),
//                     Text('No exams found', style: TextStyle(fontSize: 14, color: Colors.grey.shade500)),
//                   ]),
//                 ))
//               else
//                 // ✅ FIX 1: ValueKey(exam.id) ensures Flutter never reuses
//                 // _ExamCardState from one exam for a different exam card.
//                 // Without this, "Deep Learning" could show "Python's" timer.
//                 ..._filteredExams.map((exam) => _ExamCard(
//                   key: ValueKey(exam.id),
//                   exam: exam,
//                   status: _statusMap[exam.id] ?? AttemptStatus.initial(),
//                   onExamCompleted: _loadExams,
//                   userId: _userId,
//                 )),

//               const SizedBox(height: 16),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────
// // STAT CARD
// // ─────────────────────────────────────────────
// class _StatCard extends StatelessWidget {
//   final String label;
//   final String value;
//   final Color color;
//   final Color bgColor;

//   const _StatCard({required this.label, required this.value, required this.color, required this.bgColor});

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
//         decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(10), border: Border.all(color: color.withOpacity(0.2))),
//         child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//           Text(label, style: TextStyle(fontSize: 8, color: color, fontWeight: FontWeight.w600, letterSpacing: 0.3)),
//           const SizedBox(height: 4),
//           Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
//         ]),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────
// // EXAM CARD — with live status, score, countdown
// // ─────────────────────────────────────────────
// class _ExamCard extends StatefulWidget {
//   final ExamModel exam;
//   final AttemptStatus status;
//   final VoidCallback onExamCompleted;
//   final String userId;

//   const _ExamCard({
//     super.key,
//     required this.exam,
//     required this.status,
//     required this.onExamCompleted,
//     required this.userId,
//   });

//   @override
//   State<_ExamCard> createState() => _ExamCardState();
// }

// class _ExamCardState extends State<_ExamCard> {
//   Timer? _timer;
//   Duration _remaining = Duration.zero;

//   @override
//   void initState() {
//     super.initState();
//     _startCountdown();
//   }

//   // ✅ FIX 2: When parent rebuilds with new status after _loadExams(),
//   // restart the countdown so each card shows its own correct timer.
//   @override
//   void didUpdateWidget(_ExamCard oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     if (oldWidget.status.nextAttemptTime != widget.status.nextAttemptTime ||
//         oldWidget.status.hasCooldown != widget.status.hasCooldown) {
//       _timer?.cancel();
//       _remaining = Duration.zero;
//       _startCountdown();
//     }
//   }

//   void _startCountdown() {
//     final nextTime = widget.status.nextAttemptTime;
//     if (nextTime == null || !widget.status.hasCooldown) return;

//     final now = DateTime.now();
//     if (nextTime.isAfter(now)) {
//       _remaining = nextTime.difference(now);
//       _timer = Timer.periodic(const Duration(seconds: 1), (_) {
//         final r = nextTime.difference(DateTime.now());
//         if (!mounted) return;
//         setState(() { _remaining = r.isNegative ? Duration.zero : r; });
//         if (_remaining == Duration.zero) {
//           _timer?.cancel();
//           widget.onExamCompleted();
//         }
//       });
//     }
//   }

//   @override
//   void dispose() {
//     _timer?.cancel();
//     super.dispose();
//   }

//   String get _countdownText {
//     final h = _remaining.inHours.toString().padLeft(2, '0');
//     final m = (_remaining.inMinutes % 60).toString().padLeft(2, '0');
//     final s = (_remaining.inSeconds % 60).toString().padLeft(2, '0');
//     return '$h:$m:$s';
//   }

//   Color get _statusColor {
//     switch (widget.status.statusLabel) {
//       case 'Passed': return const Color(0xFF2E7D32);
//       case 'Failed': return const Color(0xFFC62828);
//       default: return const Color(0xFFE65100);
//     }
//   }

//   Color get _statusBgColor {
//     switch (widget.status.statusLabel) {
//       case 'Passed': return const Color(0xFFE8F5E9);
//       case 'Failed': return const Color(0xFFFFEBEE);
//       default: return const Color(0xFFFFF3E0);
//     }
//   }

//   bool get _isDisabled => widget.status.passed || widget.status.hasCooldown;

//   String get _buttonLabel {
//     if (widget.status.passed) return '✅ Already Passed';
//     if (widget.status.hasCooldown) return '⏳ Wait $_countdownText';
//     if (widget.status.statusLabel == 'Failed') return '🔄 Retry Exam';
//     return 'Start Exam';
//   }

//   Color get _buttonColor {
//     if (_isDisabled) return Colors.grey.shade300;
//     if (widget.status.statusLabel == 'Failed') return const Color(0xFFE65100);
//     return const Color(0xFF3D1A6E);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final status = widget.status;
//     final exam = widget.exam;
//     final hasScore = status.score >= 0;

//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8, offset: const Offset(0, 3))],
//       ),
//       child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//         Padding(
//           padding: const EdgeInsets.all(14),
//           child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

//             // Title + Status Badge
//             Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
//               Expanded(child: Text(exam.title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF1A1035)))),
//               const SizedBox(width: 8),
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//                 decoration: BoxDecoration(color: _statusBgColor, borderRadius: BorderRadius.circular(20), border: Border.all(color: _statusColor.withOpacity(0.3))),
//                 child: Text(status.statusLabel, style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: _statusColor)),
//               ),
//             ]),
//             const SizedBox(height: 10),

//             // Description
//             Text(exam.description, style: const TextStyle(fontSize: 11, color: Colors.grey, height: 1.5)),
//             const SizedBox(height: 14),

//             // Info Box
//             Container(
//               padding: const EdgeInsets.all(12),
//               decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(10)),
//               child: Row(children: [
//                 Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//                   const Text('Duration', style: TextStyle(fontSize: 10, color: Colors.grey)),
//                   const SizedBox(height: 4),
//                   Text('${exam.durationMinutes} min', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF1A1035))),
//                 ])),
//                 Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//                   const Text('Total Marks', style: TextStyle(fontSize: 10, color: Colors.grey)),
//                   const SizedBox(height: 4),
//                   Text('${exam.totalMarks}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF1A1035))),
//                 ])),
//                 Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//                   const Text('Passing Marks', style: TextStyle(fontSize: 10, color: Colors.grey)),
//                   const SizedBox(height: 4),
//                   Text('${exam.passingMarks}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF1A1035))),
//                 ])),
//                 Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//                   const Text('Your Score', style: TextStyle(fontSize: 10, color: Colors.grey)),
//                   const SizedBox(height: 4),
//                   Text(
//                     hasScore ? '${status.score} / ${exam.totalMarks}' : '- / ${exam.totalMarks}',
//                     style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold,
//                       color: hasScore
//                           ? (status.passed ? const Color(0xFF2E7D32) : const Color(0xFFC62828))
//                           : const Color(0xFFD4A017),
//                     ),
//                   ),
//                 ])),
//               ]),
//             ),

//             // Cooldown bar
//             if (status.hasCooldown && _remaining > Duration.zero) ...[
//               const SizedBox(height: 10),
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFFFFF3E0),
//                   borderRadius: BorderRadius.circular(8),
//                   border: Border.all(color: const Color(0xFFE65100).withOpacity(0.3)),
//                 ),
//                 child: Row(children: [
//                   const Icon(Icons.timer_outlined, color: Color(0xFFE65100), size: 14),
//                   const SizedBox(width: 6),
//                   Text(
//                     'Next attempt available after $_countdownText',
//                     style: const TextStyle(fontSize: 11, color: Color(0xFFE65100), fontWeight: FontWeight.w600),
//                   ),
//                 ]),
//               ),
//             ],

//             // Score message if failed
//             if (status.statusLabel == 'Failed' && hasScore && !status.hasCooldown) ...[
//               const SizedBox(height: 10),
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFFFFEBEE),
//                   borderRadius: BorderRadius.circular(8),
//                   border: Border.all(color: const Color(0xFFC62828).withOpacity(0.2)),
//                 ),
//                 child: Row(children: [
//                   const Icon(Icons.cancel_outlined, color: Color(0xFFC62828), size: 14),
//                   const SizedBox(width: 6),
//                   Text(
//                     'You scored ${status.score}/${exam.totalMarks}. Need ${exam.passingMarks} to pass.',
//                     style: const TextStyle(fontSize: 11, color: Color(0xFFC62828), fontWeight: FontWeight.w500),
//                   ),
//                 ]),
//               ),
//             ],

//             // Passed message
//             if (status.passed) ...[
//               const SizedBox(height: 10),
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFFE8F5E9),
//                   borderRadius: BorderRadius.circular(8),
//                   border: Border.all(color: const Color(0xFF2E7D32).withOpacity(0.2)),
//                 ),
//                 child: Row(children: [
//                   const Icon(Icons.check_circle_outline, color: Color(0xFF2E7D32), size: 14),
//                   const SizedBox(width: 6),
//                   Text(
//                     'You scored ${status.score}/${exam.totalMarks}. Congratulations!',
//                     style: const TextStyle(fontSize: 11, color: Color(0xFF2E7D32), fontWeight: FontWeight.w500),
//                   ),
//                 ]),
//               ),
//             ],
//           ]),
//         ),

//         // Button
//         Padding(
//           padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
//           child: SizedBox(
//             width: double.infinity,
//             child: ElevatedButton(
//               onPressed: _isDisabled ? null : () async {
//                 final result = await Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (_) => ExamAttemptScreen(
//                     examId: exam.id,
//                     examTitle: exam.title,
//                     durationMinutes: exam.durationMinutes,
//                     totalMarks: exam.totalMarks,
//                     passingMarks: exam.passingMarks,
//                     userId: widget.userId,
//                   )));
//                 if (mounted) {
//                   widget.onExamCompleted();
//                   if (result == true) {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(
//                         content: Text('${exam.title} completed!'),
//                         backgroundColor: widget.status.passed ? Colors.green : Colors.orange,
//                         duration: const Duration(seconds: 2),
//                       ),
//                     );
//                   }
//                 }
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: _buttonColor,
//                 padding: const EdgeInsets.symmetric(vertical: 13),
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                 elevation: _isDisabled ? 0 : 2,
//               ),
//               child: Text(
//                 _buttonLabel,
//                 style: TextStyle(
//                   color: _isDisabled ? Colors.grey.shade600 : Colors.white,
//                   fontSize: 14,
//                   fontWeight: FontWeight.bold,
//                   letterSpacing: 0.5,
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ]),
//     );
//   }
// }


// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:itechskill_app/screens/examattempt_screen.dart';
// import '../services/api_service.dart';

// // ─────────────────────────────────────────────
// // DATA MODEL
// // ─────────────────────────────────────────────
// class ExamModel {
//   final String id;
//   final String title;
//   final String description;
//   final int durationMinutes;
//   final int totalMarks;
//   final int passingMarks;

//   const ExamModel({
//     required this.id,
//     required this.title,
//     required this.description,
//     required this.durationMinutes,
//     required this.totalMarks,
//     required this.passingMarks,
//   });

//   factory ExamModel.fromJson(Map<String, dynamic> json) {
//     return ExamModel(
//       id: json['_id']?.toString() ?? '',
//       title: json['title']?.toString() ?? '',
//       description: json['description']?.toString() ?? '',
//       durationMinutes: _parseInt(json['duration'] ?? json['durationMinutes']),
//       totalMarks: _parseInt(json['totalMarks'] ?? json['total_marks']),
//       passingMarks: _parseInt(json['passingMarks'] ?? json['passing_marks']),
//     );
//   }

//   static int _parseInt(dynamic value) {
//     if (value == null) return 0;
//     if (value is int) return value;
//     return int.tryParse(value.toString()) ?? 0;
//   }
// }

// // ─────────────────────────────────────────────
// // ATTEMPT STATUS MODEL
// // ─────────────────────────────────────────────
// class AttemptStatus {
//   final bool canAttempt;
//   final bool passed;
//   final bool failed;
//   final int attemptsLeft;
//   final int score;
//   final bool hasCooldown;
//   final int hoursRemaining;
//   final DateTime? nextAttemptTime;
//   // NEW: track if all 3 attempts exhausted (permanent 24h block)
//   final bool allAttemptsExhausted;

//   const AttemptStatus({
//     required this.canAttempt,
//     required this.passed,
//     required this.failed,
//     required this.attemptsLeft,
//     required this.score,
//     required this.hasCooldown,
//     required this.hoursRemaining,
//     this.nextAttemptTime,
//     this.allAttemptsExhausted = false,
//   });

//   factory AttemptStatus.initial() => const AttemptStatus(
//         canAttempt: true,
//         passed: false,
//         failed: false,
//         attemptsLeft: 3,
//         score: -1,
//         hasCooldown: false,
//         hoursRemaining: 0,
//         allAttemptsExhausted: false,
//       );
// factory AttemptStatus.fromJson(Map<String, dynamic> json) {
//   final data = json['data'] as Map<String, dynamic>? ?? {};
//   final cooldownInfo = data['cooldownInfo'] as Map<String, dynamic>? ?? {};

//   final nextAttemptTimeStr = cooldownInfo['nextAttemptTime']?.toString();
//   DateTime? nextAttemptTime;
//   if (nextAttemptTimeStr != null) {
//     nextAttemptTime = DateTime.tryParse(nextAttemptTimeStr)?.toLocal();
//   }

//   final passed = data['passed'] as bool? ?? false;
//   final canAttempt = data['canAttempt'] as bool? ?? true;
//   final attemptsLeft = (data['attemptsLeft'] as num?)?.toInt() ?? 0;
//   final hasCooldown = cooldownInfo['hasCooldown'] as bool? ?? false;

//   // ✅ All 3 used = attemptsLeft==0 AND not passed AND canAttempt==false
//   // hasCooldown may be false on the server even when locked,
//   // so we check BOTH hasCooldown OR !canAttempt to be safe
//   final allAttemptsExhausted =
//       !passed && attemptsLeft == 0 && (!canAttempt || hasCooldown);

//   return AttemptStatus(
//     canAttempt: canAttempt,
//     passed: passed,
//     failed: !passed && (attemptsLeft < 3 || !canAttempt),
//     attemptsLeft: attemptsLeft,
//     score: (data['score'] as num?)?.toInt() ?? -1,
//     // ✅ Force hasCooldown=true when all attempts exhausted
//     // so the timer always shows regardless of server flag
//     hasCooldown: hasCooldown || allAttemptsExhausted,
//     hoursRemaining: (cooldownInfo['hoursRemaining'] as num?)?.toInt() ?? 0,
//     nextAttemptTime: nextAttemptTime,
//     allAttemptsExhausted: allAttemptsExhausted,
//   );
// }
//  String get statusLabel {
//   if (passed) return 'Passed';
//   // ✅ Both "no attempts + cooldown" and "has cooldown" = Failed
//   if (allAttemptsExhausted || hasCooldown || !canAttempt) return 'Failed';
//   if (score >= 0) return 'Failed';
//   return 'Pending';
// }
// }

// // ─────────────────────────────────────────────
// // MOCK EXAMS SCREEN
// // ─────────────────────────────────────────────
// class MockExamsScreen extends StatefulWidget {
//   const MockExamsScreen({super.key});

//   @override
//   State<MockExamsScreen> createState() => _MockExamsScreenState();
// }

// class _MockExamsScreenState extends State<MockExamsScreen> {
//   final TextEditingController _searchController = TextEditingController();
//   String _selectedFilter = 'All Status';
//   String _searchQuery = '';
//   List<ExamModel> _allExams = [];
//   Map<String, AttemptStatus> _statusMap = {};
//   bool _isLoading = true;
//   String? _error;
//   String _userId = '';

//   final List<String> _filterOptions = [
//     'All Status',
//     'Pending',
//     'Passed',
//     'Failed'
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _initUserId();
//   }

//   Future<void> _initUserId() async {
//     final userData = await ApiService.getUserData();
//     if (userData != null) {
//       setState(() {
//         _userId = userData['_id']?.toString() ??
//             userData['id']?.toString() ??
//             userData['userId']?.toString() ??
//             '';
//       });
//       debugPrint('✅ Logged-in userId: $_userId');
//     }
//     _loadExams();
//   }

//   @override
//   void dispose() {
//     _searchController.dispose();
//     super.dispose();
//   }
// Future<void> _loadExams() async {
//   setState(() { _isLoading = true; _error = null; });

//   try {
//     final dynamic response = await ApiService.get('exams');

//     List<dynamic> examList = [];
//     if (response is List) {
//       examList = response;
//     } else if (response is Map<String, dynamic>) {
//       if (response['exams'] is List) {
//         examList = response['exams'];
//       } else if (response['data'] is List) {
//         examList = response['data'];
//       }
//     }

//     // Deduplicate by _id
//     final seen = <String>{};
//     examList = examList.where((e) {
//       final id = (e as Map)['_id']?.toString() ?? '';
//       if (id.isEmpty || seen.contains(id)) return false;
//       seen.add(id);
//       return true;
//     }).toList();

//     // ✅ Get user email for access check
//     final userData = await ApiService.getUserData();
//     final userEmail = userData?['email']?.toString() ?? '';
//     debugPrint('👤 userEmail: $userEmail');

//     // ✅ Filter by access — same as web frontend
//     final List<dynamic> accessibleExams = [];
//     for (final examData in examList) {
//       final exam = examData as Map;
//       final examId = exam['_id']?.toString() ?? '';
//       final accessType = exam['accessType']?.toString() ?? '';

//       // Public exams — always show
//       if (accessType.isEmpty || accessType == 'public') {
//         accessibleExams.add(examData);
//         debugPrint('✅ Public exam: ${exam['title']}');
//         continue;
//       }

//       // Restricted — call check-access API
//       if (accessType == 'restricted') {
//         try {
//           final timestamp = DateTime.now().millisecondsSinceEpoch;
//           final res = await ApiService.get(
//             'exams/$examId/check-access?email=$userEmail&t=$timestamp'
//           );
//           debugPrint('🔍 check-access [${exam['title']}]: $res');

//           final hasAccess = res is Map<String, dynamic>
//               ? (res['hasAccess'] as bool? ?? false)
//               : false;

//           debugPrint('🔍 hasAccess: $hasAccess');

//           if (hasAccess) {
//             accessibleExams.add(examData);
//             debugPrint('✅ Access granted: ${exam['title']}');
//           } else {
//             debugPrint('🚫 No access: ${exam['title']}');
//           }
//         } catch (e) {
//           debugPrint('⚠️ Access check failed for ${exam['title']}: $e');
//         }
//       }
//     }

//     debugPrint('📋 Accessible exams: ${accessibleExams.length}');

//     final List<ExamModel> exams = accessibleExams
//         .whereType<Map>()
//         .map((json) => ExamModel.fromJson(Map<String, dynamic>.from(json)))
//         .toList();

//     if (!mounted) return;
//     setState(() { _allExams = exams; });

//     await _loadAllStatuses(exams);

//     if (!mounted) return;
//     setState(() { _isLoading = false; });

//   } catch (e) {
//     debugPrint('❌ Error loading exams: $e');
//     if (!mounted) return;
//     setState(() {
//       _error = 'Failed to load exams. Please try again.';
//       _isLoading = false;
//     });
//   }
// }

//   Future<void> _loadAllStatuses(List<ExamModel> exams) async {
//     if (_userId.isEmpty) return;
//     final Map<String, AttemptStatus> statusMap = {};

//     await Future.wait(exams.map((exam) async {
//       try {
//         final res = await ApiService.get(
//             'attempts/status/$_userId/${exam.id}');
//         if (res is Map<String, dynamic>) {
//           statusMap[exam.id] = AttemptStatus.fromJson(res);
//         } else {
//           statusMap[exam.id] = AttemptStatus.initial();
//         }
//       } catch (_) {
//         statusMap[exam.id] = AttemptStatus.initial();
//       }
//     }));

//     if (!mounted) return;
//     setState(() {
//       _statusMap = statusMap;
//     });
//   }

//   List<ExamModel> get _filteredExams {
//     return _allExams.where((exam) {
//       final status = _statusMap[exam.id]?.statusLabel ?? 'Pending';
//       final matchSearch = exam.title
//           .toLowerCase()
//           .contains(_searchQuery.toLowerCase());
//       final matchFilter =
//           _selectedFilter == 'All Status' || status == _selectedFilter;
//       return matchSearch && matchFilter;
//     }).toList();
//   }

//   int get _totalExams => _allExams.length;
//   int get _passed =>
//       _statusMap.values.where((s) => s.passed).length;
//   int get _failed =>
//       _statusMap.values
//           .where((s) => s.statusLabel == 'Failed')
//           .length;
//   int get _pending =>
//       _statusMap.values
//           .where((s) => s.statusLabel == 'Pending')
//           .length;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF0F2F8),
//       body: RefreshIndicator(
//         onRefresh: _loadExams,
//         child: SingleChildScrollView(
//           physics: const AlwaysScrollableScrollPhysics(),
//           padding: const EdgeInsets.all(12),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Header
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Row(children: [
//                     Text('📋',
//                         style: TextStyle(fontSize: 20)),
//                     SizedBox(width: 8),
//                     Text('Mock Exams',
//                         style: TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                             color: Color(0xFF1A1035))),
//                   ]),
//                   GestureDetector(
//                     onTap: _loadExams,
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 10, vertical: 5),
//                       decoration: BoxDecoration(
//                           color: const Color(0xFF3D1A6E),
//                           borderRadius: BorderRadius.circular(20)),
//                       child: Row(children: [
//                         Container(
//                             width: 6,
//                             height: 6,
//                             decoration: const BoxDecoration(
//                                 color: Color(0xFF4CAF50),
//                                 shape: BoxShape.circle)),
//                         const SizedBox(width: 5),
//                         const Text('Live Data',
//                             style: TextStyle(
//                                 fontSize: 10, color: Colors.white)),
//                       ]),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 4),
//               const Text(
//                 'Test your knowledge and track your progress. Each exam can be attempted up to 3 times. After 3 failed attempts, a 24-hour cooldown applies.',
//                 style: TextStyle(fontSize: 11, color: Colors.grey),
//               ),
//               const SizedBox(height: 14),

//               // Stats
//               Row(children: [
//                 _StatCard(
//                     label: 'Total Exams',
//                     value: '$_totalExams',
//                     color: const Color(0xFF3D1A6E),
//                     bgColor: const Color(0xFFEDE7F6)),
//                 const SizedBox(width: 8),
//                 _StatCard(
//                     label: 'Passed',
//                     value: '$_passed',
//                     color: const Color(0xFF2E7D32),
//                     bgColor: const Color(0xFFE8F5E9)),
//                 const SizedBox(width: 8),
//                 _StatCard(
//                     label: 'Failed',
//                     value: '$_failed',
//                     color: const Color(0xFFC62828),
//                     bgColor: const Color(0xFFFFEBEE)),
//                 const SizedBox(width: 8),
//                 _StatCard(
//                     label: 'Pending',
//                     value: '$_pending',
//                     color: const Color(0xFFE65100),
//                     bgColor: const Color(0xFFFFF3E0)),
//               ]),
//               const SizedBox(height: 14),

//               // Search + Filter
//               Row(children: [
//                 Expanded(
//                   child: Container(
//                     padding:
//                         const EdgeInsets.symmetric(horizontal: 10),
//                     decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(10),
//                         border: Border.all(
//                             color: Colors.grey.shade200)),
//                     child: Row(children: [
//                       Icon(Icons.search,
//                           color: Colors.grey.shade400, size: 17),
//                       const SizedBox(width: 6),
//                       Expanded(
//                         child: TextField(
//                           controller: _searchController,
//                           onChanged: (val) =>
//                               setState(() => _searchQuery = val),
//                           style: const TextStyle(fontSize: 12),
//                           decoration: InputDecoration(
//                             hintText: 'Search exams...',
//                             hintStyle: TextStyle(
//                                 color: Colors.grey.shade400,
//                                 fontSize: 12),
//                             border: InputBorder.none,
//                             isDense: true,
//                             contentPadding:
//                                 const EdgeInsets.symmetric(
//                                     vertical: 10),
//                           ),
//                         ),
//                       ),
//                     ]),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Container(
//                   padding:
//                       const EdgeInsets.symmetric(horizontal: 10),
//                   decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(10),
//                       border: Border.all(
//                           color: Colors.grey.shade200)),
//                   child: Row(children: [
//                     const Icon(Icons.filter_alt_outlined,
//                         color: Color(0xFF3D1A6E), size: 16),
//                     const SizedBox(width: 4),
//                     DropdownButtonHideUnderline(
//                       child: DropdownButton<String>(
//                         value: _selectedFilter,
//                         isDense: true,
//                         style: const TextStyle(
//                             fontSize: 12,
//                             color: Color(0xFF1A1035),
//                             fontWeight: FontWeight.w500),
//                         items: _filterOptions
//                             .map((f) => DropdownMenuItem(
//                                 value: f,
//                                 child: Text(f,
//                                     style: const TextStyle(
//                                         fontSize: 12))))
//                             .toList(),
//                         onChanged: (val) =>
//                             setState(() => _selectedFilter = val!),
//                       ),
//                     ),
//                   ]),
//                 ),
//               ]),
//               const SizedBox(height: 14),

//               // Exam Cards
//               if (_isLoading)
//                 const Center(
//                     child: Padding(
//                         padding: EdgeInsets.all(40),
//                         child: CircularProgressIndicator(
//                             color: Color(0xFF3D1A6E))))
//               else if (_error != null)
//                 Center(
//                     child: Padding(
//                   padding: const EdgeInsets.all(30),
//                   child: Column(children: [
//                     const Icon(Icons.error_outline,
//                         color: Colors.red, size: 48),
//                     const SizedBox(height: 12),
//                     Text(_error!,
//                         textAlign: TextAlign.center,
//                         style: const TextStyle(color: Colors.red)),
//                     const SizedBox(height: 12),
//                     ElevatedButton(
//                         onPressed: _loadExams,
//                         style: ElevatedButton.styleFrom(
//                             backgroundColor:
//                                 const Color(0xFF3D1A6E)),
//                         child: const Text('Retry',
//                             style:
//                                 TextStyle(color: Colors.white))),
//                   ]),
//                 ))
//               else if (_filteredExams.isEmpty)
//                 Center(
//                     child: Padding(
//                   padding: const EdgeInsets.only(top: 40),
//                   child: Column(children: [
//                     Icon(Icons.search_off_rounded,
//                         size: 48, color: Colors.grey.shade400),
//                     const SizedBox(height: 12),
//                     Text('No exams found',
//                         style: TextStyle(
//                             fontSize: 14,
//                             color: Colors.grey.shade500)),
//                   ]),
//                 ))
//               else
//                 ..._filteredExams.map((exam) => _ExamCard(
//                       key: ValueKey(exam.id),
//                       exam: exam,
//                       status: _statusMap[exam.id] ??
//                           AttemptStatus.initial(),
//                       onExamCompleted: _loadExams,
//                       userId: _userId,
//                     )),

//               const SizedBox(height: 16),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────
// // STAT CARD
// // ─────────────────────────────────────────────
// class _StatCard extends StatelessWidget {
//   final String label;
//   final String value;
//   final Color color;
//   final Color bgColor;

//   const _StatCard(
//       {required this.label,
//       required this.value,
//       required this.color,
//       required this.bgColor});

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: Container(
//         padding:
//             const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
//         decoration: BoxDecoration(
//             color: bgColor,
//             borderRadius: BorderRadius.circular(10),
//             border:
//                 Border.all(color: color.withOpacity(0.2))),
//         child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(label,
//                   style: TextStyle(
//                       fontSize: 8,
//                       color: color,
//                       fontWeight: FontWeight.w600,
//                       letterSpacing: 0.3)),
//               const SizedBox(height: 4),
//               Text(value,
//                   style: TextStyle(
//                       fontSize: 22,
//                       fontWeight: FontWeight.bold,
//                       color: color)),
//             ]),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────
// // EXAM CARD
// // ─────────────────────────────────────────────
// class _ExamCard extends StatefulWidget {
//   final ExamModel exam;
//   final AttemptStatus status;

// final Future<void> Function() onExamCompleted;
//   final String userId;

//   const _ExamCard({
//     super.key,
//     required this.exam,
//     required this.status,
//     required this.onExamCompleted,
//     required this.userId,
//   });

//   @override
//   State<_ExamCard> createState() => _ExamCardState();
// }

// class _ExamCardState extends State<_ExamCard> {
//   Timer? _timer;
//   Duration _remaining = Duration.zero;

//   @override
//   void initState() {
//     super.initState();
//     _startCountdown();
//   }

//   @override
//   void didUpdateWidget(_ExamCard oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     if (oldWidget.status.nextAttemptTime !=
//             widget.status.nextAttemptTime ||
//         oldWidget.status.hasCooldown != widget.status.hasCooldown) {
//       _timer?.cancel();
//       _remaining = Duration.zero;
//       _startCountdown();
//     }
//   }

//   void _startCountdown() {
//     final nextTime = widget.status.nextAttemptTime;
//     if (nextTime == null || !widget.status.hasCooldown) return;

//     final now = DateTime.now();
//     if (nextTime.isAfter(now)) {
//       _remaining = nextTime.difference(now);
//       _timer =
//           Timer.periodic(const Duration(seconds: 1), (_) {
//         final r = nextTime.difference(DateTime.now());
//         if (!mounted) return;
//         setState(() {
//           _remaining = r.isNegative ? Duration.zero : r;
//         });
//         if (_remaining == Duration.zero) {
//           _timer?.cancel();
//           widget.onExamCompleted();
//         }
//       });
//     }
//   }

//   @override
//   void dispose() {
//     _timer?.cancel();
//     super.dispose();
//   }

//   String get _countdownText {
//     final h =
//         _remaining.inHours.toString().padLeft(2, '0');
//     final m =
//         (_remaining.inMinutes % 60).toString().padLeft(2, '0');
//     final s =
//         (_remaining.inSeconds % 60).toString().padLeft(2, '0');
//     return '$h:$m:$s';
//   }

//   Color get _statusColor {
//     switch (widget.status.statusLabel) {
//       case 'Passed':
//         return const Color(0xFF2E7D32);
//       case 'Failed':
//         return const Color(0xFFC62828);
//       default:
//         return const Color(0xFFE65100);
//     }
//   }

//   Color get _statusBgColor {
//     switch (widget.status.statusLabel) {
//       case 'Passed':
//         return const Color(0xFFE8F5E9);
//       case 'Failed':
//         return const Color(0xFFFFEBEE);
//       default:
//         return const Color(0xFFFFF3E0);
//     }
//   }

//   // ✅ FIXED: Disabled if passed, OR cooldown active, OR all attempts used
//   bool get _isDisabled =>
//       widget.status.passed ||
//       widget.status.hasCooldown ||
//       widget.status.allAttemptsExhausted ||
//       !widget.status.canAttempt;

//   String get _buttonLabel {
//     if (widget.status.passed) return '✅ Already Passed';
//     // 24h block after 3 fails
//     if (widget.status.allAttemptsExhausted && widget.status.hasCooldown) {
//       return '🔒 Locked – Wait $_countdownText';
//     }
//     if (widget.status.hasCooldown) {
//       return '⏳ Cooldown – $_countdownText';
//     }
//     if (!widget.status.canAttempt) return '🚫 No Attempts Left';
//     if (widget.status.statusLabel == 'Failed') {
//       return '🔄 Retry (${widget.status.attemptsLeft} left)';
//     }
//     return 'Start Exam';
//   }

//   Color get _buttonColor {
//     if (_isDisabled) return Colors.grey.shade300;
//     if (widget.status.allAttemptsExhausted) {
//       return const Color(0xFF6B7280);
//     }
//     if (widget.status.statusLabel == 'Failed') {
//       return const Color(0xFFE65100);
//     }
//     return const Color(0xFF3D1A6E);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final status = widget.status;
//     final exam = widget.exam;
//     final hasScore = status.score >= 0;

//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         boxShadow: [
//           BoxShadow(
//               color: Colors.black.withOpacity(0.06),
//               blurRadius: 8,
//               offset: const Offset(0, 3))
//         ],
//       ),
//       child:
//           Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//         Padding(
//           padding: const EdgeInsets.all(14),
//           child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Title + Status Badge
//                 Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Expanded(
//                           child: Text(exam.title,
//                               style: const TextStyle(
//                                   fontSize: 15,
//                                   fontWeight: FontWeight.bold,
//                                   color: Color(0xFF1A1035)))),
//                       const SizedBox(width: 8),
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 5),
//                         decoration: BoxDecoration(
//                             color: _statusBgColor,
//                             borderRadius: BorderRadius.circular(20),
//                             border: Border.all(
//                                 color:
//                                     _statusColor.withOpacity(0.3))),
//                         child: Text(status.statusLabel,
//                             style: TextStyle(
//                                 fontSize: 11,
//                                 fontWeight: FontWeight.bold,
//                                 color: _statusColor)),
//                       ),
//                     ]),
//                 const SizedBox(height: 10),

//                 Text(exam.description,
//                     style: const TextStyle(
//                         fontSize: 11,
//                         color: Colors.grey,
//                         height: 1.5)),
//                 const SizedBox(height: 14),

//                 // Info Box
//                 Container(
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                       color: const Color(0xFFF5F5F5),
//                       borderRadius: BorderRadius.circular(10)),
//                   child: Row(children: [
//                     Expanded(
//                         child: Column(
//                             crossAxisAlignment:
//                                 CrossAxisAlignment.start,
//                             children: [
//                           const Text('Duration',
//                               style: TextStyle(
//                                   fontSize: 10,
//                                   color: Colors.grey)),
//                           const SizedBox(height: 4),
//                           Text('${exam.durationMinutes} min',
//                               style: const TextStyle(
//                                   fontSize: 13,
//                                   fontWeight: FontWeight.bold,
//                                   color: Color(0xFF1A1035))),
//                         ])),
//                     Expanded(
//                         child: Column(
//                             crossAxisAlignment:
//                                 CrossAxisAlignment.start,
//                             children: [
//                           const Text('Total Marks',
//                               style: TextStyle(
//                                   fontSize: 10,
//                                   color: Colors.grey)),
//                           const SizedBox(height: 4),
//                           Text('${exam.totalMarks}',
//                               style: const TextStyle(
//                                   fontSize: 13,
//                                   fontWeight: FontWeight.bold,
//                                   color: Color(0xFF1A1035))),
//                         ])),
//                     Expanded(
//                         child: Column(
//                             crossAxisAlignment:
//                                 CrossAxisAlignment.start,
//                             children: [
//                           const Text('Passing Marks',
//                               style: TextStyle(
//                                   fontSize: 10,
//                                   color: Colors.grey)),
//                           const SizedBox(height: 4),
//                           Text('${exam.passingMarks}',
//                               style: const TextStyle(
//                                   fontSize: 13,
//                                   fontWeight: FontWeight.bold,
//                                   color: Color(0xFF1A1035))),
//                         ])),
//                     Expanded(
//                         child: Column(
//                             crossAxisAlignment:
//                                 CrossAxisAlignment.start,
//                             children: [
//                           const Text('Your Score',
//                               style: TextStyle(
//                                   fontSize: 10,
//                                   color: Colors.grey)),
//                           const SizedBox(height: 4),
//                           Text(
//                             hasScore
//                                 ? '${status.score} / ${exam.totalMarks}'
//                                 : '- / ${exam.totalMarks}',
//                             style: TextStyle(
//                                 fontSize: 13,
//                                 fontWeight: FontWeight.bold,
//                                 color: hasScore
//                                     ? (status.passed
//                                         ? const Color(0xFF2E7D32)
//                                         : const Color(0xFFC62828))
//                                     : const Color(0xFFD4A017)),
//                           ),
//                         ])),
//                   ]),
//                 ),

//                 // ✅ NEW: 24-hour lockout banner (all 3 attempts failed)
//                 if (status.allAttemptsExhausted &&
//                     status.hasCooldown &&
//                     _remaining > Duration.zero) ...[
//                   const SizedBox(height: 10),
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 12, vertical: 10),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFFFEBEE),
//                       borderRadius: BorderRadius.circular(8),
//                       border: Border.all(
//                           color:
//                               const Color(0xFFC62828).withOpacity(0.4)),
//                     ),
//                     child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(children: [
//                             const Icon(Icons.lock_clock,
//                                 color: Color(0xFFC62828), size: 16),
//                             const SizedBox(width: 6),
//                             const Text(
//                               '🔒 All 3 attempts used — 24h Cooldown',
//                               style: TextStyle(
//                                   fontSize: 12,
//                                   color: Color(0xFFC62828),
//                                   fontWeight: FontWeight.bold),
//                             ),
//                           ]),
//                           const SizedBox(height: 6),
//                           Row(children: [
//                             const Icon(Icons.timer_outlined,
//                                 color: Color(0xFFE65100), size: 14),
//                             const SizedBox(width: 6),
//                             Text(
//                               'Unlocks in: $_countdownText',
//                               style: const TextStyle(
//                                   fontSize: 13,
//                                   color: Color(0xFFE65100),
//                                   fontWeight: FontWeight.w700,
//                                   letterSpacing: 0.5),
//                             ),
//                           ]),
//                         ]),
//                   ),
//                 ]
//                 // Regular cooldown bar (1 or 2 failed, still has attempts later)
//                 else if (status.hasCooldown &&
//                     _remaining > Duration.zero) ...[
//                   const SizedBox(height: 10),
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 12, vertical: 8),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFFFF3E0),
//                       borderRadius: BorderRadius.circular(8),
//                       border: Border.all(
//                           color:
//                               const Color(0xFFE65100).withOpacity(0.3)),
//                     ),
//                     child: Row(children: [
//                       const Icon(Icons.timer_outlined,
//                           color: Color(0xFFE65100), size: 14),
//                       const SizedBox(width: 6),
//                       Text(
//                         'Next attempt in: $_countdownText',
//                         style: const TextStyle(
//                             fontSize: 11,
//                             color: Color(0xFFE65100),
//                             fontWeight: FontWeight.w600),
//                       ),
//                     ]),
//                   ),
//                 ],

//                 // Score message if failed and no active cooldown timer
//                 if (status.statusLabel == 'Failed' &&
//                     hasScore &&
//                     !status.hasCooldown) ...[
//                   const SizedBox(height: 10),
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 12, vertical: 8),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFFFEBEE),
//                       borderRadius: BorderRadius.circular(8),
//                       border: Border.all(
//                           color:
//                               const Color(0xFFC62828).withOpacity(0.2)),
//                     ),
//                     child: Row(children: [
//                       const Icon(Icons.cancel_outlined,
//                           color: Color(0xFFC62828), size: 14),
//                       const SizedBox(width: 6),
//                       Expanded(
//                         child: Text(
//                           'Score: ${status.score}/${exam.totalMarks}. Need ${exam.passingMarks} to pass. '
//                           '(${status.attemptsLeft} attempt${status.attemptsLeft == 1 ? '' : 's'} left)',
//                           style: const TextStyle(
//                               fontSize: 11,
//                               color: Color(0xFFC62828),
//                               fontWeight: FontWeight.w500),
//                         ),
//                       ),
//                     ]),
//                   ),
//                 ],

//                 // Passed message
//                 if (status.passed) ...[
//                   const SizedBox(height: 10),
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 12, vertical: 8),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFE8F5E9),
//                       borderRadius: BorderRadius.circular(8),
//                       border: Border.all(
//                           color:
//                               const Color(0xFF2E7D32).withOpacity(0.2)),
//                     ),
//                     child: Row(children: [
//                       const Icon(Icons.check_circle_outline,
//                           color: Color(0xFF2E7D32), size: 14),
//                       const SizedBox(width: 6),
//                       Text(
//                         'You scored ${status.score}/${exam.totalMarks}. Congratulations! 🎉',
//                         style: const TextStyle(
//                             fontSize: 11,
//                             color: Color(0xFF2E7D32),
//                             fontWeight: FontWeight.w500),
//                       ),
//                     ]),
//                   ),
//                 ],
//               ]),
//         ),

//         // Button
//         Padding(
//           padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
//           child: SizedBox(
//             width: double.infinity,
//             child: ElevatedButton(
//               onPressed: _isDisabled
//                   ? null
//                   : () async {
//                       final result = await Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                               builder: (_) => ExamAttemptScreen(
//                                     examId: exam.id,
//                                     examTitle: exam.title,
//                                     durationMinutes:
//                                         exam.durationMinutes,
//                                     totalMarks: exam.totalMarks,
//                                     passingMarks: exam.passingMarks,
//                                     userId: widget.userId,
//                                   )));
//                       if (mounted) {
//                         // ✅ Always refresh statuses when returning
//                          widget.onExamCompleted();
//                         if (result == true) {
//                           ScaffoldMessenger.of(context)
//                               .showSnackBar(SnackBar(
//                             content: Text('${exam.title} completed!'),
//                             backgroundColor: widget.status.passed
//                                 ? Colors.green
//                                 : Colors.orange,
//                             duration: const Duration(seconds: 2),
//                           ));
//                         }
//                       }
//                     },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: _buttonColor,
//                 padding: const EdgeInsets.symmetric(vertical: 13),
//                 shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10)),
//                 elevation: _isDisabled ? 0 : 2,
//               ),
//               child: Text(
//                 _buttonLabel,
//                 style: TextStyle(
//                   color: _isDisabled
//                       ? Colors.grey.shade600
//                       : Colors.white,
//                   fontSize: 14,
//                   fontWeight: FontWeight.bold,
//                   letterSpacing: 0.5,
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ]),
//     );
//   }
// }


import 'dart:async';
import 'package:flutter/material.dart';
import 'package:itechskill_app/screens/examattempt_screen.dart';
import '../services/api_service.dart';

// ─────────────────────────────────────────────
// DATA MODEL
// ─────────────────────────────────────────────
class ExamModel {
  final String id;
  final String title;
  final String description;
  final int durationMinutes;
  final int totalMarks;
  final int passingMarks;

  const ExamModel({
    required this.id,
    required this.title,
    required this.description,
    required this.durationMinutes,
    required this.totalMarks,
    required this.passingMarks,
  });

  factory ExamModel.fromJson(Map<String, dynamic> json) {
    return ExamModel(
      id: json['_id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      durationMinutes: _parseInt(json['duration'] ?? json['durationMinutes']),
      totalMarks: _parseInt(json['totalMarks'] ?? json['total_marks']),
      passingMarks: _parseInt(json['passingMarks'] ?? json['passing_marks']),
    );
  }

  static int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    return int.tryParse(value.toString()) ?? 0;
  }
}

// ─────────────────────────────────────────────
// ATTEMPT STATUS MODEL
// ─────────────────────────────────────────────
class AttemptStatus {
  final bool canAttempt;
  final bool passed;
  final bool failed;
  final int attemptsLeft;
  final int score;
  final bool hasCooldown;
  final int hoursRemaining;
  final DateTime? nextAttemptTime;
  // NEW: track if all 3 attempts exhausted (permanent 24h block)
  final bool allAttemptsExhausted;

  const AttemptStatus({
    required this.canAttempt,
    required this.passed,
    required this.failed,
    required this.attemptsLeft,
    required this.score,
    required this.hasCooldown,
    required this.hoursRemaining,
    this.nextAttemptTime,
    this.allAttemptsExhausted = false,
  });

  factory AttemptStatus.initial() => const AttemptStatus(
        canAttempt: true,
        passed: false,
        failed: false,
        attemptsLeft: 3,
        score: -1,
        hasCooldown: false,
        hoursRemaining: 0,
        allAttemptsExhausted: false,
      );
  factory AttemptStatus.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>? ?? {};
    final cooldownInfo = data['cooldownInfo'] as Map<String, dynamic>? ?? {};

    final nextAttemptTimeStr = cooldownInfo['nextAttemptTime']?.toString();
    DateTime? nextAttemptTime;
    if (nextAttemptTimeStr != null) {
      nextAttemptTime = DateTime.tryParse(nextAttemptTimeStr)?.toLocal();
    }

    final passed = data['passed'] as bool? ?? false;
    final canAttempt = data['canAttempt'] as bool? ?? true;
    final attemptsLeft = (data['attemptsLeft'] as num?)?.toInt() ?? 0;
    final hasCooldown = cooldownInfo['hasCooldown'] as bool? ?? false;

    // All 3 used = attemptsLeft==0 AND not passed AND canAttempt==false
    final allAttemptsExhausted =
        !passed && attemptsLeft == 0 && (!canAttempt || hasCooldown);

    return AttemptStatus(
      canAttempt: canAttempt,
      passed: passed,
      failed: !passed && (attemptsLeft < 3 || !canAttempt),
      attemptsLeft: attemptsLeft,
      score: (data['score'] as num?)?.toInt() ?? -1,
      hasCooldown: hasCooldown || allAttemptsExhausted,
      hoursRemaining: (cooldownInfo['hoursRemaining'] as num?)?.toInt() ?? 0,
      nextAttemptTime: nextAttemptTime,
      allAttemptsExhausted: allAttemptsExhausted,
    );
  }
  String get statusLabel {
    if (passed) return 'Passed';
    if (allAttemptsExhausted || hasCooldown || !canAttempt) return 'Failed';
    if (score >= 0) return 'Failed';
    return 'Pending';
  }
}

// ─────────────────────────────────────────────
// MOCK EXAMS SCREEN
// ─────────────────────────────────────────────
class MockExamsScreen extends StatefulWidget {
  const MockExamsScreen({super.key});

  @override
  State<MockExamsScreen> createState() => _MockExamsScreenState();
}

class _MockExamsScreenState extends State<MockExamsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All Status';
  String _searchQuery = '';
  List<ExamModel> _allExams = [];
  Map<String, AttemptStatus> _statusMap = {};
  bool _isLoading = true;
  String? _error;
  String _userId = '';

  final List<String> _filterOptions = [
    'All Status',
    'Pending',
    'Passed',
    'Failed'
  ];

  @override
  void initState() {
    super.initState();
    _initUserId();
  }

  Future<void> _initUserId() async {
    final userData = await ApiService.getUserData();
    if (userData != null) {
      setState(() {
        _userId = userData['_id']?.toString() ??
            userData['id']?.toString() ??
            userData['userId']?.toString() ??
            '';
      });
      debugPrint('✅ Logged-in userId: $_userId');
    }
    _loadExams();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadExams() async {
    setState(() { _isLoading = true; _error = null; });

    try {
      final dynamic response = await ApiService.get('exams');

      List<dynamic> examList = [];
      if (response is List) {
        examList = response;
      } else if (response is Map<String, dynamic>) {
        if (response['exams'] is List) {
          examList = response['exams'];
        } else if (response['data'] is List) {
          examList = response['data'];
        }
      }

      // Deduplicate by _id
      final seen = <String>{};
      examList = examList.where((e) {
        final id = (e as Map)['_id']?.toString() ?? '';
        if (id.isEmpty || seen.contains(id)) return false;
        seen.add(id);
        return true;
      }).toList();

      // Get user email for access check
      final userData = await ApiService.getUserData();
      final userEmail = userData?['email']?.toString() ?? '';
      debugPrint('👤 userEmail: $userEmail');

      // Filter by access
      final List<dynamic> accessibleExams = [];
      for (final examData in examList) {
        final exam = examData as Map;
        final examId = exam['_id']?.toString() ?? '';
        final accessType = exam['accessType']?.toString() ?? '';

        // Public exams — always show
        if (accessType.isEmpty || accessType == 'public') {
          accessibleExams.add(examData);
          debugPrint('✅ Public exam: ${exam['title']}');
          continue;
        }

        // Restricted — call check-access API
        if (accessType == 'restricted') {
          try {
            final timestamp = DateTime.now().millisecondsSinceEpoch;
            final res = await ApiService.get(
              'exams/$examId/check-access?email=$userEmail&t=$timestamp'
            );
            debugPrint('🔍 check-access [${exam['title']}]: $res');

            final hasAccess = res is Map<String, dynamic>
                ? (res['hasAccess'] as bool? ?? false)
                : false;

            debugPrint('🔍 hasAccess: $hasAccess');

            if (hasAccess) {
              accessibleExams.add(examData);
              debugPrint('✅ Access granted: ${exam['title']}');
            } else {
              debugPrint('🚫 No access: ${exam['title']}');
            }
          } catch (e) {
            debugPrint('⚠️ Access check failed for ${exam['title']}: $e');
          }
        }
      }

      debugPrint('📋 Accessible exams: ${accessibleExams.length}');

      final List<ExamModel> exams = accessibleExams
          .whereType<Map>()
          .map((json) => ExamModel.fromJson(Map<String, dynamic>.from(json)))
          .toList();

      if (!mounted) return;
      setState(() { _allExams = exams; });

      await _loadAllStatuses(exams);

      if (!mounted) return;
      setState(() { _isLoading = false; });

    } catch (e) {
      debugPrint('❌ Error loading exams: $e');
      if (!mounted) return;
      setState(() {
        _error = 'Failed to load exams. Please try again.';
        _isLoading = false;
      });
    }
  }

  Future<void> _loadAllStatuses(List<ExamModel> exams) async {
    if (_userId.isEmpty) return;
    final Map<String, AttemptStatus> statusMap = {};

    await Future.wait(exams.map((exam) async {
      try {
        final res = await ApiService.get(
            'attempts/status/$_userId/${exam.id}');
        if (res is Map<String, dynamic>) {
          statusMap[exam.id] = AttemptStatus.fromJson(res);
        } else {
          statusMap[exam.id] = AttemptStatus.initial();
        }
      } catch (_) {
        statusMap[exam.id] = AttemptStatus.initial();
      }
    }));

    if (!mounted) return;
    setState(() {
      _statusMap = statusMap;
    });
  }

  List<ExamModel> get _filteredExams {
    return _allExams.where((exam) {
      final status = _statusMap[exam.id]?.statusLabel ?? 'Pending';
      final matchSearch = exam.title
          .toLowerCase()
          .contains(_searchQuery.toLowerCase());
      final matchFilter =
          _selectedFilter == 'All Status' || status == _selectedFilter;
      return matchSearch && matchFilter;
    }).toList();
  }

  int get _totalExams => _allExams.length;
  int get _passed =>
      _statusMap.values.where((s) => s.passed).length;
  int get _failed =>
      _statusMap.values
          .where((s) => s.statusLabel == 'Failed')
          .length;
  int get _pending =>
      _statusMap.values
          .where((s) => s.statusLabel == 'Pending')
          .length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F8),
      body: RefreshIndicator(
        onRefresh: _loadExams,
        // ✅ FIX: Wrap with SafeArea to avoid overlapping status bar
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(children: [
                      Text('📋',
                          style: TextStyle(fontSize: 20)),
                      SizedBox(width: 8),
                      Text('Mock Exams',
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1A1035))),
                    ]),
                    GestureDetector(
                      onTap: _loadExams,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                            color: const Color(0xFF3D1A6E),
                            borderRadius: BorderRadius.circular(20)),
                        child: Row(children: [
                          Container(
                              width: 6,
                              height: 6,
                              decoration: const BoxDecoration(
                                  color: Color(0xFF4CAF50),
                                  shape: BoxShape.circle)),
                          const SizedBox(width: 5),
                          const Text('Live Data',
                              style: TextStyle(
                                  fontSize: 10, color: Colors.white)),
                        ]),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                const Text(
                  'Test your knowledge and track your progress. Each exam can be attempted up to 3 times. After 3 failed attempts, a 24-hour cooldown applies.',
                  style: TextStyle(fontSize: 11, color: Colors.grey),
                ),
                const SizedBox(height: 14),

                // Stats
                Row(children: [
                  _StatCard(
                      label: 'Total Exams',
                      value: '$_totalExams',
                      color: const Color(0xFF3D1A6E),
                      bgColor: const Color(0xFFEDE7F6)),
                  const SizedBox(width: 8),
                  _StatCard(
                      label: 'Passed',
                      value: '$_passed',
                      color: const Color(0xFF2E7D32),
                      bgColor: const Color(0xFFE8F5E9)),
                  const SizedBox(width: 8),
                  _StatCard(
                      label: 'Failed',
                      value: '$_failed',
                      color: const Color(0xFFC62828),
                      bgColor: const Color(0xFFFFEBEE)),
                  const SizedBox(width: 8),
                  _StatCard(
                      label: 'Pending',
                      value: '$_pending',
                      color: const Color(0xFFE65100),
                      bgColor: const Color(0xFFFFF3E0)),
                ]),
                const SizedBox(height: 14),

                // Search + Filter
                Row(children: [
                  Expanded(
                    child: Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                              color: Colors.grey.shade200)),
                      child: Row(children: [
                        Icon(Icons.search,
                            color: Colors.grey.shade400, size: 17),
                        const SizedBox(width: 6),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            onChanged: (val) =>
                                setState(() => _searchQuery = val),
                            style: const TextStyle(fontSize: 12),
                            decoration: InputDecoration(
                              hintText: 'Search exams...',
                              hintStyle: TextStyle(
                                  color: Colors.grey.shade400,
                                  fontSize: 12),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding:
                                  const EdgeInsets.symmetric(
                                      vertical: 10),
                            ),
                          ),
                        ),
                      ]),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: Colors.grey.shade200)),
                    child: Row(children: [
                      const Icon(Icons.filter_alt_outlined,
                          color: Color(0xFF3D1A6E), size: 16),
                      const SizedBox(width: 4),
                      DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _selectedFilter,
                          isDense: true,
                          style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF1A1035),
                              fontWeight: FontWeight.w500),
                          items: _filterOptions
                              .map((f) => DropdownMenuItem(
                                  value: f,
                                  child: Text(f,
                                      style: const TextStyle(
                                          fontSize: 12))))
                              .toList(),
                          onChanged: (val) =>
                              setState(() => _selectedFilter = val!),
                        ),
                      ),
                    ]),
                  ),
                ]),
                const SizedBox(height: 14),

                // Exam Cards
                if (_isLoading)
                  const Center(
                      child: Padding(
                          padding: EdgeInsets.all(40),
                          child: CircularProgressIndicator(
                              color: Color(0xFF3D1A6E))))
                else if (_error != null)
                  Center(
                      child: Padding(
                    padding: const EdgeInsets.all(30),
                    child: Column(children: [
                      const Icon(Icons.error_outline,
                          color: Colors.red, size: 48),
                      const SizedBox(height: 12),
                      Text(_error!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.red)),
                      const SizedBox(height: 12),
                      ElevatedButton(
                          onPressed: _loadExams,
                          style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  const Color(0xFF3D1A6E)),
                          child: const Text('Retry',
                              style:
                                  TextStyle(color: Colors.white))),
                    ]),
                  ))
                else if (_filteredExams.isEmpty)
                  Center(
                      child: Padding(
                    padding: const EdgeInsets.only(top: 40),
                    child: Column(children: [
                      Icon(Icons.search_off_rounded,
                          size: 48, color: Colors.grey.shade400),
                      const SizedBox(height: 12),
                      Text('No exams found',
                          style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade500)),
                    ]),
                  ))
                else
                  ..._filteredExams.map((exam) => _ExamCard(
                        key: ValueKey(exam.id),
                        exam: exam,
                        status: _statusMap[exam.id] ??
                            AttemptStatus.initial(),
                        onExamCompleted: _loadExams,
                        userId: _userId,
                      )),

                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// STAT CARD
// ─────────────────────────────────────────────
class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final Color bgColor;

  const _StatCard(
      {required this.label,
      required this.value,
      required this.color,
      required this.bgColor});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding:
            const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
        decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(10),
            border:
                Border.all(color: color.withOpacity(0.2))),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: TextStyle(
                      fontSize: 8,
                      color: color,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3)),
              const SizedBox(height: 4),
              Text(value,
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: color)),
            ]),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// EXAM CARD
// ─────────────────────────────────────────────
class _ExamCard extends StatefulWidget {
  final ExamModel exam;
  final AttemptStatus status;

  final Future<void> Function() onExamCompleted;
  final String userId;

  const _ExamCard({
    super.key,
    required this.exam,
    required this.status,
    required this.onExamCompleted,
    required this.userId,
  });

  @override
  State<_ExamCard> createState() => _ExamCardState();
}

class _ExamCardState extends State<_ExamCard> {
  Timer? _timer;
  Duration _remaining = Duration.zero;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  @override
  void didUpdateWidget(_ExamCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.status.nextAttemptTime !=
            widget.status.nextAttemptTime ||
        oldWidget.status.hasCooldown != widget.status.hasCooldown) {
      _timer?.cancel();
      _remaining = Duration.zero;
      _startCountdown();
    }
  }

  void _startCountdown() {
    final nextTime = widget.status.nextAttemptTime;
    if (nextTime == null || !widget.status.hasCooldown) return;

    final now = DateTime.now();
    if (nextTime.isAfter(now)) {
      _remaining = nextTime.difference(now);
      _timer =
          Timer.periodic(const Duration(seconds: 1), (_) {
        final r = nextTime.difference(DateTime.now());
        if (!mounted) return;
        setState(() {
          _remaining = r.isNegative ? Duration.zero : r;
        });
        if (_remaining == Duration.zero) {
          _timer?.cancel();
          widget.onExamCompleted();
        }
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _countdownText {
    final h =
        _remaining.inHours.toString().padLeft(2, '0');
    final m =
        (_remaining.inMinutes % 60).toString().padLeft(2, '0');
    final s =
        (_remaining.inSeconds % 60).toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  Color get _statusColor {
    switch (widget.status.statusLabel) {
      case 'Passed':
        return const Color(0xFF2E7D32);
      case 'Failed':
        return const Color(0xFFC62828);
      default:
        return const Color(0xFFE65100);
    }
  }

  Color get _statusBgColor {
    switch (widget.status.statusLabel) {
      case 'Passed':
        return const Color(0xFFE8F5E9);
      case 'Failed':
        return const Color(0xFFFFEBEE);
      default:
        return const Color(0xFFFFF3E0);
    }
  }

  bool get _isDisabled =>
      widget.status.passed ||
      widget.status.hasCooldown ||
      widget.status.allAttemptsExhausted ||
      !widget.status.canAttempt;

  String get _buttonLabel {
    if (widget.status.passed) return '✅ Already Passed';
    if (widget.status.allAttemptsExhausted && widget.status.hasCooldown) {
      return '🔒 Locked – Wait $_countdownText';
    }
    if (widget.status.hasCooldown) {
      return '⏳ Cooldown – $_countdownText';
    }
    if (!widget.status.canAttempt) return '🚫 No Attempts Left';
    if (widget.status.statusLabel == 'Failed') {
      return '🔄 Retry (${widget.status.attemptsLeft} left)';
    }
    return 'Start Exam';
  }

  Color get _buttonColor {
    if (_isDisabled) return Colors.grey.shade300;
    if (widget.status.allAttemptsExhausted) {
      return const Color(0xFF6B7280);
    }
    if (widget.status.statusLabel == 'Failed') {
      return const Color(0xFFE65100);
    }
    return const Color(0xFF3D1A6E);
  }

  @override
  Widget build(BuildContext context) {
    final status = widget.status;
    final exam = widget.exam;
    final hasScore = status.score >= 0;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 3))
        ],
      ),
      child:
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title + Status Badge
                Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                          child: Text(exam.title,
                              style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1A1035)))),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                            color: _statusBgColor,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                color:
                                    _statusColor.withOpacity(0.3))),
                        child: Text(status.statusLabel,
                            style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: _statusColor)),
                      ),
                    ]),
                const SizedBox(height: 10),

                Text(exam.description,
                    style: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                        height: 1.5)),
                const SizedBox(height: 14),

                // Info Box
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                      color: const Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(10)),
                  child: Row(children: [
                    Expanded(
                        child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                          const Text('Duration',
                              style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.grey)),
                          const SizedBox(height: 4),
                          Text('${exam.durationMinutes} min',
                              style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1A1035))),
                        ])),
                    Expanded(
                        child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                          const Text('Total Marks',
                              style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.grey)),
                          const SizedBox(height: 4),
                          Text('${exam.totalMarks}',
                              style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1A1035))),
                        ])),
                    Expanded(
                        child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                          const Text('Passing Marks',
                              style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.grey)),
                          const SizedBox(height: 4),
                          Text('${exam.passingMarks}',
                              style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1A1035))),
                        ])),
                    Expanded(
                        child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                          const Text('Your Score',
                              style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.grey)),
                          const SizedBox(height: 4),
                          Text(
                            hasScore
                                ? '${status.score} / ${exam.totalMarks}'
                                : '- / ${exam.totalMarks}',
                            style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: hasScore
                                    ? (status.passed
                                        ? const Color(0xFF2E7D32)
                                        : const Color(0xFFC62828))
                                    : const Color(0xFFD4A017)),
                          ),
                        ])),
                  ]),
                ),

                // 24-hour lockout banner
                if (status.allAttemptsExhausted &&
                    status.hasCooldown &&
                    _remaining > Duration.zero) ...[
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFEBEE),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                          color:
                              const Color(0xFFC62828).withOpacity(0.4)),
                    ),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(children: [
                            const Icon(Icons.lock_clock,
                                color: Color(0xFFC62828), size: 16),
                            const SizedBox(width: 6),
                            const Text(
                              '🔒 All 3 attempts used — 24h Cooldown',
                              style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFFC62828),
                                  fontWeight: FontWeight.bold),
                            ),
                          ]),
                          const SizedBox(height: 6),
                          Row(children: [
                            const Icon(Icons.timer_outlined,
                                color: Color(0xFFE65100), size: 14),
                            const SizedBox(width: 6),
                            Text(
                              'Unlocks in: $_countdownText',
                              style: const TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFFE65100),
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.5),
                            ),
                          ]),
                        ]),
                  ),
                ]
                // Regular cooldown bar
                else if (status.hasCooldown &&
                    _remaining > Duration.zero) ...[
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF3E0),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                          color:
                              const Color(0xFFE65100).withOpacity(0.3)),
                    ),
                    child: Row(children: [
                      const Icon(Icons.timer_outlined,
                          color: Color(0xFFE65100), size: 14),
                      const SizedBox(width: 6),
                      Text(
                        'Next attempt in: $_countdownText',
                        style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFFE65100),
                            fontWeight: FontWeight.w600),
                      ),
                    ]),
                  ),
                ],

                // Score message if failed and no active cooldown
                if (status.statusLabel == 'Failed' &&
                    hasScore &&
                    !status.hasCooldown) ...[
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFEBEE),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                          color:
                              const Color(0xFFC62828).withOpacity(0.2)),
                    ),
                    child: Row(children: [
                      const Icon(Icons.cancel_outlined,
                          color: Color(0xFFC62828), size: 14),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Score: ${status.score}/${exam.totalMarks}. Need ${exam.passingMarks} to pass. '
                          '(${status.attemptsLeft} attempt${status.attemptsLeft == 1 ? '' : 's'} left)',
                          style: const TextStyle(
                              fontSize: 11,
                              color: Color(0xFFC62828),
                              fontWeight: FontWeight.w500),
                        ),
                      ),
                    ]),
                  ),
                ],

                // Passed message
                if (status.passed) ...[
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F5E9),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                          color:
                              const Color(0xFF2E7D32).withOpacity(0.2)),
                    ),
                    child: Row(children: [
                      const Icon(Icons.check_circle_outline,
                          color: Color(0xFF2E7D32), size: 14),
                      const SizedBox(width: 6),
                      Text(
                        'You scored ${status.score}/${exam.totalMarks}. Congratulations! 🎉',
                        style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFF2E7D32),
                            fontWeight: FontWeight.w500),
                      ),
                    ]),
                  ),
                ],
              ]),
        ),

        // Button
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isDisabled
                  ? null
                  : () async {
                      final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => ExamAttemptScreen(
                                    examId: exam.id,
                                    examTitle: exam.title,
                                    durationMinutes:
                                        exam.durationMinutes,
                                    totalMarks: exam.totalMarks,
                                    passingMarks: exam.passingMarks,
                                    userId: widget.userId,
                                  )));
                      if (mounted) {
                        widget.onExamCompleted();
                        if (result == true) {
                          ScaffoldMessenger.of(context)
                              .showSnackBar(SnackBar(
                            content: Text('${exam.title} completed!'),
                            backgroundColor: widget.status.passed
                                ? Colors.green
                                : Colors.orange,
                            duration: const Duration(seconds: 2),
                          ));
                        }
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: _buttonColor,
                padding: const EdgeInsets.symmetric(vertical: 13),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                elevation: _isDisabled ? 0 : 2,
              ),
              child: Text(
                _buttonLabel,
                style: TextStyle(
                  color: _isDisabled
                      ? Colors.grey.shade600
                      : Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}


