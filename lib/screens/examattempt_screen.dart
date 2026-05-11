// // import 'dart:async';
// // import 'package:flutter/material.dart';
// // import '../services/api_service.dart';

// // // ─────────────────────────────────────────────
// // // QUESTION MODEL
// // // ─────────────────────────────────────────────
// // class QuestionModel {
// //   final String id;
// //   final String questionText;
// //   final List<String> options;
// //   final String correctAnswer;

// //   const QuestionModel({
// //     required this.id,
// //     required this.questionText,
// //     required this.options,
// //     required this.correctAnswer,
// //   });

// //   factory QuestionModel.fromJson(Map<String, dynamic> json) {
// //     List<String> opts = [];
// //     if (json['options'] is List) {
// //       opts = (json['options'] as List).map((o) {
// //         if (o is Map) return o['text']?.toString() ?? o.values.first.toString();
// //         return o.toString();
// //       }).toList();
// //     }

// //     return QuestionModel(
// //       id: json['_id']?.toString() ?? '',
// //       questionText: json['questionText']?.toString() ??
// //           json['question']?.toString() ??
// //           json['text']?.toString() ??
// //           '',
// //       options: opts,
// //       correctAnswer: json['correctAnswer']?.toString() ??
// //           json['correct_answer']?.toString() ??
// //           '',
// //     );
// //   }
// // }

// // // ─────────────────────────────────────────────
// // // EXAM ATTEMPT SCREEN
// // // ─────────────────────────────────────────────
// // class ExamAttemptScreen extends StatefulWidget {
// //   final String examId;
// //   final String examTitle;
// //   final int durationMinutes;
// //   final int totalMarks;
// //   final int passingMarks;
// //   final String userId;

// //   const ExamAttemptScreen({
// //     super.key,
// //     required this.examId,
// //     required this.examTitle,
// //     required this.durationMinutes,
// //     required this.totalMarks,
// //     required this.passingMarks,
// //     required this.userId,
// //   });

// //   @override
// //   State<ExamAttemptScreen> createState() => _ExamAttemptScreenState();
// // }

// // class _ExamAttemptScreenState extends State<ExamAttemptScreen> {
// //   List<QuestionModel> _questions = [];
// //   Map<int, String> _selectedAnswers = {};
// //   bool _isLoading = true;
// //   bool _isSubmitting = false;
// //   String? _error;
// //   int _currentIndex = 0;

// //   late int _secondsLeft;
// //   Timer? _timer;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _secondsLeft = widget.durationMinutes * 60;
// //     _checkCooldownThenLoad();
// //   }

// //   Future<void> _checkCooldownThenLoad() async {
// //     setState(() {
// //       _isLoading = true;
// //       _error = null;
// //     });

// //     if (widget.userId.isEmpty) {
// //       debugPrint('⚠️ userId empty — skipping status check');
// //       await _loadQuestions();
// //       return;
// //     }

// //     try {
// //       final dynamic res = await ApiService.get(
// //         'attempts/status/${widget.userId}/${widget.examId}',
// //       );

// //       debugPrint('🔍 Status response: $res');

// //       if (res is Map<String, dynamic>) {
// //         final data = res['data'] as Map<String, dynamic>? ?? {};
// //         final canAttempt = data['canAttempt'] as bool? ?? true;
// //         final alreadyPassed = data['passed'] as bool? ?? false;
// //         final attemptsLeft = (data['attemptsLeft'] as num?)?.toInt() ?? 0;
// //         final cooldownInfo = data['cooldownInfo'] as Map<String, dynamic>? ?? {};
// //         final hasCooldown = cooldownInfo['hasCooldown'] as bool? ?? false;
// //         final hoursRemaining = cooldownInfo['hoursRemaining'];
// //         final nextAttemptTimeStr = cooldownInfo['nextAttemptTime']?.toString();

// //         if (alreadyPassed) {
// //           if (!mounted) return;
// //           setState(() {
// //             _isLoading = false;
// //             _error = '✅ You have already passed this exam!';
// //           });
// //           return;
// //         }

// //         if (hasCooldown || (!canAttempt && nextAttemptTimeStr != null)) {
// //           String timeMsg = '${hoursRemaining ?? 24} hour(s)';
// //           if (nextAttemptTimeStr != null) {
// //             final nextTime = DateTime.tryParse(nextAttemptTimeStr)?.toLocal();
// //             if (nextTime != null) {
// //               final h = nextTime.hour.toString().padLeft(2, '0');
// //               final m = nextTime.minute.toString().padLeft(2, '0');
// //               timeMsg = '${hoursRemaining ?? 24} hour(s) - Available at: $h:$m';
// //             }
// //           }
// //           if (!mounted) return;
// //           setState(() {
// //             _isLoading = false;
// //             _error = '⏳ Cooldown Active! You must wait $timeMsg before retrying. Come back after the cooldown period.';
// //           });
// //           return;
// //         }

// //         if (!canAttempt && attemptsLeft == 0) {
// //           if (!mounted) return;
// //           setState(() {
// //             _isLoading = false;
// //             _error = '🚫 You have used all your attempts for this exam.';
// //           });
// //           return;
// //         }

// //         if (!canAttempt) {
// //           if (!mounted) return;
// //           setState(() {
// //             _isLoading = false;
// //             _error = '🚫 You cannot attempt this exam right now.';
// //           });
// //           return;
// //         }
// //       }

// //       await _loadQuestions();
// //     } catch (e) {
// //       debugPrint('❌ Status check error: $e');
// //       if (!mounted) return;
// //       setState(() {
// //         _isLoading = false;
// //         _error = 'Failed to verify exam status. Please try again.';
// //       });
// //     }
// //   }

// //   @override
// //   void dispose() {
// //     _timer?.cancel();
// //     super.dispose();
// //   }

// //   void _startTimer() {
// //     _timer = Timer.periodic(const Duration(seconds: 1), (t) {
// //       if (_secondsLeft <= 0) {
// //         t.cancel();
// //         _submitExam(autoSubmit: true);
// //       } else {
// //         setState(() => _secondsLeft--);
// //       }
// //     });
// //   }

// //   String get _timerDisplay {
// //     final m = (_secondsLeft ~/ 60).toString().padLeft(2, '0');
// //     final s = (_secondsLeft % 60).toString().padLeft(2, '0');
// //     return '$m:$s';
// //   }

// //   Color get _timerColor {
// //     if (_secondsLeft <= 60) return const Color(0xFFC62828);
// //     if (_secondsLeft <= 300) return const Color(0xFFE65100);
// //     return const Color(0xFF2E7D32);
// //   }

// //   Future<void> _loadQuestions() async {
// //     setState(() {
// //       _isLoading = true;
// //       _error = null;
// //     });

// //     try {
// //       final dynamic response =
// //           await ApiService.get('questions/exam/${widget.examId}');

// //       List<dynamic> questionList = [];

// //       if (response is List) {
// //         questionList = response;
// //       } else if (response is Map<String, dynamic>) {
// //         if (response['questions'] is List) {
// //           questionList = response['questions'] as List;
// //         } else if (response['data'] is List) {
// //           questionList = response['data'] as List;
// //         }
// //       }

// //       debugPrint('📋 Found ${questionList.length} questions');

// //       final questions = questionList
// //           .whereType<Map>()
// //           .map((q) => QuestionModel.fromJson(Map<String, dynamic>.from(q)))
// //           .toList();

// //       if (!mounted) return;
// //       setState(() {
// //         _questions = questions;
// //         _isLoading = false;
// //       });

// //       _startTimer();
// //       debugPrint('✅ Loaded ${questions.length} questions');
// //     } catch (e) {
// //       debugPrint('❌ Error loading questions: $e');
// //       if (!mounted) return;
// //       setState(() {
// //         _error = 'Failed to load questions. Please try again.';
// //         _isLoading = false;
// //       });
// //     }
// //   }

// //   Future<void> _submitExam({bool autoSubmit = false}) async {
// //     if (_isSubmitting) return;
// //     _timer?.cancel();

// //     if (!autoSubmit && _selectedAnswers.length < _questions.length) {
// //       final unanswered = _questions.length - _selectedAnswers.length;
// //       final confirm = await showDialog<bool>(
// //         context: context,
// //         builder: (ctx) => AlertDialog(
// //           shape:
// //               RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
// //           title: const Text('Submit Exam?',
// //               style: TextStyle(
// //                   fontWeight: FontWeight.bold, color: Color(0xFF1A1035))),
// //           content: Text(
// //             'You have $unanswered unanswered question(s). Are you sure you want to submit?',
// //             style: const TextStyle(fontSize: 14),
// //           ),
// //           actions: [
// //             TextButton(
// //               onPressed: () => Navigator.pop(ctx, false),
// //               child: const Text('Cancel',
// //                   style: TextStyle(color: Color(0xFF6B7280))),
// //             ),
// //             ElevatedButton(
// //               onPressed: () => Navigator.pop(ctx, true),
// //               style: ElevatedButton.styleFrom(
// //                   backgroundColor: const Color(0xFF3D1A6E)),
// //               child: const Text('Submit',
// //                   style: TextStyle(color: Colors.white)),
// //             ),
// //           ],
// //         ),
// //       );
// //       if (confirm != true) {
// //         _startTimer();
// //         return;
// //       }
// //     }

// //     setState(() => _isSubmitting = true);

// //     int correctCount = 0;
// //     final List<Map<String, dynamic>> answersPayload = [];

// //     for (int i = 0; i < _questions.length; i++) {
// //       final question = _questions[i];
// //       final selectedOption = _selectedAnswers[i] ?? '';
// //       final correctAnswer = question.correctAnswer;

// //       final isCorrect = selectedOption.trim().toLowerCase() ==
// //           correctAnswer.trim().toLowerCase();
// //       if (isCorrect) correctCount++;

// //       answersPayload.add({
// //         'questionId': question.id,
// //         'selectedOption': selectedOption,
// //       });
// //     }

// //     final localScoreEstimate = _questions.isEmpty
// //         ? 0
// //         : (correctCount / _questions.length * widget.totalMarks).round();

// //     int finalScore = localScoreEstimate;
// //     bool finalPassed = localScoreEstimate >= widget.passingMarks;
// //     int attemptsLeft = 0;

// //     try {
// //       final response = await ApiService.post('attempts', {
// //         'userId': widget.userId,
// //         'examId': widget.examId,
// //         'answers': answersPayload,
// //       });

// //       if (response is Map<String, dynamic>) {
// //         final data = response['data'] as Map<String, dynamic>? ?? {};
// //         finalScore = (data['score'] as num?)?.toInt() ?? localScoreEstimate;
// //         finalPassed = data['passed'] as bool? ?? finalPassed;
// //         attemptsLeft = (data['attemptsLeft'] as num?)?.toInt() ?? 0;
// //       }
// //       debugPrint('✅ Attempt submitted — Score: $finalScore, Passed: $finalPassed');
// //     } catch (e) {
// //       debugPrint('⚠️ Submit failed: $e — showing local result');
// //     }

// //     if (!mounted) return;
// //     setState(() => _isSubmitting = false);

// //     // ✅ FIXED: Use pushReplacement for result screen, then explicitly pop back to MockExamsScreen
// //     await Navigator.pushReplacement(
// //       context,
// //       MaterialPageRoute(
// //         builder: (_) => ExamResultScreen(
// //           examTitle: widget.examTitle,
// //           score: finalScore,
// //           totalMarks: widget.totalMarks,
// //           passingMarks: widget.passingMarks,
// //           passed: finalPassed,
// //           totalQuestions: _questions.length,
// //           correctAnswers: correctCount,
// //           attemptsLeft: attemptsLeft,
// //         ),
// //       ),
// //     );
    
// //     // ✅ After result screen is dismissed, pop back to MockExamsScreen
// //     if (mounted) Navigator.pop(context, true);
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return WillPopScope(
// //       onWillPop: () async {
// //         final confirm = await showDialog<bool>(
// //           context: context,
// //           builder: (ctx) => AlertDialog(
// //             shape: RoundedRectangleBorder(
// //                 borderRadius: BorderRadius.circular(16)),
// //             title: const Text('Exit Exam?',
// //                 style: TextStyle(
// //                     fontWeight: FontWeight.bold,
// //                     color: Color(0xFF1A1035))),
// //             content: const Text(
// //                 'Your progress will be lost. Are you sure you want to exit?'),
// //             actions: [
// //               TextButton(
// //                 onPressed: () => Navigator.pop(ctx, false),
// //                 child: const Text('Stay',
// //                     style: TextStyle(color: Color(0xFF3D1A6E))),
// //               ),
// //               ElevatedButton(
// //                 onPressed: () => Navigator.pop(ctx, true),
// //                 style: ElevatedButton.styleFrom(
// //                     backgroundColor: const Color(0xFFC62828)),
// //                 child: const Text('Exit',
// //                     style: TextStyle(color: Colors.white)),
// //               ),
// //             ],
// //           ),
// //         );
// //         if (confirm == true) {
// //           _timer?.cancel();
// //           Navigator.pop(context, true);
// //           return false;
// //         }
// //         return false;
// //       },
// //       child: Scaffold(
// //         backgroundColor: const Color(0xFFF0F2F8),
// //         appBar: AppBar(
// //           backgroundColor: const Color(0xFF3D1A6E),
// //           elevation: 0,
// //           title: Text(
// //             widget.examTitle,
// //             style: const TextStyle(
// //                 color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),
// //             overflow: TextOverflow.ellipsis,
// //           ),
// //           leading: IconButton(
// //             icon: const Icon(Icons.close, color: Colors.white),
// //             onPressed: () async {
// //               final confirm = await showDialog<bool>(
// //                 context: context,
// //                 builder: (ctx) => AlertDialog(
// //                   shape: RoundedRectangleBorder(
// //                       borderRadius: BorderRadius.circular(16)),
// //                   title: const Text('Exit Exam?',
// //                       style: TextStyle(
// //                           fontWeight: FontWeight.bold,
// //                           color: Color(0xFF1A1035))),
// //                   content: const Text(
// //                       'Your progress will be lost. Are you sure you want to exit?'),
// //                   actions: [
// //                     TextButton(
// //                       onPressed: () => Navigator.pop(ctx, false),
// //                       child: const Text('Stay',
// //                           style: TextStyle(color: Color(0xFF3D1A6E))),
// //                     ),
// //                     ElevatedButton(
// //                       onPressed: () => Navigator.pop(ctx, true),
// //                       style: ElevatedButton.styleFrom(
// //                           backgroundColor: const Color(0xFFC62828)),
// //                       child: const Text('Exit',
// //                           style: TextStyle(color: Colors.white)),
// //                     ),
// //                   ],
// //                 ),
// //               );
// //               if (confirm == true && mounted) {
// //                 _timer?.cancel();
// //                 Navigator.pop(context, true);
// //               }
// //             },
// //           ),
// //           actions: [
// //             Container(
// //               margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
// //               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
// //               decoration: BoxDecoration(
// //                 color: _timerColor.withOpacity(0.15),
// //                 borderRadius: BorderRadius.circular(20),
// //                 border: Border.all(color: _timerColor.withOpacity(0.4)),
// //               ),
// //               child: Row(
// //                 children: [
// //                   Icon(Icons.timer, color: _timerColor, size: 14),
// //                   const SizedBox(width: 4),
// //                   Text(
// //                     _timerDisplay,
// //                     style: TextStyle(
// //                       color: _timerColor,
// //                       fontWeight: FontWeight.bold,
// //                       fontSize: 13,
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //         body: _isLoading
// //             ? const Center(
// //                 child: Column(
// //                   mainAxisAlignment: MainAxisAlignment.center,
// //                   children: [
// //                     CircularProgressIndicator(color: Color(0xFF3D1A6E)),
// //                     SizedBox(height: 16),
// //                     Text('Loading questions...',
// //                         style: TextStyle(color: Colors.grey)),
// //                   ],
// //                 ),
// //               )
// //             : _error != null
// //                 ? Center(
// //                     child: Padding(
// //                       padding: const EdgeInsets.all(30),
// //                       child: Column(
// //                         mainAxisAlignment: MainAxisAlignment.center,
// //                         children: [
// //                           const Icon(Icons.error_outline,
// //                               color: Colors.red, size: 48),
// //                           const SizedBox(height: 12),
// //                           Text(_error!,
// //                               textAlign: TextAlign.center,
// //                               style: const TextStyle(color: Colors.red)),
// //                           const SizedBox(height: 16),
// //                           ElevatedButton(
// //                             onPressed: () => Navigator.pop(context, true),
// //                             style: ElevatedButton.styleFrom(
// //                                 backgroundColor: const Color(0xFF3D1A6E)),
// //                             child: const Text('Back to Exams',
// //                                 style: TextStyle(color: Colors.white)),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                   )
// //                 : _questions.isEmpty
// //                     ? const Center(
// //                         child: Text(
// //                           'No questions available for this exam.',
// //                           style: TextStyle(color: Colors.grey, fontSize: 14),
// //                         ),
// //                       )
// //                     : Column(
// //                         children: [
// //                           _ProgressBar(
// //                             current: _selectedAnswers.length,
// //                             total: _questions.length,
// //                             currentIndex: _currentIndex,
// //                           ),
// //                           Expanded(
// //                             child: SingleChildScrollView(
// //                               padding: const EdgeInsets.all(16),
// //                               child: _QuestionCard(
// //                                 question: _questions[_currentIndex],
// //                                 questionNumber: _currentIndex + 1,
// //                                 totalQuestions: _questions.length,
// //                                 selectedAnswer: _selectedAnswers[_currentIndex],
// //                                 onAnswerSelected: (answer) {
// //                                   setState(() {
// //                                     _selectedAnswers[_currentIndex] = answer;
// //                                   });
// //                                 },
// //                               ),
// //                             ),
// //                           ),
// //                           _NavigationBar(
// //                             currentIndex: _currentIndex,
// //                             totalQuestions: _questions.length,
// //                             isSubmitting: _isSubmitting,
// //                             answeredCount: _selectedAnswers.length,
// //                             onPrevious: _currentIndex > 0
// //                                 ? () => setState(() => _currentIndex--)
// //                                 : null,
// //                             onNext: _currentIndex < _questions.length - 1
// //                                 ? () => setState(() => _currentIndex++)
// //                                 : null,
// //                             onSubmit: () => _submitExam(),
// //                           ),
// //                         ],
// //                       ),
// //       ),
// //     );
// //   }
// // }

// // // ─────────────────────────────────────────────
// // // PROGRESS BAR
// // // ─────────────────────────────────────────────
// // class _ProgressBar extends StatelessWidget {
// //   final int current;
// //   final int total;
// //   final int currentIndex;

// //   const _ProgressBar({
// //     required this.current,
// //     required this.total,
// //     required this.currentIndex,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     final progress = total == 0 ? 0.0 : current / total;
// //     return Container(
// //       color: const Color(0xFF3D1A6E),
// //       padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Row(
// //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //             children: [
// //               Text(
// //                 'Question ${currentIndex + 1} of $total',
// //                 style: const TextStyle(color: Colors.white70, fontSize: 11),
// //               ),
// //               Text(
// //                 '$current answered',
// //                 style: const TextStyle(color: Colors.white70, fontSize: 11),
// //               ),
// //             ],
// //           ),
// //           const SizedBox(height: 6),
// //           ClipRRect(
// //             borderRadius: BorderRadius.circular(10),
// //             child: LinearProgressIndicator(
// //               value: progress,
// //               backgroundColor: Colors.white.withOpacity(0.2),
// //               valueColor:
// //                   const AlwaysStoppedAnimation<Color>(Color(0xFF00D9A3)),
// //               minHeight: 6,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // ─────────────────────────────────────────────
// // // QUESTION CARD
// // // ─────────────────────────────────────────────
// // class _QuestionCard extends StatelessWidget {
// //   final QuestionModel question;
// //   final int questionNumber;
// //   final int totalQuestions;
// //   final String? selectedAnswer;
// //   final ValueChanged<String> onAnswerSelected;

// //   const _QuestionCard({
// //     required this.question,
// //     required this.questionNumber,
// //     required this.totalQuestions,
// //     required this.selectedAnswer,
// //     required this.onAnswerSelected,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         Container(
// //           width: double.infinity,
// //           padding: const EdgeInsets.all(16),
// //           decoration: BoxDecoration(
// //             color: Colors.white,
// //             borderRadius: BorderRadius.circular(14),
// //             boxShadow: [
// //               BoxShadow(
// //                 color: Colors.black.withOpacity(0.06),
// //                 blurRadius: 8,
// //                 offset: const Offset(0, 3),
// //               ),
// //             ],
// //           ),
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               Container(
// //                 padding:
// //                     const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
// //                 decoration: BoxDecoration(
// //                   color: const Color(0xFFEDE7F6),
// //                   borderRadius: BorderRadius.circular(20),
// //                 ),
// //                 child: Text(
// //                   'Q$questionNumber',
// //                   style: const TextStyle(
// //                     fontSize: 11,
// //                     fontWeight: FontWeight.bold,
// //                     color: Color(0xFF3D1A6E),
// //                   ),
// //                 ),
// //               ),
// //               const SizedBox(height: 12),
// //               Text(
// //                 question.questionText,
// //                 style: const TextStyle(
// //                   fontSize: 15,
// //                   fontWeight: FontWeight.w600,
// //                   color: Color(0xFF1A1035),
// //                   height: 1.5,
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //         const SizedBox(height: 14),
// //         ...question.options.asMap().entries.map((entry) {
// //           final idx = entry.key;
// //           final option = entry.value;
// //           final isSelected = selectedAnswer == option;
// //           final label = String.fromCharCode(65 + idx);

// //           return GestureDetector(
// //             onTap: () => onAnswerSelected(option),
// //             child: Container(
// //               margin: const EdgeInsets.only(bottom: 10),
// //               padding: const EdgeInsets.all(14),
// //               decoration: BoxDecoration(
// //                 color: isSelected ? const Color(0xFF3D1A6E) : Colors.white,
// //                 borderRadius: BorderRadius.circular(12),
// //                 border: Border.all(
// //                   color: isSelected
// //                       ? const Color(0xFF3D1A6E)
// //                       : Colors.grey.shade200,
// //                   width: isSelected ? 2 : 1,
// //                 ),
// //                 boxShadow: [
// //                   BoxShadow(
// //                     color: Colors.black.withOpacity(0.04),
// //                     blurRadius: 6,
// //                     offset: const Offset(0, 2),
// //                   ),
// //                 ],
// //               ),
// //               child: Row(
// //                 children: [
// //                   Container(
// //                     width: 28,
// //                     height: 28,
// //                     decoration: BoxDecoration(
// //                       color: isSelected
// //                           ? Colors.white.withOpacity(0.2)
// //                           : const Color(0xFFEDE7F6),
// //                       shape: BoxShape.circle,
// //                     ),
// //                     child: Center(
// //                       child: Text(
// //                         label,
// //                         style: TextStyle(
// //                           fontSize: 12,
// //                           fontWeight: FontWeight.bold,
// //                           color: isSelected
// //                               ? Colors.white
// //                               : const Color(0xFF3D1A6E),
// //                         ),
// //                       ),
// //                     ),
// //                   ),
// //                   const SizedBox(width: 12),
// //                   Expanded(
// //                     child: Text(
// //                       option,
// //                       style: TextStyle(
// //                         fontSize: 13,
// //                         color: isSelected
// //                             ? Colors.white
// //                             : const Color(0xFF1A1035),
// //                         fontWeight: isSelected
// //                             ? FontWeight.w600
// //                             : FontWeight.normal,
// //                       ),
// //                     ),
// //                   ),
// //                   if (isSelected)
// //                     const Icon(Icons.check_circle,
// //                         color: Colors.white, size: 18),
// //                 ],
// //               ),
// //             ),
// //           );
// //         }),
// //       ],
// //     );
// //   }
// // }

// // // ─────────────────────────────────────────────
// // // NAVIGATION BAR
// // // ─────────────────────────────────────────────
// // class _NavigationBar extends StatelessWidget {
// //   final int currentIndex;
// //   final int totalQuestions;
// //   final bool isSubmitting;
// //   final int answeredCount;
// //   final VoidCallback? onPrevious;
// //   final VoidCallback? onNext;
// //   final VoidCallback onSubmit;

// //   const _NavigationBar({
// //     required this.currentIndex,
// //     required this.totalQuestions,
// //     required this.isSubmitting,
// //     required this.answeredCount,
// //     required this.onPrevious,
// //     required this.onNext,
// //     required this.onSubmit,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     final isLast = currentIndex == totalQuestions - 1;

// //     return Container(
// //       padding: const EdgeInsets.all(14),
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         boxShadow: [
// //           BoxShadow(
// //             color: Colors.black.withOpacity(0.08),
// //             blurRadius: 10,
// //             offset: const Offset(0, -3),
// //           ),
// //         ],
// //       ),
// //       child: Row(
// //         children: [
// //           if (onPrevious != null)
// //             OutlinedButton.icon(
// //               onPressed: onPrevious,
// //               icon: const Icon(Icons.arrow_back_ios, size: 13),
// //               label: const Text('Prev', style: TextStyle(fontSize: 13)),
// //               style: OutlinedButton.styleFrom(
// //                 foregroundColor: const Color(0xFF3D1A6E),
// //                 side: const BorderSide(color: Color(0xFF3D1A6E)),
// //                 padding:
// //                     const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
// //                 shape: RoundedRectangleBorder(
// //                     borderRadius: BorderRadius.circular(10)),
// //               ),
// //             ),
// //           const Spacer(),
// //           isLast
// //               ? ElevatedButton.icon(
// //                   onPressed: isSubmitting ? null : onSubmit,
// //                   icon: isSubmitting
// //                       ? const SizedBox(
// //                           width: 14,
// //                           height: 14,
// //                           child: CircularProgressIndicator(
// //                               strokeWidth: 2, color: Colors.white),
// //                         )
// //                       : const Icon(Icons.send, size: 15),
// //                   label: Text(
// //                     isSubmitting ? 'Submitting...' : 'Submit Exam',
// //                     style: const TextStyle(
// //                         fontSize: 13, fontWeight: FontWeight.bold),
// //                   ),
// //                   style: ElevatedButton.styleFrom(
// //                     backgroundColor: const Color(0xFF3D1A6E),
// //                     foregroundColor: Colors.white,
// //                     padding: const EdgeInsets.symmetric(
// //                         horizontal: 20, vertical: 12),
// //                     shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(10)),
// //                   ),
// //                 )
// //               : ElevatedButton.icon(
// //                   onPressed: onNext,
// //                   icon: const Icon(Icons.arrow_forward_ios, size: 13),
// //                   label:
// //                       const Text('Next', style: TextStyle(fontSize: 13)),
// //                   style: ElevatedButton.styleFrom(
// //                     backgroundColor: const Color(0xFF3D1A6E),
// //                     foregroundColor: Colors.white,
// //                     padding: const EdgeInsets.symmetric(
// //                         horizontal: 20, vertical: 12),
// //                     shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(10)),
// //                   ),
// //                 ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // ─────────────────────────────────────────────
// // // EXAM RESULT SCREEN
// // // ─────────────────────────────────────────────
// // class ExamResultScreen extends StatelessWidget {
// //   final String examTitle;
// //   final int score;
// //   final int totalMarks;
// //   final int passingMarks;
// //   final bool passed;
// //   final int totalQuestions;
// //   final int correctAnswers;
// //   final int attemptsLeft;

// //   const ExamResultScreen({
// //     super.key,
// //     required this.examTitle,
// //     required this.score,
// //     required this.totalMarks,
// //     required this.passingMarks,
// //     required this.passed,
// //     required this.totalQuestions,
// //     required this.correctAnswers,
// //     required this.attemptsLeft,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     final percentage = totalMarks == 0 ? 0.0 : (score / totalMarks * 100);

// //     return Scaffold(
// //       backgroundColor: const Color(0xFFF0F2F8),
// //       body: WillPopScope(
// //         onWillPop: () async {
// //           // When back button is pressed, go back to MockExamsScreen
// //           Navigator.pop(context);
// //           return false;
// //         },
// //         child: SafeArea(
// //           child: SingleChildScrollView(
// //             padding: const EdgeInsets.all(20),
// //             child: Column(
// //               mainAxisAlignment: MainAxisAlignment.center,
// //               children: [
// //                 const SizedBox(height: 20),
// //                 // Result Icon
// //                 Container(
// //                   width: 100,
// //                   height: 100,
// //                   decoration: BoxDecoration(
// //                     color: passed
// //                         ? const Color(0xFFE8F5E9)
// //                         : const Color(0xFFFFEBEE),
// //                     shape: BoxShape.circle,
// //                   ),
// //                   child: Icon(
// //                     passed ? Icons.emoji_events : Icons.cancel,
// //                     size: 50,
// //                     color: passed
// //                         ? const Color(0xFF2E7D32)
// //                         : const Color(0xFFC62828),
// //                   ),
// //                 ),
// //                 const SizedBox(height: 20),

// //                 Text(
// //                   passed ? '🎉 Exam Cleared!' : '😔 Exam Failed',
// //                   style: TextStyle(
// //                     fontSize: 24,
// //                     fontWeight: FontWeight.bold,
// //                     color: passed
// //                         ? const Color(0xFF2E7D32)
// //                         : const Color(0xFFC62828),
// //                   ),
// //                 ),
// //                 const SizedBox(height: 8),
// //                 Text(
// //                   examTitle,
// //                   style: const TextStyle(
// //                       fontSize: 14,
// //                       color: Colors.grey,
// //                       fontWeight: FontWeight.w500),
// //                   textAlign: TextAlign.center,
// //                 ),
// //                 const SizedBox(height: 28),

// //                 // Score Card
// //                 Container(
// //                   width: double.infinity,
// //                   padding: const EdgeInsets.all(20),
// //                   decoration: BoxDecoration(
// //                     color: Colors.white,
// //                     borderRadius: BorderRadius.circular(16),
// //                     boxShadow: [
// //                       BoxShadow(
// //                         color: Colors.black.withOpacity(0.06),
// //                         blurRadius: 10,
// //                         offset: const Offset(0, 4),
// //                       ),
// //                     ],
// //                   ),
// //                   child: Column(
// //                     children: [
// //                       Container(
// //                         width: 90,
// //                         height: 90,
// //                         decoration: BoxDecoration(
// //                           color: passed
// //                               ? const Color(0xFFE8F5E9)
// //                               : const Color(0xFFFFEBEE),
// //                           shape: BoxShape.circle,
// //                           border: Border.all(
// //                             color: passed
// //                                 ? const Color(0xFF2E7D32)
// //                                 : const Color(0xFFC62828),
// //                             width: 3,
// //                           ),
// //                         ),
// //                         child: Column(
// //                           mainAxisAlignment: MainAxisAlignment.center,
// //                           children: [
// //                             Text(
// //                               '$score',
// //                               style: TextStyle(
// //                                 fontSize: 26,
// //                                 fontWeight: FontWeight.bold,
// //                                 color: passed
// //                                     ? const Color(0xFF2E7D32)
// //                                     : const Color(0xFFC62828),
// //                               ),
// //                             ),
// //                             Text(
// //                               '/ $totalMarks',
// //                               style: const TextStyle(
// //                                   fontSize: 11, color: Colors.grey),
// //                             ),
// //                           ],
// //                         ),
// //                       ),
// //                       const SizedBox(height: 16),
// //                       Text(
// //                         '${percentage.toStringAsFixed(1)}%',
// //                         style: const TextStyle(
// //                           fontSize: 20,
// //                           fontWeight: FontWeight.bold,
// //                           color: Color(0xFF1A1035),
// //                         ),
// //                       ),
// //                       const SizedBox(height: 16),
// //                       const Divider(),
// //                       const SizedBox(height: 12),
// //                       Row(
// //                         mainAxisAlignment: MainAxisAlignment.spaceAround,
// //                         children: [
// //                           _ResultStat(
// //                             label: 'Correct',
// //                             value: '$correctAnswers',
// //                             color: const Color(0xFF2E7D32),
// //                           ),
// //                           _ResultStat(
// //                             label: 'Wrong',
// //                             value: '${totalQuestions - correctAnswers}',
// //                             color: const Color(0xFFC62828),
// //                           ),
// //                           _ResultStat(
// //                             label: 'Passing',
// //                             value: '$passingMarks',
// //                             color: const Color(0xFF3D1A6E),
// //                           ),
// //                         ],
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //                 const SizedBox(height: 20),

// //                 // 24-hour cooldown message if failed
// //                 if (!passed)
// //                   Container(
// //                     padding: const EdgeInsets.all(14),
// //                     decoration: BoxDecoration(
// //                       color: const Color(0xFFFFF3E0),
// //                       borderRadius: BorderRadius.circular(12),
// //                       border: Border.all(
// //                           color: const Color(0xFFE65100).withOpacity(0.3)),
// //                     ),
// //                     child: Row(
// //                       children: [
// //                         const Icon(Icons.access_time,
// //                             color: Color(0xFFE65100), size: 20),
// //                         const SizedBox(width: 10),
// //                         Expanded(
// //                           child: Text(
// //                             attemptsLeft > 0
// //                                 ? 'Come back after 24 hours. You have $attemptsLeft attempt(s) remaining.'
// //                                 : 'You have used all your attempts for this exam.',
// //                             style: const TextStyle(
// //                               fontSize: 12,
// //                               color: Color(0xFFE65100),
// //                               fontWeight: FontWeight.w500,
// //                             ),
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                 const SizedBox(height: 24),

// //                 // ✅ Back to Exams - Navigates directly to MockExamsScreen
// //                 SizedBox(
// //                   width: double.infinity,
// //                   child: ElevatedButton(
// //                     onPressed: () {
// //                       // Navigate back to MockExamsScreen
// //                       Navigator.pop(context);
// //                     },
// //                     style: ElevatedButton.styleFrom(
// //                       backgroundColor: const Color(0xFF3D1A6E),
// //                       padding: const EdgeInsets.symmetric(vertical: 14),
// //                       shape: RoundedRectangleBorder(
// //                           borderRadius: BorderRadius.circular(12)),
// //                     ),
// //                     child: const Text(
// //                       'Back to Exams',
// //                       style: TextStyle(
// //                         color: Colors.white,
// //                         fontSize: 15,
// //                         fontWeight: FontWeight.bold,
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //                 const SizedBox(height: 20),
// //               ],
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // ─────────────────────────────────────────────
// // // RESULT STAT WIDGET
// // // ─────────────────────────────────────────────
// // class _ResultStat extends StatelessWidget {
// //   final String label;
// //   final String value;
// //   final Color color;

// //   const _ResultStat({
// //     required this.label,
// //     required this.value,
// //     required this.color,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       children: [
// //         Text(
// //           value,
// //           style: TextStyle(
// //             fontSize: 20,
// //             fontWeight: FontWeight.bold,
// //             color: color,
// //           ),
// //         ),
// //         const SizedBox(height: 4),
// //         Text(
// //           label,
// //           style: const TextStyle(fontSize: 11, color: Colors.grey),
// //         ),
// //       ],
// //     );
// //   }
// // }


// import 'dart:async';
// import 'package:flutter/material.dart';
// import '../services/api_service.dart';

// // ─────────────────────────────────────────────
// // QUESTION MODEL
// // ─────────────────────────────────────────────
// class QuestionModel {
//   final String id;
//   final String questionText;
//   final List<String> options;
//   final String correctAnswer;

//   const QuestionModel({
//     required this.id,
//     required this.questionText,
//     required this.options,
//     required this.correctAnswer,
//   });

//   factory QuestionModel.fromJson(Map<String, dynamic> json) {
//     List<String> opts = [];
//     if (json['options'] is List) {
//       opts = (json['options'] as List).map((o) {
//         if (o is Map) return o['text']?.toString() ?? o.values.first.toString();
//         return o.toString();
//       }).toList();
//     }

//     return QuestionModel(
//       id: json['_id']?.toString() ?? '',
//       questionText: json['questionText']?.toString() ??
//           json['question']?.toString() ??
//           json['text']?.toString() ??
//           '',
//       options: opts,
//       correctAnswer: json['correctAnswer']?.toString() ??
//           json['correct_answer']?.toString() ??
//           '',
//     );
//   }
// }

// // ─────────────────────────────────────────────
// // EXAM ATTEMPT SCREEN
// // ─────────────────────────────────────────────
// class ExamAttemptScreen extends StatefulWidget {
//   final String examId;
//   final String examTitle;
//   final int durationMinutes;
//   final int totalMarks;
//   final int passingMarks;
//   final String userId;

//   const ExamAttemptScreen({
//     super.key,
//     required this.examId,
//     required this.examTitle,
//     required this.durationMinutes,
//     required this.totalMarks,
//     required this.passingMarks,
//     required this.userId,
//   });

//   @override
//   State<ExamAttemptScreen> createState() => _ExamAttemptScreenState();
// }

// class _ExamAttemptScreenState extends State<ExamAttemptScreen> {
//   List<QuestionModel> _questions = [];
//   Map<int, String> _selectedAnswers = {};
//   bool _isLoading = true;
//   bool _isSubmitting = false;
//   String? _error;
//   int _currentIndex = 0;

//   late int _secondsLeft;
//   Timer? _timer;

//   @override
//   void initState() {
//     super.initState();
//     _secondsLeft = widget.durationMinutes * 60;
//     _checkCooldownThenLoad();
//   }

//   Future<void> _checkCooldownThenLoad() async {
//     setState(() {
//       _isLoading = true;
//       _error = null;
//     });

//     if (widget.userId.isEmpty) {
//       debugPrint('⚠️ userId empty — skipping status check');
//       await _loadQuestions();
//       return;
//     }

//     try {
//       final dynamic res = await ApiService.get(
//         'attempts/status/${widget.userId}/${widget.examId}',
//       );

//       debugPrint('🔍 Status response: $res');

//       if (res is Map<String, dynamic>) {
//         final data = res['data'] as Map<String, dynamic>? ?? {};
//         final canAttempt = data['canAttempt'] as bool? ?? true;
//         final alreadyPassed = data['passed'] as bool? ?? false;
//         final attemptsLeft = (data['attemptsLeft'] as num?)?.toInt() ?? 0;
//         final cooldownInfo = data['cooldownInfo'] as Map<String, dynamic>? ?? {};
//         final hasCooldown = cooldownInfo['hasCooldown'] as bool? ?? false;
//         final hoursRemaining = cooldownInfo['hoursRemaining'];
//         final nextAttemptTimeStr = cooldownInfo['nextAttemptTime']?.toString();

//         if (alreadyPassed) {
//           if (!mounted) return;
//           setState(() {
//             _isLoading = false;
//             _error = '✅ You have already passed this exam!';
//           });
//           return;
//         }

//         if (hasCooldown || (!canAttempt && nextAttemptTimeStr != null)) {
//           String timeMsg = '${hoursRemaining ?? 24} hour(s)';
//           if (nextAttemptTimeStr != null) {
//             final nextTime = DateTime.tryParse(nextAttemptTimeStr)?.toLocal();
//             if (nextTime != null) {
//               final h = nextTime.hour.toString().padLeft(2, '0');
//               final m = nextTime.minute.toString().padLeft(2, '0');
//               timeMsg = '${hoursRemaining ?? 24} hour(s) - Available at: $h:$m';
//             }
//           }
//           if (!mounted) return;
//           setState(() {
//             _isLoading = false;
//             _error = '⏳ Cooldown Active! You must wait $timeMsg before retrying. Come back after the cooldown period.';
//           });
//           return;
//         }

//         if (!canAttempt && attemptsLeft == 0) {
//           if (!mounted) return;
//           setState(() {
//             _isLoading = false;
//             _error = '🚫 You have used all your attempts for this exam.';
//           });
//           return;
//         }

//         if (!canAttempt) {
//           if (!mounted) return;
//           setState(() {
//             _isLoading = false;
//             _error = '🚫 You cannot attempt this exam right now.';
//           });
//           return;
//         }
//       }

//       await _loadQuestions();
//     } catch (e) {
//       debugPrint('❌ Status check error: $e');
//       if (!mounted) return;
//       setState(() {
//         _isLoading = false;
//         _error = 'Failed to verify exam status. Please try again.';
//       });
//     }
//   }

//   @override
//   void dispose() {
//     _timer?.cancel();
//     super.dispose();
//   }

//   void _startTimer() {
//     _timer = Timer.periodic(const Duration(seconds: 1), (t) {
//       if (_secondsLeft <= 0) {
//         t.cancel();
//         _submitExam(autoSubmit: true);
//       } else {
//         setState(() => _secondsLeft--);
//       }
//     });
//   }

//   String get _timerDisplay {
//     final m = (_secondsLeft ~/ 60).toString().padLeft(2, '0');
//     final s = (_secondsLeft % 60).toString().padLeft(2, '0');
//     return '$m:$s';
//   }

//   Color get _timerColor {
//     if (_secondsLeft <= 60) return const Color(0xFFC62828);
//     if (_secondsLeft <= 300) return const Color(0xFFE65100);
//     return const Color(0xFF2E7D32);
//   }

//   Future<void> _loadQuestions() async {
//     setState(() {
//       _isLoading = true;
//       _error = null;
//     });

//     try {
//       final dynamic response =
//           await ApiService.get('questions/exam/${widget.examId}');

//       List<dynamic> questionList = [];

//       if (response is List) {
//         questionList = response;
//       } else if (response is Map<String, dynamic>) {
//         if (response['questions'] is List) {
//           questionList = response['questions'] as List;
//         } else if (response['data'] is List) {
//           questionList = response['data'] as List;
//         }
//       }

//       debugPrint('📋 Found ${questionList.length} questions');

//       final questions = questionList
//           .whereType<Map>()
//           .map((q) => QuestionModel.fromJson(Map<String, dynamic>.from(q)))
//           .toList();

//       if (!mounted) return;
//       setState(() {
//         _questions = questions;
//         _isLoading = false;
//       });

//       _startTimer();
//       debugPrint('✅ Loaded ${questions.length} questions');
//     } catch (e) {
//       debugPrint('❌ Error loading questions: $e');
//       if (!mounted) return;
//       setState(() {
//         _error = 'Failed to load questions. Please try again.';
//         _isLoading = false;
//       });
//     }
//   }

//   Future<void> _submitExam({bool autoSubmit = false}) async {
//     if (_isSubmitting) return;
//     _timer?.cancel();

//     if (!autoSubmit && _selectedAnswers.length < _questions.length) {
//       final unanswered = _questions.length - _selectedAnswers.length;
//       final confirm = await showDialog<bool>(
//         context: context,
//         builder: (ctx) => AlertDialog(
//           shape:
//               RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//           title: const Text('Submit Exam?',
//               style: TextStyle(
//                   fontWeight: FontWeight.bold, color: Color(0xFF1A1035))),
//           content: Text(
//             'You have $unanswered unanswered question(s). Are you sure you want to submit?',
//             style: const TextStyle(fontSize: 14),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(ctx, false),
//               child: const Text('Cancel',
//                   style: TextStyle(color: Color(0xFF6B7280))),
//             ),
//             ElevatedButton(
//               onPressed: () => Navigator.pop(ctx, true),
//               style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFF3D1A6E)),
//               child: const Text('Submit',
//                   style: TextStyle(color: Colors.white)),
//             ),
//           ],
//         ),
//       );
//       if (confirm != true) {
//         _startTimer();
//         return;
//       }
//     }

//     setState(() => _isSubmitting = true);

//     int correctCount = 0;
//     final List<Map<String, dynamic>> answersPayload = [];

//     for (int i = 0; i < _questions.length; i++) {
//       final question = _questions[i];
//       final selectedOption = _selectedAnswers[i] ?? '';
//       final correctAnswer = question.correctAnswer;

//       final isCorrect = selectedOption.trim().toLowerCase() ==
//           correctAnswer.trim().toLowerCase();
//       if (isCorrect) correctCount++;

//       answersPayload.add({
//         'questionId': question.id,
//         'selectedOption': selectedOption,
//       });
//     }

//     final localScoreEstimate = _questions.isEmpty
//         ? 0
//         : (correctCount / _questions.length * widget.totalMarks).round();

//     int finalScore = localScoreEstimate;
//     bool finalPassed = localScoreEstimate >= widget.passingMarks;
//     int attemptsLeft = 0;

//     try {
//       final response = await ApiService.post('attempts', {
//         'userId': widget.userId,
//         'examId': widget.examId,
//         'answers': answersPayload,
//       });

//       if (response is Map<String, dynamic>) {
//         final data = response['data'] as Map<String, dynamic>? ?? {};
//         finalScore = (data['score'] as num?)?.toInt() ?? localScoreEstimate;
//         finalPassed = data['passed'] as bool? ?? finalPassed;
//         attemptsLeft = (data['attemptsLeft'] as num?)?.toInt() ?? 0;
//       }
//       debugPrint('✅ Attempt submitted — Score: $finalScore, Passed: $finalPassed');
//     } catch (e) {
//       debugPrint('⚠️ Submit failed: $e — showing local result');
//     }

//     if (!mounted) return;
//     setState(() => _isSubmitting = false);

//     // ✅ Use pushReplacement so ExamResultScreen replaces ExamAttemptScreen.
//     // When user taps "Back to Exams" on result screen, it pops back to
//     // MockExamsScreen directly with result=true.
//     await Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(
//         builder: (_) => ExamResultScreen(
//           examTitle: widget.examTitle,
//           score: finalScore,
//           totalMarks: widget.totalMarks,
//           passingMarks: widget.passingMarks,
//           passed: finalPassed,
//           totalQuestions: _questions.length,
//           correctAnswers: correctCount,
//           attemptsLeft: attemptsLeft,
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         final confirm = await showDialog<bool>(
//           context: context,
//           builder: (ctx) => AlertDialog(
//             shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(16)),
//             title: const Text('Exit Exam?',
//                 style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xFF1A1035))),
//             content: const Text(
//                 'Your progress will be lost. Are you sure you want to exit?'),
//             actions: [
//               TextButton(
//                 onPressed: () => Navigator.pop(ctx, false),
//                 child: const Text('Stay',
//                     style: TextStyle(color: Color(0xFF3D1A6E))),
//               ),
//               ElevatedButton(
//                 onPressed: () => Navigator.pop(ctx, true),
//                 style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFFC62828)),
//                 child: const Text('Exit',
//                     style: TextStyle(color: Colors.white)),
//               ),
//             ],
//           ),
//         );
//         if (confirm == true) {
//           _timer?.cancel();
//           Navigator.pop(context, true);
//           return false;
//         }
//         return false;
//       },
//       child: Scaffold(
//         backgroundColor: const Color(0xFFF0F2F8),
//         appBar: AppBar(
//           backgroundColor: const Color(0xFF3D1A6E),
//           elevation: 0,
//           title: Text(
//             widget.examTitle,
//             style: const TextStyle(
//                 color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),
//             overflow: TextOverflow.ellipsis,
//           ),
//           leading: IconButton(
//             icon: const Icon(Icons.close, color: Colors.white),
//             onPressed: () async {
//               final confirm = await showDialog<bool>(
//                 context: context,
//                 builder: (ctx) => AlertDialog(
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(16)),
//                   title: const Text('Exit Exam?',
//                       style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           color: Color(0xFF1A1035))),
//                   content: const Text(
//                       'Your progress will be lost. Are you sure you want to exit?'),
//                   actions: [
//                     TextButton(
//                       onPressed: () => Navigator.pop(ctx, false),
//                       child: const Text('Stay',
//                           style: TextStyle(color: Color(0xFF3D1A6E))),
//                     ),
//                     ElevatedButton(
//                       onPressed: () => Navigator.pop(ctx, true),
//                       style: ElevatedButton.styleFrom(
//                           backgroundColor: const Color(0xFFC62828)),
//                       child: const Text('Exit',
//                           style: TextStyle(color: Colors.white)),
//                     ),
//                   ],
//                 ),
//               );
//               if (confirm == true && mounted) {
//                 _timer?.cancel();
//                 Navigator.pop(context, true);
//               }
//             },
//           ),
//           actions: [
//             Container(
//               margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
//               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//               decoration: BoxDecoration(
//                 color: _timerColor.withOpacity(0.15),
//                 borderRadius: BorderRadius.circular(20),
//                 border: Border.all(color: _timerColor.withOpacity(0.4)),
//               ),
//               child: Row(
//                 children: [
//                   Icon(Icons.timer, color: _timerColor, size: 14),
//                   const SizedBox(width: 4),
//                   Text(
//                     _timerDisplay,
//                     style: TextStyle(
//                       color: _timerColor,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 13,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//         body: _isLoading
//             ? const Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     CircularProgressIndicator(color: Color(0xFF3D1A6E)),
//                     SizedBox(height: 16),
//                     Text('Loading questions...',
//                         style: TextStyle(color: Colors.grey)),
//                   ],
//                 ),
//               )
//             : _error != null
//                 ? Center(
//                     child: Padding(
//                       padding: const EdgeInsets.all(30),
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           const Icon(Icons.error_outline,
//                               color: Colors.red, size: 48),
//                           const SizedBox(height: 12),
//                           Text(_error!,
//                               textAlign: TextAlign.center,
//                               style: const TextStyle(color: Colors.red)),
//                           const SizedBox(height: 16),
//                           ElevatedButton(
//                             onPressed: () => Navigator.pop(context, true),
//                             style: ElevatedButton.styleFrom(
//                                 backgroundColor: const Color(0xFF3D1A6E)),
//                             child: const Text('Back to Exams',
//                                 style: TextStyle(color: Colors.white)),
//                           ),
//                         ],
//                       ),
//                     ),
//                   )
//                 : _questions.isEmpty
//                     ? const Center(
//                         child: Text(
//                           'No questions available for this exam.',
//                           style: TextStyle(color: Colors.grey, fontSize: 14),
//                         ),
//                       )
//                     : Column(
//                         children: [
//                           _ProgressBar(
//                             current: _selectedAnswers.length,
//                             total: _questions.length,
//                             currentIndex: _currentIndex,
//                           ),
//                           Expanded(
//                             child: SingleChildScrollView(
//                               padding: const EdgeInsets.all(16),
//                               child: _QuestionCard(
//                                 question: _questions[_currentIndex],
//                                 questionNumber: _currentIndex + 1,
//                                 totalQuestions: _questions.length,
//                                 selectedAnswer: _selectedAnswers[_currentIndex],
//                                 onAnswerSelected: (answer) {
//                                   setState(() {
//                                     _selectedAnswers[_currentIndex] = answer;
//                                   });
//                                 },
//                               ),
//                             ),
//                           ),
//                           _NavigationBar(
//                             currentIndex: _currentIndex,
//                             totalQuestions: _questions.length,
//                             isSubmitting: _isSubmitting,
//                             answeredCount: _selectedAnswers.length,
//                             onPrevious: _currentIndex > 0
//                                 ? () => setState(() => _currentIndex--)
//                                 : null,
//                             onNext: _currentIndex < _questions.length - 1
//                                 ? () => setState(() => _currentIndex++)
//                                 : null,
//                             onSubmit: () => _submitExam(),
//                           ),
//                         ],
//                       ),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────
// // PROGRESS BAR
// // ─────────────────────────────────────────────
// class _ProgressBar extends StatelessWidget {
//   final int current;
//   final int total;
//   final int currentIndex;

//   const _ProgressBar({
//     required this.current,
//     required this.total,
//     required this.currentIndex,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final progress = total == 0 ? 0.0 : current / total;
//     return Container(
//       color: const Color(0xFF3D1A6E),
//       padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 'Question ${currentIndex + 1} of $total',
//                 style: const TextStyle(color: Colors.white70, fontSize: 11),
//               ),
//               Text(
//                 '$current answered',
//                 style: const TextStyle(color: Colors.white70, fontSize: 11),
//               ),
//             ],
//           ),
//           const SizedBox(height: 6),
//           ClipRRect(
//             borderRadius: BorderRadius.circular(10),
//             child: LinearProgressIndicator(
//               value: progress,
//               backgroundColor: Colors.white.withOpacity(0.2),
//               valueColor:
//                   const AlwaysStoppedAnimation<Color>(Color(0xFF00D9A3)),
//               minHeight: 6,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────
// // QUESTION CARD
// // ─────────────────────────────────────────────
// class _QuestionCard extends StatelessWidget {
//   final QuestionModel question;
//   final int questionNumber;
//   final int totalQuestions;
//   final String? selectedAnswer;
//   final ValueChanged<String> onAnswerSelected;

//   const _QuestionCard({
//     required this.question,
//     required this.questionNumber,
//     required this.totalQuestions,
//     required this.selectedAnswer,
//     required this.onAnswerSelected,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Container(
//           width: double.infinity,
//           padding: const EdgeInsets.all(16),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(14),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.06),
//                 blurRadius: 8,
//                 offset: const Offset(0, 3),
//               ),
//             ],
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Container(
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFFEDE7F6),
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: Text(
//                   'Q$questionNumber',
//                   style: const TextStyle(
//                     fontSize: 11,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xFF3D1A6E),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 12),
//               Text(
//                 question.questionText,
//                 style: const TextStyle(
//                   fontSize: 15,
//                   fontWeight: FontWeight.w600,
//                   color: Color(0xFF1A1035),
//                   height: 1.5,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 14),
//         ...question.options.asMap().entries.map((entry) {
//           final idx = entry.key;
//           final option = entry.value;
//           final isSelected = selectedAnswer == option;
//           final label = String.fromCharCode(65 + idx);

//           return GestureDetector(
//             onTap: () => onAnswerSelected(option),
//             child: Container(
//               margin: const EdgeInsets.only(bottom: 10),
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color: isSelected ? const Color(0xFF3D1A6E) : Colors.white,
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(
//                   color: isSelected
//                       ? const Color(0xFF3D1A6E)
//                       : Colors.grey.shade200,
//                   width: isSelected ? 2 : 1,
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.04),
//                     blurRadius: 6,
//                     offset: const Offset(0, 2),
//                   ),
//                 ],
//               ),
//               child: Row(
//                 children: [
//                   Container(
//                     width: 28,
//                     height: 28,
//                     decoration: BoxDecoration(
//                       color: isSelected
//                           ? Colors.white.withOpacity(0.2)
//                           : const Color(0xFFEDE7F6),
//                       shape: BoxShape.circle,
//                     ),
//                     child: Center(
//                       child: Text(
//                         label,
//                         style: TextStyle(
//                           fontSize: 12,
//                           fontWeight: FontWeight.bold,
//                           color: isSelected
//                               ? Colors.white
//                               : const Color(0xFF3D1A6E),
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: Text(
//                       option,
//                       style: TextStyle(
//                         fontSize: 13,
//                         color: isSelected
//                             ? Colors.white
//                             : const Color(0xFF1A1035),
//                         fontWeight: isSelected
//                             ? FontWeight.w600
//                             : FontWeight.normal,
//                       ),
//                     ),
//                   ),
//                   if (isSelected)
//                     const Icon(Icons.check_circle,
//                         color: Colors.white, size: 18),
//                 ],
//               ),
//             ),
//           );
//         }),
//       ],
//     );
//   }
// }

// // ─────────────────────────────────────────────
// // NAVIGATION BAR
// // ─────────────────────────────────────────────
// class _NavigationBar extends StatelessWidget {
//   final int currentIndex;
//   final int totalQuestions;
//   final bool isSubmitting;
//   final int answeredCount;
//   final VoidCallback? onPrevious;
//   final VoidCallback? onNext;
//   final VoidCallback onSubmit;

//   const _NavigationBar({
//     required this.currentIndex,
//     required this.totalQuestions,
//     required this.isSubmitting,
//     required this.answeredCount,
//     required this.onPrevious,
//     required this.onNext,
//     required this.onSubmit,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final isLast = currentIndex == totalQuestions - 1;

//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.08),
//             blurRadius: 10,
//             offset: const Offset(0, -3),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           if (onPrevious != null)
//             OutlinedButton.icon(
//               onPressed: onPrevious,
//               icon: const Icon(Icons.arrow_back_ios, size: 13),
//               label: const Text('Prev', style: TextStyle(fontSize: 13)),
//               style: OutlinedButton.styleFrom(
//                 foregroundColor: const Color(0xFF3D1A6E),
//                 side: const BorderSide(color: Color(0xFF3D1A6E)),
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//                 shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10)),
//               ),
//             ),
//           const Spacer(),
//           isLast
//               ? ElevatedButton.icon(
//                   onPressed: isSubmitting ? null : onSubmit,
//                   icon: isSubmitting
//                       ? const SizedBox(
//                           width: 14,
//                           height: 14,
//                           child: CircularProgressIndicator(
//                               strokeWidth: 2, color: Colors.white),
//                         )
//                       : const Icon(Icons.send, size: 15),
//                   label: Text(
//                     isSubmitting ? 'Submitting...' : 'Submit Exam',
//                     style: const TextStyle(
//                         fontSize: 13, fontWeight: FontWeight.bold),
//                   ),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFF3D1A6E),
//                     foregroundColor: Colors.white,
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 20, vertical: 12),
//                     shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10)),
//                   ),
//                 )
//               : ElevatedButton.icon(
//                   onPressed: onNext,
//                   icon: const Icon(Icons.arrow_forward_ios, size: 13),
//                   label:
//                       const Text('Next', style: TextStyle(fontSize: 13)),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFF3D1A6E),
//                     foregroundColor: Colors.white,
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 20, vertical: 12),
//                     shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10)),
//                   ),
//                 ),
//         ],
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────
// // EXAM RESULT SCREEN
// // ─────────────────────────────────────────────
// class ExamResultScreen extends StatelessWidget {
//   final String examTitle;
//   final int score;
//   final int totalMarks;
//   final int passingMarks;
//   final bool passed;
//   final int totalQuestions;
//   final int correctAnswers;
//   final int attemptsLeft;

//   const ExamResultScreen({
//     super.key,
//     required this.examTitle,
//     required this.score,
//     required this.totalMarks,
//     required this.passingMarks,
//     required this.passed,
//     required this.totalQuestions,
//     required this.correctAnswers,
//     required this.attemptsLeft,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final percentage = totalMarks == 0 ? 0.0 : (score / totalMarks * 100);

//     return Scaffold(
//       backgroundColor: const Color(0xFFF0F2F8),
//       body: WillPopScope(
//         onWillPop: () async {
//           Navigator.pop(context, true);
//           return false;
//         },
//         child: SafeArea(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.all(20),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const SizedBox(height: 20),
//                 // Result Icon
//                 Container(
//                   width: 100,
//                   height: 100,
//                   decoration: BoxDecoration(
//                     color: passed
//                         ? const Color(0xFFE8F5E9)
//                         : const Color(0xFFFFEBEE),
//                     shape: BoxShape.circle,
//                   ),
//                   child: Icon(
//                     passed ? Icons.emoji_events : Icons.cancel,
//                     size: 50,
//                     color: passed
//                         ? const Color(0xFF2E7D32)
//                         : const Color(0xFFC62828),
//                   ),
//                 ),
//                 const SizedBox(height: 20),

//                 Text(
//                   passed ? '🎉 Exam Cleared!' : '😔 Exam Failed',
//                   style: TextStyle(
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                     color: passed
//                         ? const Color(0xFF2E7D32)
//                         : const Color(0xFFC62828),
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   examTitle,
//                   style: const TextStyle(
//                       fontSize: 14,
//                       color: Colors.grey,
//                       fontWeight: FontWeight.w500),
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 28),

//                 // Score Card
//                 Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.all(20),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(16),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.06),
//                         blurRadius: 10,
//                         offset: const Offset(0, 4),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     children: [
//                       Container(
//                         width: 90,
//                         height: 90,
//                         decoration: BoxDecoration(
//                           color: passed
//                               ? const Color(0xFFE8F5E9)
//                               : const Color(0xFFFFEBEE),
//                           shape: BoxShape.circle,
//                           border: Border.all(
//                             color: passed
//                                 ? const Color(0xFF2E7D32)
//                                 : const Color(0xFFC62828),
//                             width: 3,
//                           ),
//                         ),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text(
//                               '$score',
//                               style: TextStyle(
//                                 fontSize: 26,
//                                 fontWeight: FontWeight.bold,
//                                 color: passed
//                                     ? const Color(0xFF2E7D32)
//                                     : const Color(0xFFC62828),
//                               ),
//                             ),
//                             Text(
//                               '/ $totalMarks',
//                               style: const TextStyle(
//                                   fontSize: 11, color: Colors.grey),
//                             ),
//                           ],
//                         ),
//                       ),
//                       const SizedBox(height: 16),
//                       Text(
//                         '${percentage.toStringAsFixed(1)}%',
//                         style: const TextStyle(
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                           color: Color(0xFF1A1035),
//                         ),
//                       ),
//                       const SizedBox(height: 16),
//                       const Divider(),
//                       const SizedBox(height: 12),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceAround,
//                         children: [
//                           _ResultStat(
//                             label: 'Correct',
//                             value: '$correctAnswers',
//                             color: const Color(0xFF2E7D32),
//                           ),
//                           _ResultStat(
//                             label: 'Wrong',
//                             value: '${totalQuestions - correctAnswers}',
//                             color: const Color(0xFFC62828),
//                           ),
//                           _ResultStat(
//                             label: 'Passing',
//                             value: '$passingMarks',
//                             color: const Color(0xFF3D1A6E),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 20),

//                 // 24-hour cooldown message if failed
//                 if (!passed)
//                   Container(
//                     padding: const EdgeInsets.all(14),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFFFF3E0),
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(
//                           color: const Color(0xFFE65100).withOpacity(0.3)),
//                     ),
//                     child: Row(
//                       children: [
//                         const Icon(Icons.access_time,
//                             color: Color(0xFFE65100), size: 20),
//                         const SizedBox(width: 10),
//                         Expanded(
//                           child: Text(
//                             attemptsLeft > 0
//                                 ? 'Come back after 24 hours. You have $attemptsLeft attempt(s) remaining.'
//                                 : 'You have used all your attempts for this exam.',
//                             style: const TextStyle(
//                               fontSize: 12,
//                               color: Color(0xFFE65100),
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 const SizedBox(height: 24),

//                 // ✅ Back to Exams — pops result screen with true,
//                 // returns to MockExamsScreen which auto-refreshes
//                 SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     onPressed: () => Navigator.pop(context, true),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xFF3D1A6E),
//                       padding: const EdgeInsets.symmetric(vertical: 14),
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12)),
//                     ),
//                     child: const Text(
//                       'Back to Exams',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 15,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────
// // RESULT STAT WIDGET
// // ─────────────────────────────────────────────
// class _ResultStat extends StatelessWidget {
//   final String label;
//   final String value;
//   final Color color;

//   const _ResultStat({
//     required this.label,
//     required this.value,
//     required this.color,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Text(
//           value,
//           style: TextStyle(
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//             color: color,
//           ),
//         ),
//         const SizedBox(height: 4),
//         Text(
//           label,
//           style: const TextStyle(fontSize: 11, color: Colors.grey),
//         ),
//       ],
//     );
//   }
// }


import 'dart:async';
import 'package:flutter/material.dart';
import '../services/api_service.dart';

// ─────────────────────────────────────────────
// QUESTION MODEL
// ─────────────────────────────────────────────
class QuestionModel {
  final String id;
  final String questionText;
  final List<String> options;
  final String correctAnswer;

  const QuestionModel({
    required this.id,
    required this.questionText,
    required this.options,
    required this.correctAnswer,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    List<String> opts = [];
    if (json['options'] is List) {
      opts = (json['options'] as List).map((o) {
        if (o is Map)
          return o['text']?.toString() ??
              o.values.first.toString();
        return o.toString();
      }).toList();
    }

    return QuestionModel(
      id: json['_id']?.toString() ?? '',
      questionText: json['questionText']?.toString() ??
          json['question']?.toString() ??
          json['text']?.toString() ??
          '',
      options: opts,
      correctAnswer: json['correctAnswer']?.toString() ??
          json['correct_answer']?.toString() ??
          '',
    );
  }
}

// ─────────────────────────────────────────────
// EXAM ATTEMPT SCREEN
// ─────────────────────────────────────────────
class ExamAttemptScreen extends StatefulWidget {
  final String examId;
  final String examTitle;
  final int durationMinutes;
  final int totalMarks;
  final int passingMarks;
  final String userId;

  const ExamAttemptScreen({
    super.key,
    required this.examId,
    required this.examTitle,
    required this.durationMinutes,
    required this.totalMarks,
    required this.passingMarks,
    required this.userId,
  });

  @override
  State<ExamAttemptScreen> createState() =>
      _ExamAttemptScreenState();
}

class _ExamAttemptScreenState extends State<ExamAttemptScreen> {
  List<QuestionModel> _questions = [];
  Map<int, String> _selectedAnswers = {};
  bool _isLoading = true;
  bool _isSubmitting = false;
  String? _error;
  int _currentIndex = 0;

  late int _secondsLeft;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _secondsLeft = widget.durationMinutes * 60;
    _checkCooldownThenLoad();
  }

  Future<void> _checkCooldownThenLoad() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    if (widget.userId.isEmpty) {
      debugPrint('⚠️ userId empty — skipping status check');
      await _loadQuestions();
      return;
    }

    try {
      final dynamic res = await ApiService.get(
        'attempts/status/${widget.userId}/${widget.examId}',
      );

      debugPrint('🔍 Status response: $res');

      if (res is Map<String, dynamic>) {
        final data =
            res['data'] as Map<String, dynamic>? ?? {};
        final canAttempt =
            data['canAttempt'] as bool? ?? true;
        final alreadyPassed =
            data['passed'] as bool? ?? false;
        final attemptsLeft =
            (data['attemptsLeft'] as num?)?.toInt() ?? 0;
        final cooldownInfo =
            data['cooldownInfo'] as Map<String, dynamic>? ?? {};
        final hasCooldown =
            cooldownInfo['hasCooldown'] as bool? ?? false;
        final hoursRemaining = cooldownInfo['hoursRemaining'];
        final nextAttemptTimeStr =
            cooldownInfo['nextAttemptTime']?.toString();

        if (alreadyPassed) {
          if (!mounted) return;
          setState(() {
            _isLoading = false;
            _error = '✅ You have already passed this exam!';
          });
          return;
        }

        // ✅ ALL 3 ATTEMPTS EXHAUSTED — 24h block
        if (attemptsLeft == 0 &&
            (hasCooldown || !canAttempt)) {
          String timeMsg =
              '${hoursRemaining ?? 24} hour(s)';
          if (nextAttemptTimeStr != null) {
            final nextTime =
                DateTime.tryParse(nextAttemptTimeStr)
                    ?.toLocal();
            if (nextTime != null) {
              final h = nextTime.hour
                  .toString()
                  .padLeft(2, '0');
              final m = nextTime.minute
                  .toString()
                  .padLeft(2, '0');
              timeMsg =
                  '${hoursRemaining ?? 24} hour(s) — Available at $h:$m';
            }
          }
          if (!mounted) return;
          setState(() {
            _isLoading = false;
            _error =
                '🔒 All 3 attempts used!\n\nYou are locked out for 24 hours.\n⏳ Come back after $timeMsg.';
          });
          return;
        }

        // Regular cooldown (between attempts)
        if (hasCooldown ||
            (!canAttempt && nextAttemptTimeStr != null)) {
          String timeMsg =
              '${hoursRemaining ?? 24} hour(s)';
          if (nextAttemptTimeStr != null) {
            final nextTime =
                DateTime.tryParse(nextAttemptTimeStr)
                    ?.toLocal();
            if (nextTime != null) {
              final h = nextTime.hour
                  .toString()
                  .padLeft(2, '0');
              final m = nextTime.minute
                  .toString()
                  .padLeft(2, '0');
              timeMsg =
                  '${hoursRemaining ?? 24} hour(s) — Available at $h:$m';
            }
          }
          if (!mounted) return;
          setState(() {
            _isLoading = false;
            _error =
                '⏳ Cooldown Active!\nPlease wait $timeMsg before retrying.';
          });
          return;
        }

        if (!canAttempt && attemptsLeft == 0) {
          if (!mounted) return;
          setState(() {
            _isLoading = false;
            _error =
                '🚫 You have used all your attempts for this exam.';
          });
          return;
        }

        if (!canAttempt) {
          if (!mounted) return;
          setState(() {
            _isLoading = false;
            _error =
                '🚫 You cannot attempt this exam right now.';
          });
          return;
        }
      }

      await _loadQuestions();
    } catch (e) {
      debugPrint('❌ Status check error: $e');
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _error =
            'Failed to verify exam status. Please try again.';
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer =
        Timer.periodic(const Duration(seconds: 1), (t) {
      if (_secondsLeft <= 0) {
        t.cancel();
        _submitExam(autoSubmit: true);
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  String get _timerDisplay {
    final m =
        (_secondsLeft ~/ 60).toString().padLeft(2, '0');
    final s =
        (_secondsLeft % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  Color get _timerColor {
    if (_secondsLeft <= 60)
      return const Color(0xFFC62828);
    if (_secondsLeft <= 300)
      return const Color(0xFFE65100);
    return const Color(0xFF2E7D32);
  }

  Future<void> _loadQuestions() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final dynamic response =
          await ApiService.get('questions/exam/${widget.examId}');

      List<dynamic> questionList = [];
      if (response is List) {
        questionList = response;
      } else if (response is Map<String, dynamic>) {
        if (response['questions'] is List) {
          questionList = response['questions'] as List;
        } else if (response['data'] is List) {
          questionList = response['data'] as List;
        }
      }

      debugPrint('📋 Found ${questionList.length} questions');

      final questions = questionList
          .whereType<Map>()
          .map((q) =>
              QuestionModel.fromJson(Map<String, dynamic>.from(q)))
          .toList();

      if (!mounted) return;
      setState(() {
        _questions = questions;
        _isLoading = false;
      });

      _startTimer();
      debugPrint('✅ Loaded ${questions.length} questions');
    } catch (e) {
      debugPrint('❌ Error loading questions: $e');
      if (!mounted) return;
      setState(() {
        _error = 'Failed to load questions. Please try again.';
        _isLoading = false;
      });
    }
  }

  Future<void> _submitExam({bool autoSubmit = false}) async {
    if (_isSubmitting) return;
    _timer?.cancel();

    if (!autoSubmit &&
        _selectedAnswers.length < _questions.length) {
      final unanswered =
          _questions.length - _selectedAnswers.length;
      final confirm = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16)),
          title: const Text('Submit Exam?',
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1035))),
          content: Text(
            'You have $unanswered unanswered question(s). Submit anyway?',
            style: const TextStyle(fontSize: 14),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel',
                  style: TextStyle(color: Color(0xFF6B7280))),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx, true),
              style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3D1A6E)),
              child: const Text('Submit',
                  style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      );
      if (confirm != true) {
        _startTimer();
        return;
      }
    }

    setState(() => _isSubmitting = true);

    int correctCount = 0;
    final List<Map<String, dynamic>> answersPayload = [];

    for (int i = 0; i < _questions.length; i++) {
      final question = _questions[i];
      final selectedOption = _selectedAnswers[i] ?? '';
      final correctAnswer = question.correctAnswer;

      final isCorrect =
          selectedOption.trim().toLowerCase() ==
              correctAnswer.trim().toLowerCase();
      if (isCorrect) correctCount++;

      answersPayload.add({
        'questionId': question.id,
        'selectedOption': selectedOption,
      });
    }

    final localScoreEstimate = _questions.isEmpty
        ? 0
        : (correctCount /
                _questions.length *
                widget.totalMarks)
            .round();

    int finalScore = localScoreEstimate;
    bool finalPassed =
        localScoreEstimate >= widget.passingMarks;
    int attemptsLeft = 0;
    bool allAttemptsExhausted = false;
    DateTime? nextAttemptTime;

    try {
      final response = await ApiService.post('attempts', {
        'userId': widget.userId,
        'examId': widget.examId,
        'answers': answersPayload,
      });

      if (response is Map<String, dynamic>) {
        final data =
            response['data'] as Map<String, dynamic>? ?? {};
        finalScore =
            (data['score'] as num?)?.toInt() ??
                localScoreEstimate;
        finalPassed =
            data['passed'] as bool? ?? finalPassed;
        attemptsLeft =
            (data['attemptsLeft'] as num?)?.toInt() ?? 0;

        // ✅ Parse cooldown info from submit response
        final cooldownInfo =
            data['cooldownInfo'] as Map<String, dynamic>? ??
                {};
        final hasCooldown =
            cooldownInfo['hasCooldown'] as bool? ?? false;
        final nextTimeStr =
            cooldownInfo['nextAttemptTime']?.toString();
        if (nextTimeStr != null) {
          nextAttemptTime =
              DateTime.tryParse(nextTimeStr)?.toLocal();
        }

        allAttemptsExhausted =
            !finalPassed && attemptsLeft == 0 && hasCooldown;
      }
      debugPrint(
          '✅ Submitted — Score: $finalScore, Passed: $finalPassed, AttemptsLeft: $attemptsLeft');
    } catch (e) {
      debugPrint(
          '⚠️ Submit error: $e — showing local result');
    }

    if (!mounted) return;
    setState(() => _isSubmitting = false);

    // ✅ pushReplacement so result screen replaces attempt screen.
    // Popping result screen goes directly back to MockExamsScreen.
    await Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ExamResultScreen(
          examTitle: widget.examTitle,
          score: finalScore,
          totalMarks: widget.totalMarks,
          passingMarks: widget.passingMarks,
          passed: finalPassed,
          totalQuestions: _questions.length,
          correctAnswers: correctCount,
          attemptsLeft: attemptsLeft,
          allAttemptsExhausted: allAttemptsExhausted,
          nextAttemptTime: nextAttemptTime,
        ),
      ),
    );
  }

  // ✅ Shared exit confirmation dialog
  Future<bool> _confirmExit() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16)),
        title: const Text('Exit Exam?',
            style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1035))),
        content: const Text(
            'Your progress will be lost. Are you sure?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Stay',
                style: TextStyle(color: Color(0xFF3D1A6E))),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFC62828)),
            child: const Text('Exit',
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
    return confirm == true;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (_isLoading && _error != null) {
          // On error screen, just go back
          Navigator.pop(context, true);
          return false;
        }
        final exit = await _confirmExit();
        if (exit && mounted) {
          _timer?.cancel();
          Navigator.pop(context, true);
        }
        return false;
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF0F2F8),
        appBar: AppBar(
          backgroundColor: const Color(0xFF3D1A6E),
          elevation: 0,
          title: Text(
            widget.examTitle,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.bold),
            overflow: TextOverflow.ellipsis,
          ),
          leading: IconButton(
            icon: const Icon(Icons.close, color: Colors.white),
            onPressed: () async {
              // If showing error (blocked), go back directly
              if (_error != null) {
                Navigator.pop(context, true);
                return;
              }
              final exit = await _confirmExit();
              if (exit && mounted) {
                _timer?.cancel();
                Navigator.pop(context, true);
              }
            },
          ),
          actions: [
            if (!_isLoading && _error == null)
              Container(
                margin: const EdgeInsets.symmetric(
                    vertical: 10, horizontal: 8),
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: _timerColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: _timerColor.withOpacity(0.4)),
                ),
                child: Row(children: [
                  Icon(Icons.timer,
                      color: _timerColor, size: 14),
                  const SizedBox(width: 4),
                  Text(
                    _timerDisplay,
                    style: TextStyle(
                      color: _timerColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ]),
              ),
          ],
        ),
        body: _isLoading
            ? const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(
                        color: Color(0xFF3D1A6E)),
                    SizedBox(height: 16),
                    Text('Loading questions...',
                        style: TextStyle(color: Colors.grey)),
                  ],
                ),
              )
            : _error != null
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(30),
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [
                          Icon(
                            _error!.contains('✅')
                                ? Icons.check_circle_outline
                                : _error!.contains('🔒')
                                    ? Icons.lock
                                    : Icons.error_outline,
                            color: _error!.contains('✅')
                                ? Colors.green
                                : _error!.contains('🔒')
                                    ? const Color(0xFFC62828)
                                    : Colors.orange,
                            size: 56,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            _error!,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: _error!.contains('✅')
                                  ? Colors.green
                                  : _error!.contains('🔒')
                                      ? const Color(0xFFC62828)
                                      : Colors.orange,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 24),
                          // ✅ Goes back to MockExamsScreen
                          ElevatedButton.icon(
                            onPressed: () =>
                                Navigator.pop(context, true),
                            icon: const Icon(
                                Icons.arrow_back,
                                size: 18),
                            label: const Text('Back to Exams'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  const Color(0xFF3D1A6E),
                              foregroundColor: Colors.white,
                              padding:
                                  const EdgeInsets.symmetric(
                                      horizontal: 24,
                                      vertical: 12),
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(
                                          10)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : _questions.isEmpty
                    ? const Center(
                        child: Text(
                          'No questions available for this exam.',
                          style: TextStyle(
                              color: Colors.grey, fontSize: 14),
                        ),
                      )
                    : Column(children: [
                        _ProgressBar(
                          current: _selectedAnswers.length,
                          total: _questions.length,
                          currentIndex: _currentIndex,
                        ),
                        Expanded(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.all(16),
                            child: _QuestionCard(
                              question:
                                  _questions[_currentIndex],
                              questionNumber:
                                  _currentIndex + 1,
                              totalQuestions:
                                  _questions.length,
                              selectedAnswer:
                                  _selectedAnswers[_currentIndex],
                              onAnswerSelected: (answer) {
                                setState(() {
                                  _selectedAnswers[
                                          _currentIndex] =
                                      answer;
                                });
                              },
                            ),
                          ),
                        ),
                        _NavigationBar(
                          currentIndex: _currentIndex,
                          totalQuestions: _questions.length,
                          isSubmitting: _isSubmitting,
                          answeredCount:
                              _selectedAnswers.length,
                          onPrevious: _currentIndex > 0
                              ? () => setState(
                                  () => _currentIndex--)
                              : null,
                          onNext: _currentIndex <
                                  _questions.length - 1
                              ? () => setState(
                                  () => _currentIndex++)
                              : null,
                          onSubmit: () => _submitExam(),
                        ),
                      ]),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// PROGRESS BAR
// ─────────────────────────────────────────────
class _ProgressBar extends StatelessWidget {
  final int current;
  final int total;
  final int currentIndex;

  const _ProgressBar({
    required this.current,
    required this.total,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    final progress = total == 0 ? 0.0 : current / total;
    return Container(
      color: const Color(0xFF3D1A6E),
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Question ${currentIndex + 1} of $total',
                style: const TextStyle(
                    color: Colors.white70, fontSize: 11),
              ),
              Text(
                '$current answered',
                style: const TextStyle(
                    color: Colors.white70, fontSize: 11),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor:
                  Colors.white.withOpacity(0.2),
              valueColor: const AlwaysStoppedAnimation<Color>(
                  Color(0xFF00D9A3)),
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// QUESTION CARD
// ─────────────────────────────────────────────
class _QuestionCard extends StatelessWidget {
  final QuestionModel question;
  final int questionNumber;
  final int totalQuestions;
  final String? selectedAnswer;
  final ValueChanged<String> onAnswerSelected;

  const _QuestionCard({
    required this.question,
    required this.questionNumber,
    required this.totalQuestions,
    required this.selectedAnswer,
    required this.onAnswerSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFEDE7F6),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Q$questionNumber',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF3D1A6E),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                question.questionText,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1A1035),
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        ...question.options.asMap().entries.map((entry) {
          final idx = entry.key;
          final option = entry.value;
          final isSelected = selectedAnswer == option;
          final label = String.fromCharCode(65 + idx);

          return GestureDetector(
            onTap: () => onAnswerSelected(option),
            child: Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFF3D1A6E)
                    : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFF3D1A6E)
                      : Colors.grey.shade200,
                  width: isSelected ? 2 : 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? Colors.white.withOpacity(0.2)
                        : const Color(0xFFEDE7F6),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(label,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: isSelected
                              ? Colors.white
                              : const Color(0xFF3D1A6E),
                        )),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(option,
                      style: TextStyle(
                        fontSize: 13,
                        color: isSelected
                            ? Colors.white
                            : const Color(0xFF1A1035),
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.normal,
                      )),
                ),
                if (isSelected)
                  const Icon(Icons.check_circle,
                      color: Colors.white, size: 18),
              ]),
            ),
          );
        }),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// NAVIGATION BAR
// ─────────────────────────────────────────────
class _NavigationBar extends StatelessWidget {
  final int currentIndex;
  final int totalQuestions;
  final bool isSubmitting;
  final int answeredCount;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;
  final VoidCallback onSubmit;

  const _NavigationBar({
    required this.currentIndex,
    required this.totalQuestions,
    required this.isSubmitting,
    required this.answeredCount,
    required this.onPrevious,
    required this.onNext,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    final isLast = currentIndex == totalQuestions - 1;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, -3)),
        ],
      ),
      child: Row(children: [
        if (onPrevious != null)
          OutlinedButton.icon(
            onPressed: onPrevious,
            icon: const Icon(Icons.arrow_back_ios, size: 13),
            label: const Text('Prev',
                style: TextStyle(fontSize: 13)),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF3D1A6E),
              side:
                  const BorderSide(color: Color(0xFF3D1A6E)),
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 12),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
          ),
        const Spacer(),
        isLast
            ? ElevatedButton.icon(
                onPressed: isSubmitting ? null : onSubmit,
                icon: isSubmitting
                    ? const SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white),
                      )
                    : const Icon(Icons.send, size: 15),
                label: Text(
                  isSubmitting
                      ? 'Submitting...'
                      : 'Submit Exam',
                  style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3D1A6E),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(10)),
                ),
              )
            : ElevatedButton.icon(
                onPressed: onNext,
                icon: const Icon(
                    Icons.arrow_forward_ios,
                    size: 13),
                label: const Text('Next',
                    style: TextStyle(fontSize: 13)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3D1A6E),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(10)),
                ),
              ),
      ]),
    );
  }
}

// ─────────────────────────────────────────────
// EXAM RESULT SCREEN
// ─────────────────────────────────────────────
class ExamResultScreen extends StatefulWidget {
  final String examTitle;
  final int score;
  final int totalMarks;
  final int passingMarks;
  final bool passed;
  final int totalQuestions;
  final int correctAnswers;
  final int attemptsLeft;
  final bool allAttemptsExhausted;
  final DateTime? nextAttemptTime;

  const ExamResultScreen({
    super.key,
    required this.examTitle,
    required this.score,
    required this.totalMarks,
    required this.passingMarks,
    required this.passed,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.attemptsLeft,
    this.allAttemptsExhausted = false,
    this.nextAttemptTime,
  });

  @override
  State<ExamResultScreen> createState() =>
      _ExamResultScreenState();
}

class _ExamResultScreenState extends State<ExamResultScreen> {
  Timer? _timer;
  Duration _remaining = Duration.zero;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    final nextTime = widget.nextAttemptTime;
    if (nextTime == null) return;
    final now = DateTime.now();
    if (nextTime.isAfter(now)) {
      setState(() {
        _remaining = nextTime.difference(now);
      });
      _timer =
          Timer.periodic(const Duration(seconds: 1), (_) {
        final r = nextTime.difference(DateTime.now());
        if (!mounted) return;
        setState(() {
          _remaining =
              r.isNegative ? Duration.zero : r;
        });
        if (_remaining == Duration.zero) _timer?.cancel();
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

  @override
  Widget build(BuildContext context) {
    final percentage = widget.totalMarks == 0
        ? 0.0
        : (widget.score / widget.totalMarks * 100);

    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F8),
      body: WillPopScope(
        onWillPop: () async {
          // ✅ Pop back to MockExamsScreen with result=true
          Navigator.pop(context, true);
          return false;
        },
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 20),

                // Result Icon
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: widget.passed
                        ? const Color(0xFFE8F5E9)
                        : const Color(0xFFFFEBEE),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    widget.passed
                        ? Icons.emoji_events
                        : widget.allAttemptsExhausted
                            ? Icons.lock
                            : Icons.cancel,
                    size: 50,
                    color: widget.passed
                        ? const Color(0xFF2E7D32)
                        : const Color(0xFFC62828),
                  ),
                ),
                const SizedBox(height: 20),

                Text(
                  widget.passed
                      ? '🎉 Exam Cleared!'
                      : widget.allAttemptsExhausted
                          ? '🔒 All Attempts Used'
                          : '😔 Exam Failed',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: widget.passed
                        ? const Color(0xFF2E7D32)
                        : const Color(0xFFC62828),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.examTitle,
                  style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 28),

                // Score Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 10,
                          offset: const Offset(0, 4)),
                    ],
                  ),
                  child: Column(children: [
                    Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                        color: widget.passed
                            ? const Color(0xFFE8F5E9)
                            : const Color(0xFFFFEBEE),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: widget.passed
                              ? const Color(0xFF2E7D32)
                              : const Color(0xFFC62828),
                          width: 3,
                        ),
                      ),
                      child: Column(
                          mainAxisAlignment:
                              MainAxisAlignment.center,
                          children: [
                            Text(
                              '${widget.score}',
                              style: TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                  color: widget.passed
                                      ? const Color(0xFF2E7D32)
                                      : const Color(0xFFC62828)),
                            ),
                            Text('/ ${widget.totalMarks}',
                                style: const TextStyle(
                                    fontSize: 11,
                                    color: Colors.grey)),
                          ]),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '${percentage.toStringAsFixed(1)}%',
                      style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A1035)),
                    ),
                    const SizedBox(height: 16),
                    const Divider(),
                    const SizedBox(height: 12),
                    Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceAround,
                        children: [
                          _ResultStat(
                              label: 'Correct',
                              value:
                                  '${widget.correctAnswers}',
                              color: const Color(0xFF2E7D32)),
                          _ResultStat(
                              label: 'Wrong',
                              value:
                                  '${widget.totalQuestions - widget.correctAnswers}',
                              color: const Color(0xFFC62828)),
                          _ResultStat(
                              label: 'Passing',
                              value: '${widget.passingMarks}',
                              color: const Color(0xFF3D1A6E)),
                        ]),
                  ]),
                ),
                const SizedBox(height: 20),

                // ✅ 24h Lockout banner (all 3 attempts exhausted)
                if (!widget.passed &&
                    widget.allAttemptsExhausted) ...[
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFEBEE),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: const Color(0xFFC62828)
                              .withOpacity(0.4)),
                    ),
                    child: Column(children: [
                      const Row(
                          mainAxisAlignment:
                              MainAxisAlignment.center,
                          children: [
                            Icon(Icons.lock,
                                color: Color(0xFFC62828),
                                size: 20),
                            SizedBox(width: 8),
                            Text(
                              'All 3 Attempts Used — 24h Cooldown',
                              style: TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFFC62828),
                                  fontWeight:
                                      FontWeight.bold),
                            ),
                          ]),
                      if (_remaining > Duration.zero) ...[
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFEBEE),
                            borderRadius:
                                BorderRadius.circular(8),
                            border: Border.all(
                                color: const Color(0xFFE65100)
                                    .withOpacity(0.4)),
                          ),
                          child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.timer,
                                    color: Color(0xFFE65100),
                                    size: 18),
                                const SizedBox(width: 8),
                                Text(
                                  'Unlocks in: $_countdownText',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight:
                                        FontWeight.bold,
                                    color:
                                        Color(0xFFE65100),
                                    letterSpacing: 1,
                                  ),
                                ),
                              ]),
                        ),
                      ],
                      const SizedBox(height: 8),
                      const Text(
                        'Come back after 24 hours to retry this exam.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFFE65100)),
                      ),
                    ]),
                  ),
                ]
                // Regular fail (attempts still remaining)
                else if (!widget.passed &&
                    widget.attemptsLeft > 0) ...[
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF3E0),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: const Color(0xFFE65100)
                              .withOpacity(0.3)),
                    ),
                    child: Row(children: [
                      const Icon(Icons.access_time,
                          color: Color(0xFFE65100), size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Come back after 24 hours. You have ${widget.attemptsLeft} attempt(s) remaining.',
                          style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFFE65100),
                              fontWeight: FontWeight.w500),
                        ),
                      ),
                    ]),
                  ),
                ],

                const SizedBox(height: 24),

                // ✅ BACK TO EXAMS — pops result, goes to MockExamsScreen
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () =>
                        Navigator.pop(context, true),
                    icon: const Icon(Icons.arrow_back,
                        size: 18),
                    label: const Text(
                      'Back to Exams',
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          const Color(0xFF3D1A6E),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// RESULT STAT WIDGET
// ─────────────────────────────────────────────
class _ResultStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _ResultStat(
      {required this.label,
      required this.value,
      required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text(value,
          style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color)),
      const SizedBox(height: 4),
      Text(label,
          style: const TextStyle(
              fontSize: 11, color: Colors.grey)),
    ]);
  }
}