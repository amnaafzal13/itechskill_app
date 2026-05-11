
// // import 'package:flutter/material.dart';
// // import 'dart:convert';
// // import 'package:shared_preferences/shared_preferences.dart';

// // // ==================== MODELS ====================

// // class LearningReminder {
// //   final String id;
// //   final String courseName;
// //   final TimeOfDay time;
// //   final List<int> repeatDays; // 0=Mon, 1=Tue ... 6=Sun
// //   final String message;
// //   final bool isActive;

// //   LearningReminder({
// //     required this.id,
// //     required this.courseName,
// //     required this.time,
// //     required this.repeatDays,
// //     required this.message,
// //     this.isActive = true,
// //   });

// //   Map<String, dynamic> toJson() => {
// //         'id': id,
// //         'courseName': courseName,
// //         'timeHour': time.hour,
// //         'timeMinute': time.minute,
// //         'repeatDays': repeatDays,
// //         'message': message,
// //         'isActive': isActive,
// //       };

// //   factory LearningReminder.fromJson(Map<String, dynamic> json) =>
// //       LearningReminder(
// //         id: json['id'],
// //         courseName: json['courseName'],
// //         time: TimeOfDay(hour: json['timeHour'], minute: json['timeMinute']),
// //         repeatDays: List<int>.from(json['repeatDays']),
// //         message: json['message'],
// //         isActive: json['isActive'] ?? true,
// //       );

// //   LearningReminder copyWith({bool? isActive}) => LearningReminder(
// //         id: id,
// //         courseName: courseName,
// //         time: time,
// //         repeatDays: repeatDays,
// //         message: message,
// //         isActive: isActive ?? this.isActive,
// //       );
// // }

// // // ==================== MAIN SCREEN ====================

// // class LearningRemindersScreen extends StatefulWidget {
// //   const LearningRemindersScreen({super.key});

// //   @override
// //   State<LearningRemindersScreen> createState() =>
// //       _LearningRemindersScreenState();
// // }

// // class _LearningRemindersScreenState extends State<LearningRemindersScreen> {
// //   List<LearningReminder> _reminders = [];
// //   bool _isLoading = true;

// //   static const String _storageKey = 'learning_reminders';

// //   final List<String> _dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

// //   @override
// //   void initState() {
// //     super.initState();
// //     _loadReminders();
// //   }

// //   // ── Storage ──────────────────────────────────────────────────────────────

// //   Future<void> _loadReminders() async {
// //     try {
// //       final prefs = await SharedPreferences.getInstance();
// //       final String? data = prefs.getString(_storageKey);
// //       if (data != null && data.isNotEmpty) {
// //         final List<dynamic> list = json.decode(data);
// //         setState(() {
// //           _reminders =
// //               list.map((e) => LearningReminder.fromJson(e)).toList();
// //         });
// //       }
// //     } catch (_) {}
// //     setState(() => _isLoading = false);
// //   }

// //   Future<void> _saveReminders() async {
// //     try {
// //       final prefs = await SharedPreferences.getInstance();
// //       await prefs.setString(
// //         _storageKey,
// //         json.encode(_reminders.map((r) => r.toJson()).toList()),
// //       );
// //     } catch (_) {}
// //   }

// //   Future<void> _deleteReminder(String id) async {
// //     setState(() => _reminders.removeWhere((r) => r.id == id));
// //     await _saveReminders();
// //     if (mounted) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         const SnackBar(
// //           content: Text('Reminder deleted'),
// //           backgroundColor: Colors.red,
// //           duration: Duration(seconds: 2),
// //         ),
// //       );
// //     }
// //   }

// //   Future<void> _toggleReminder(String id) async {
// //     setState(() {
// //       final index = _reminders.indexWhere((r) => r.id == id);
// //       if (index != -1) {
// //         _reminders[index] =
// //             _reminders[index].copyWith(isActive: !_reminders[index].isActive);
// //       }
// //     });
// //     await _saveReminders();
// //   }

// //   // ── Navigation ────────────────────────────────────────────────────────────

// //   Future<void> _openAddReminderScreen() async {
// //     final result = await Navigator.of(context).push<LearningReminder>(
// //       MaterialPageRoute(
// //         builder: (_) => const AddReminderScreen(),
// //       ),
// //     );
// //     if (result != null) {
// //       setState(() => _reminders.add(result));
// //       await _saveReminders();
// //       if (mounted) {
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           const SnackBar(
// //             content: Text('Reminder added successfully!'),
// //             backgroundColor: Colors.green,
// //             duration: Duration(seconds: 2),
// //           ),
// //         );
// //       }
// //     }
// //   }

// //   // ── Helpers ───────────────────────────────────────────────────────────────

// //   String _formatTime(TimeOfDay time) {
// //     final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
// //     final minute = time.minute.toString().padLeft(2, '0');
// //     final period = time.period == DayPeriod.am ? 'AM' : 'PM';
// //     return '$hour:$minute $period';
// //   }

// //   String _formatDays(List<int> days) {
// //     if (days.isEmpty) return 'No repeat';
// //     if (days.length == 7) return 'Every day';
// //     if (days.length == 5 && !days.contains(5) && !days.contains(6)) {
// //       return 'Weekdays';
// //     }
// //     if (days.length == 2 && days.contains(5) && days.contains(6)) {
// //       return 'Weekends';
// //     }
// //     return days.map((d) => _dayNames[d]).join(', ');
// //   }

// //   // ── Build ─────────────────────────────────────────────────────────────────

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       appBar: AppBar(
// //         backgroundColor: Colors.white,
// //         elevation: 0,
// //         leading: IconButton(
// //           icon: const Icon(Icons.arrow_back, color: Colors.black),
// //           onPressed: () => Navigator.of(context).pop(),
// //         ),
// //         title: const Text(
// //           'Learning reminders',
// //           style: TextStyle(
// //             color: Colors.black,
// //             fontSize: 18,
// //             fontWeight: FontWeight.bold,
// //           ),
// //         ),
// //         centerTitle: true,
// //       ),
// //       body: _isLoading
// //           ? const Center(child: CircularProgressIndicator())
// //           : Padding(
// //               padding: const EdgeInsets.symmetric(
// //                   horizontal: 24.0, vertical: 40.0),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   const Text(
// //                     'Set up push notifications or calendar events\nto stay on track for your learning goals.',
// //                     style: TextStyle(
// //                       fontSize: 16,
// //                       color: Colors.black87,
// //                       height: 1.5,
// //                     ),
// //                   ),
// //                   const SizedBox(height: 24),

// //                   // ── Add reminder button ──────────────────────────────────
// //                   InkWell(
// //                     onTap: _openAddReminderScreen,
// //                     borderRadius: BorderRadius.circular(8),
// //                     child: Row(
// //                       mainAxisSize: MainAxisSize.min,
// //                       children: const [
// //                         Icon(Icons.add, color: Colors.black, size: 20),
// //                         SizedBox(width: 8),
// //                         Text(
// //                           'Add a learning reminder',
// //                           style: TextStyle(
// //                             fontSize: 16,
// //                             fontWeight: FontWeight.bold,
// //                             color: Colors.black,
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),

// //                   const SizedBox(height: 32),

// //                   // ── Reminders list ───────────────────────────────────────
// //                   if (_reminders.isEmpty)
// //                     Expanded(
// //                       child: Center(
// //                         child: Column(
// //                           mainAxisAlignment: MainAxisAlignment.center,
// //                           children: [
// //                             Icon(Icons.notifications_none,
// //                                 size: 64,
// //                                 color: Colors.grey.shade300),
// //                             const SizedBox(height: 16),
// //                             Text(
// //                               'No reminders yet',
// //                               style: TextStyle(
// //                                 fontSize: 16,
// //                                 color: Colors.grey.shade500,
// //                                 fontWeight: FontWeight.w500,
// //                               ),
// //                             ),
// //                             const SizedBox(height: 8),
// //                             Text(
// //                               'Tap "+ Add a learning reminder" to get started',
// //                               style: TextStyle(
// //                                 fontSize: 13,
// //                                 color: Colors.grey.shade400,
// //                               ),
// //                               textAlign: TextAlign.center,
// //                             ),
// //                           ],
// //                         ),
// //                       ),
// //                     )
// //                   else
// //                     Expanded(
// //                       child: ListView.separated(
// //                         itemCount: _reminders.length,
// //                         separatorBuilder: (_, __) =>
// //                             const SizedBox(height: 12),
// //                         itemBuilder: (context, index) {
// //                           final reminder = _reminders[index];
// //                           return _ReminderCard(
// //                             reminder: reminder,
// //                             formatTime: _formatTime,
// //                             formatDays: _formatDays,
// //                             onToggle: () => _toggleReminder(reminder.id),
// //                             onDelete: () => _deleteReminder(reminder.id),
// //                           );
// //                         },
// //                       ),
// //                     ),
// //                 ],
// //               ),
// //             ),
// //     );
// //   }
// // }

// // // ==================== REMINDER CARD ====================

// // class _ReminderCard extends StatelessWidget {
// //   final LearningReminder reminder;
// //   final String Function(TimeOfDay) formatTime;
// //   final String Function(List<int>) formatDays;
// //   final VoidCallback onToggle;
// //   final VoidCallback onDelete;

// //   const _ReminderCard({
// //     required this.reminder,
// //     required this.formatTime,
// //     required this.formatDays,
// //     required this.onToggle,
// //     required this.onDelete,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(14),
// //         border: Border.all(
// //           color: reminder.isActive
// //               ? const Color(0xFF2A043B).withOpacity(0.3)
// //               : Colors.grey.shade200,
// //         ),
// //         boxShadow: [
// //           BoxShadow(
// //             color: Colors.black.withOpacity(0.06),
// //             blurRadius: 10,
// //             offset: const Offset(0, 3),
// //           ),
// //         ],
// //       ),
// //       child: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             // ── Top row: course name + toggle + delete ───────────────────
// //             Row(
// //               children: [
// //                 Container(
// //                   padding: const EdgeInsets.all(8),
// //                   decoration: BoxDecoration(
// //                     color: const Color(0xFF2A043B).withOpacity(0.1),
// //                     borderRadius: BorderRadius.circular(8),
// //                   ),
// //                   child: const Icon(
// //                     Icons.book_outlined,
// //                     color: Color(0xFF2A043B),
// //                     size: 18,
// //                   ),
// //                 ),
// //                 const SizedBox(width: 10),
// //                 Expanded(
// //                   child: Text(
// //                     reminder.courseName,
// //                     style: TextStyle(
// //                       fontSize: 14,
// //                       fontWeight: FontWeight.bold,
// //                       color: reminder.isActive
// //                           ? const Color(0xFF2A043B)
// //                           : Colors.grey,
// //                     ),
// //                     maxLines: 1,
// //                     overflow: TextOverflow.ellipsis,
// //                   ),
// //                 ),
// //                 // Toggle switch
// //                 Switch(
// //                   value: reminder.isActive,
// //                   onChanged: (_) => onToggle(),
// //                   activeColor: const Color(0xFF2A043B),
// //                 ),
// //                 // Delete button
// //                 IconButton(
// //                   icon: const Icon(Icons.delete_outline,
// //                       color: Colors.red, size: 20),
// //                   onPressed: onDelete,
// //                   padding: EdgeInsets.zero,
// //                   constraints: const BoxConstraints(),
// //                 ),
// //               ],
// //             ),

// //             const SizedBox(height: 12),
// //             const Divider(height: 1),
// //             const SizedBox(height: 12),

// //             // ── Time + days ──────────────────────────────────────────────
// //             Row(
// //               children: [
// //                 // Time
// //                 Row(
// //                   children: [
// //                     Icon(Icons.access_time,
// //                         size: 16,
// //                         color: reminder.isActive
// //                             ? const Color(0xFF868528)
// //                             : Colors.grey),
// //                     const SizedBox(width: 6),
// //                     Text(
// //                       formatTime(reminder.time),
// //                       style: TextStyle(
// //                         fontSize: 18,
// //                         fontWeight: FontWeight.w700,
// //                         color: reminder.isActive
// //                             ? const Color(0xFF2A043B)
// //                             : Colors.grey,
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //                 const SizedBox(width: 16),
// //                 // Days
// //                 Expanded(
// //                   child: Row(
// //                     children: [
// //                       Icon(Icons.repeat,
// //                           size: 14,
// //                           color: reminder.isActive
// //                               ? const Color(0xFF868528)
// //                               : Colors.grey),
// //                       const SizedBox(width: 4),
// //                       Expanded(
// //                         child: Text(
// //                           formatDays(reminder.repeatDays),
// //                           style: TextStyle(
// //                             fontSize: 13,
// //                             color: reminder.isActive
// //                                 ? Colors.black54
// //                                 : Colors.grey,
// //                           ),
// //                           maxLines: 1,
// //                           overflow: TextOverflow.ellipsis,
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //               ],
// //             ),

// //             // ── Message ──────────────────────────────────────────────────
// //             if (reminder.message.isNotEmpty) ...[
// //               const SizedBox(height: 8),
// //               Row(
// //                 children: [
// //                   Icon(Icons.notes,
// //                       size: 14,
// //                       color:
// //                           reminder.isActive ? Colors.black38 : Colors.grey),
// //                   const SizedBox(width: 4),
// //                   Expanded(
// //                     child: Text(
// //                       reminder.message,
// //                       style: TextStyle(
// //                         fontSize: 12,
// //                         color: reminder.isActive
// //                             ? Colors.black45
// //                             : Colors.grey,
// //                         fontStyle: FontStyle.italic,
// //                       ),
// //                       maxLines: 1,
// //                       overflow: TextOverflow.ellipsis,
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ],
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // ==================== ADD REMINDER SCREEN ====================

// // class AddReminderScreen extends StatefulWidget {
// //   const AddReminderScreen({super.key});

// //   @override
// //   State<AddReminderScreen> createState() => _AddReminderScreenState();
// // }

// // class _AddReminderScreenState extends State<AddReminderScreen> {
// //   final _formKey = GlobalKey<FormState>();
// //   final _courseController = TextEditingController();
// //   final _messageController = TextEditingController();

// //   TimeOfDay _selectedTime = TimeOfDay.now();
// //   List<int> _selectedDays = [0, 1, 2, 3, 4]; // Mon-Fri default
// //   bool _isSaving = false;

// //   final List<String> _dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

// //   // Sample courses — replace with your actual course list if needed
// //   final List<String> _courses = [
// //     'Data Science',
// //     'Data Analytics',
// //     'Artificial Intelligence',
// //     'WordPress Development',
// //     'Digital Marketing',
// //     'SEO',
// //     'Graphic Designing',
// //     'Other',
// //   ];

// //   @override
// //   void dispose() {
// //     _courseController.dispose();
// //     _messageController.dispose();
// //     super.dispose();
// //   }

// //   // ── Time picker ───────────────────────────────────────────────────────────

// //   Future<void> _pickTime() async {
// //     final TimeOfDay? picked = await showTimePicker(
// //       context: context,
// //       initialTime: _selectedTime,
// //       builder: (context, child) {
// //         return Theme(
// //           data: Theme.of(context).copyWith(
// //             colorScheme: const ColorScheme.light(
// //               primary: Color(0xFF2A043B),
// //               onPrimary: Colors.white,
// //               surface: Colors.white,
// //               onSurface: Colors.black,
// //             ),
// //           ),
// //           child: child!,
// //         );
// //       },
// //     );
// //     if (picked != null) {
// //       setState(() => _selectedTime = picked);
// //     }
// //   }

// //   // ── Day toggle ────────────────────────────────────────────────────────────

// //   void _toggleDay(int day) {
// //     setState(() {
// //       if (_selectedDays.contains(day)) {
// //         _selectedDays.remove(day);
// //       } else {
// //         _selectedDays.add(day);
// //         _selectedDays.sort();
// //       }
// //     });
// //   }

// //   // ── Save ──────────────────────────────────────────────────────────────────

// //   void _saveReminder() {
// //     if (!_formKey.currentState!.validate()) return;

// //     setState(() => _isSaving = true);

// //     final reminder = LearningReminder(
// //       id: DateTime.now().millisecondsSinceEpoch.toString(),
// //       courseName: _courseController.text.trim(),
// //       time: _selectedTime,
// //       repeatDays: List<int>.from(_selectedDays),
// //       message: _messageController.text.trim(),
// //     );

// //     Navigator.of(context).pop(reminder);
// //   }

// //   // ── Format time ───────────────────────────────────────────────────────────

// //   String _formatTime(TimeOfDay time) {
// //     final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
// //     final minute = time.minute.toString().padLeft(2, '0');
// //     final period = time.period == DayPeriod.am ? 'AM' : 'PM';
// //     return '$hour:$minute $period';
// //   }

// //   // ── Build ─────────────────────────────────────────────────────────────────

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       appBar: AppBar(
// //         backgroundColor: const Color(0xFF2A043B),
// //         foregroundColor: Colors.white,
// //         elevation: 0,
// //         leading: IconButton(
// //           icon: const Icon(Icons.close),
// //           onPressed: () => Navigator.of(context).pop(),
// //         ),
// //         title: const Text(
// //           'Add Learning Reminder',
// //           style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
// //         ),
// //         centerTitle: true,
// //         actions: [
// //           TextButton(
// //             onPressed: _isSaving ? null : _saveReminder,
// //             child: const Text(
// //               'Save',
// //               style: TextStyle(
// //                 color: Color(0xFFF9F493),
// //                 fontWeight: FontWeight.bold,
// //                 fontSize: 16,
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //       body: SingleChildScrollView(
// //         padding: const EdgeInsets.all(20),
// //         child: Form(
// //           key: _formKey,
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               // ── Course selection ─────────────────────────────────────────
// //               _sectionTitle('Course', Icons.book_outlined),
// //               const SizedBox(height: 10),
// //               DropdownButtonFormField<String>(
// //                 value: _courseController.text.isEmpty
// //                     ? null
// //                     : _courseController.text,
// //                 decoration: _inputDecoration('Select a course'),
// //                 items: _courses
// //                     .map((c) => DropdownMenuItem(value: c, child: Text(c)))
// //                     .toList(),
// //                 onChanged: (val) {
// //                   if (val != null) _courseController.text = val;
// //                 },
// //                 validator: (val) =>
// //                     val == null || val.isEmpty ? 'Please select a course' : null,
// //               ),

// //               const SizedBox(height: 8),

// //               // Custom course input
// //               TextFormField(
// //                 controller: _courseController,
// //                 decoration: _inputDecoration('Or type course name manually'),
// //                 style: const TextStyle(fontSize: 14),
// //               ),

// //               const SizedBox(height: 24),

// //               // ── Time picker ──────────────────────────────────────────────
// //               _sectionTitle('Reminder Time', Icons.access_time),
// //               const SizedBox(height: 10),
// //               GestureDetector(
// //                 onTap: _pickTime,
// //                 child: Container(
// //                   width: double.infinity,
// //                   padding: const EdgeInsets.symmetric(
// //                       horizontal: 16, vertical: 18),
// //                   decoration: BoxDecoration(
// //                     border: Border.all(color: Colors.grey.shade300),
// //                     borderRadius: BorderRadius.circular(12),
// //                     color: Colors.grey.shade50,
// //                   ),
// //                   child: Row(
// //                     children: [
// //                       const Icon(Icons.access_time,
// //                           color: Color(0xFF2A043B), size: 22),
// //                       const SizedBox(width: 12),
// //                       Text(
// //                         _formatTime(_selectedTime),
// //                         style: const TextStyle(
// //                           fontSize: 22,
// //                           fontWeight: FontWeight.w700,
// //                           color: Color(0xFF2A043B),
// //                         ),
// //                       ),
// //                       const Spacer(),
// //                       const Icon(Icons.chevron_right,
// //                           color: Colors.grey, size: 22),
// //                     ],
// //                   ),
// //                 ),
// //               ),

// //               const SizedBox(height: 24),

// //               // ── Repeat days ──────────────────────────────────────────────
// //               _sectionTitle('Repeat Days', Icons.repeat),
// //               const SizedBox(height: 10),

// //               // Quick select buttons
// //               Row(
// //                 children: [
// //                   _quickSelectBtn('Every Day', () {
// //                     setState(() => _selectedDays = [0, 1, 2, 3, 4, 5, 6]);
// //                   }),
// //                   const SizedBox(width: 8),
// //                   _quickSelectBtn('Weekdays', () {
// //                     setState(() => _selectedDays = [0, 1, 2, 3, 4]);
// //                   }),
// //                   const SizedBox(width: 8),
// //                   _quickSelectBtn('Weekends', () {
// //                     setState(() => _selectedDays = [5, 6]);
// //                   }),
// //                 ],
// //               ),

// //               const SizedBox(height: 12),

// //               // Day toggle buttons
// //               Row(
// //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                 children: List.generate(7, (index) {
// //                   final isSelected = _selectedDays.contains(index);
// //                   return GestureDetector(
// //                     onTap: () => _toggleDay(index),
// //                     child: AnimatedContainer(
// //                       duration: const Duration(milliseconds: 200),
// //                       width: 42,
// //                       height: 42,
// //                       decoration: BoxDecoration(
// //                         color: isSelected
// //                             ? const Color(0xFF2A043B)
// //                             : Colors.grey.shade100,
// //                         borderRadius: BorderRadius.circular(10),
// //                         border: Border.all(
// //                           color: isSelected
// //                               ? const Color(0xFF2A043B)
// //                               : Colors.grey.shade300,
// //                         ),
// //                       ),
// //                       child: Center(
// //                         child: Text(
// //                           _dayNames[index],
// //                           style: TextStyle(
// //                             fontSize: 11,
// //                             fontWeight: FontWeight.w600,
// //                             color: isSelected ? Colors.white : Colors.black54,
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                   );
// //                 }),
// //               ),

// //               if (_selectedDays.isEmpty)
// //                 Padding(
// //                   padding: const EdgeInsets.only(top: 6),
// //                   child: Text(
// //                     'Select at least one day',
// //                     style: TextStyle(
// //                         fontSize: 12, color: Colors.red.shade400),
// //                   ),
// //                 ),

// //               const SizedBox(height: 24),

// //               // ── Message ──────────────────────────────────────────────────
// //               _sectionTitle('Reminder Message (Optional)', Icons.notes),
// //               const SizedBox(height: 10),
// //               TextFormField(
// //                 controller: _messageController,
// //                 maxLines: 3,
// //                 decoration: _inputDecoration(
// //                     'e.g. Time to study! Complete today\'s lesson.'),
// //                 style: const TextStyle(fontSize: 14),
// //               ),

// //               const SizedBox(height: 32),

// //               // ── Save button ──────────────────────────────────────────────
// //               SizedBox(
// //                 width: double.infinity,
// //                 child: ElevatedButton.icon(
// //                   onPressed: _isSaving ? null : _saveReminder,
// //                   icon: _isSaving
// //                       ? const SizedBox(
// //                           width: 18,
// //                           height: 18,
// //                           child: CircularProgressIndicator(
// //                             strokeWidth: 2,
// //                             color: Colors.white,
// //                           ),
// //                         )
// //                       : const Icon(Icons.notifications_active, size: 20),
// //                   label: Text(
// //                     _isSaving ? 'Saving...' : 'Save Reminder',
// //                     style: const TextStyle(
// //                         fontSize: 16, fontWeight: FontWeight.bold),
// //                   ),
// //                   style: ElevatedButton.styleFrom(
// //                     backgroundColor: const Color(0xFF2A043B),
// //                     foregroundColor: Colors.white,
// //                     padding: const EdgeInsets.symmetric(vertical: 16),
// //                     shape: RoundedRectangleBorder(
// //                       borderRadius: BorderRadius.circular(14),
// //                     ),
// //                   ),
// //                 ),
// //               ),

// //               const SizedBox(height: 20),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   // ── Helpers ───────────────────────────────────────────────────────────────

// //   Widget _sectionTitle(String title, IconData icon) {
// //     return Row(
// //       children: [
// //         Icon(icon, size: 18, color: const Color(0xFF2A043B)),
// //         const SizedBox(width: 8),
// //         Text(
// //           title,
// //           style: const TextStyle(
// //             fontSize: 15,
// //             fontWeight: FontWeight.w700,
// //             color: Color(0xFF2A043B),
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   InputDecoration _inputDecoration(String hint) {
// //     return InputDecoration(
// //       hintText: hint,
// //       hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 13),
// //       border: OutlineInputBorder(
// //         borderRadius: BorderRadius.circular(12),
// //         borderSide: BorderSide(color: Colors.grey.shade300),
// //       ),
// //       enabledBorder: OutlineInputBorder(
// //         borderRadius: BorderRadius.circular(12),
// //         borderSide: BorderSide(color: Colors.grey.shade300),
// //       ),
// //       focusedBorder: OutlineInputBorder(
// //         borderRadius: BorderRadius.circular(12),
// //         borderSide:
// //             const BorderSide(color: Color(0xFF2A043B), width: 2),
// //       ),
// //       filled: true,
// //       fillColor: Colors.grey.shade50,
// //       contentPadding:
// //           const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
// //     );
// //   }

// //   Widget _quickSelectBtn(String label, VoidCallback onTap) {
// //     return Expanded(
// //       child: GestureDetector(
// //         onTap: onTap,
// //         child: Container(
// //           padding: const EdgeInsets.symmetric(vertical: 8),
// //           decoration: BoxDecoration(
// //             color: const Color(0xFF2A043B).withOpacity(0.08),
// //             borderRadius: BorderRadius.circular(8),
// //             border: Border.all(
// //                 color: const Color(0xFF2A043B).withOpacity(0.2)),
// //           ),
// //           child: Center(
// //             child: Text(
// //               label,
// //               style: const TextStyle(
// //                 fontSize: 11,
// //                 fontWeight: FontWeight.w600,
// //                 color: Color(0xFF2A043B),
// //               ),
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// import 'package:flutter/material.dart';
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:timezone/timezone.dart' as tz;
// import 'package:timezone/data/latest.dart' as tz;

// // ==================== NOTIFICATION SERVICE ====================

// class NotificationService {
//   static final FlutterLocalNotificationsPlugin _plugin =
//       FlutterLocalNotificationsPlugin();
//   static bool _initialized = false;

//   static Future<void> init() async {
//     if (_initialized) return;

//     tz.initializeTimeZones();

//     const AndroidInitializationSettings android =
//         AndroidInitializationSettings('@mipmap/ic_launcher');

//     const DarwinInitializationSettings ios = DarwinInitializationSettings(
//       requestAlertPermission: true,
//       requestBadgePermission: true,
//       requestSoundPermission: true,
//     );

//     const InitializationSettings settings = InitializationSettings(
//       android: android,
//       iOS: ios,
//     );

//     await _plugin.initialize(settings);

//     // Request permissions (Android 13+)
//     await _plugin
//         .resolvePlatformSpecificImplementation<
//             AndroidFlutterLocalNotificationsPlugin>()
//         ?.requestNotificationsPermission();

//     _initialized = true;
//   }

//   // Schedule a repeating notification for each selected day
//   static Future<void> scheduleReminder(LearningReminder reminder) async {
//     await init();
//     // Cancel existing notifications for this reminder first
//     await cancelReminder(reminder.id);

//     if (!reminder.isActive) return;

//     for (final day in reminder.repeatDays) {
//       final notifId = _notifId(reminder.id, day);
//       await _scheduleWeekly(
//         id: notifId,
//         title: '📚 Time to Learn!',
//         body: reminder.message.isNotEmpty
//             ? reminder.message
//             : 'Continue your ${reminder.courseName} course',
//         weekday: day + 1, // DateTime weekday: Mon=1 ... Sun=7
//         hour: reminder.time.hour,
//         minute: reminder.time.minute,
//       );
//     }
//   }

//   static Future<void> _scheduleWeekly({
//     required int id,
//     required String title,
//     required String body,
//     required int weekday, // 1=Mon ... 7=Sun
//     required int hour,
//     required int minute,
//   }) async {
//     final now = tz.TZDateTime.now(tz.local);

//     // Find the next occurrence of this weekday + time
//     var scheduled = tz.TZDateTime(
//       tz.local,
//       now.year,
//       now.month,
//       now.day,
//       hour,
//       minute,
//     );

//     // Advance to correct weekday
//     while (scheduled.weekday != weekday || scheduled.isBefore(now)) {
//       scheduled = scheduled.add(const Duration(days: 1));
//     }

//     const AndroidNotificationDetails android = AndroidNotificationDetails(
//       'learning_reminders',
//       'Learning Reminders',
//       channelDescription: 'Daily learning reminder notifications',
//       importance: Importance.high,
//       priority: Priority.high,
//       icon: '@mipmap/ic_launcher',
//       playSound: true,
//       enableVibration: true,
//     );

//     const DarwinNotificationDetails ios = DarwinNotificationDetails(
//       presentAlert: true,
//       presentBadge: true,
//       presentSound: true,
//     );

//     await _plugin.zonedSchedule(
//       id,
//       title,
//       body,
//       scheduled,
//       const NotificationDetails(android: android, iOS: ios),
//       androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
//       matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
//       uiLocalNotificationDateInterpretation:
//           UILocalNotificationDateInterpretation.absoluteTime,
//     );
//   }

//   static Future<void> cancelReminder(String reminderId) async {
//     await init();
//     // Cancel all 7 possible day-slots for this reminder
//     for (int day = 0; day < 7; day++) {
//       await _plugin.cancel(_notifId(reminderId, day));
//     }
//   }

//   // Generate a unique int ID from reminder id + day index
//   static int _notifId(String reminderId, int day) {
//     return (reminderId.hashCode.abs() % 100000) * 10 + day;
//   }
// }

// // ==================== MODELS ====================

// class LearningReminder {
//   final String id;
//   final String courseName;
//   final TimeOfDay time;
//   final List<int> repeatDays; // 0=Mon, 1=Tue ... 6=Sun
//   final String message;
//   final bool isActive;

//   LearningReminder({
//     required this.id,
//     required this.courseName,
//     required this.time,
//     required this.repeatDays,
//     required this.message,
//     this.isActive = true,
//   });

//   Map<String, dynamic> toJson() => {
//         'id': id,
//         'courseName': courseName,
//         'timeHour': time.hour,
//         'timeMinute': time.minute,
//         'repeatDays': repeatDays,
//         'message': message,
//         'isActive': isActive,
//       };

//   factory LearningReminder.fromJson(Map<String, dynamic> json) =>
//       LearningReminder(
//         id: json['id'],
//         courseName: json['courseName'],
//         time: TimeOfDay(hour: json['timeHour'], minute: json['timeMinute']),
//         repeatDays: List<int>.from(json['repeatDays']),
//         message: json['message'],
//         isActive: json['isActive'] ?? true,
//       );

//   LearningReminder copyWith({bool? isActive}) => LearningReminder(
//         id: id,
//         courseName: courseName,
//         time: time,
//         repeatDays: repeatDays,
//         message: message,
//         isActive: isActive ?? this.isActive,
//       );
// }

// // ==================== MAIN SCREEN ====================

// class LearningRemindersScreen extends StatefulWidget {
//   const LearningRemindersScreen({super.key});

//   @override
//   State<LearningRemindersScreen> createState() =>
//       _LearningRemindersScreenState();
// }

// class _LearningRemindersScreenState extends State<LearningRemindersScreen> {
//   List<LearningReminder> _reminders = [];
//   bool _isLoading = true;

//   static const String _storageKey = 'learning_reminders';
//   final List<String> _dayNames = [
//     'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'
//   ];

//   @override
//   void initState() {
//     super.initState();
//     NotificationService.init(); // initialize on screen open
//     _loadReminders();
//   }

//   // ── Storage ──────────────────────────────────────────────────────────────

//   Future<void> _loadReminders() async {
//     try {
//       final prefs = await SharedPreferences.getInstance();
//       final String? data = prefs.getString(_storageKey);
//       if (data != null && data.isNotEmpty) {
//         final List<dynamic> list = json.decode(data);
//         setState(() {
//           _reminders = list.map((e) => LearningReminder.fromJson(e)).toList();
//         });
//       }
//     } catch (_) {}
//     setState(() => _isLoading = false);
//   }

//   Future<void> _saveReminders() async {
//     try {
//       final prefs = await SharedPreferences.getInstance();
//       await prefs.setString(
//         _storageKey,
//         json.encode(_reminders.map((r) => r.toJson()).toList()),
//       );
//     } catch (_) {}
//   }

//   Future<void> _deleteReminder(String id) async {
//     // ✅ Cancel scheduled notifications
//     await NotificationService.cancelReminder(id);

//     setState(() => _reminders.removeWhere((r) => r.id == id));
//     await _saveReminders();
//     if (mounted) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Reminder deleted'),
//           backgroundColor: Colors.red,
//           duration: Duration(seconds: 2),
//         ),
//       );
//     }
//   }

//   Future<void> _toggleReminder(String id) async {
//     setState(() {
//       final index = _reminders.indexWhere((r) => r.id == id);
//       if (index != -1) {
//         _reminders[index] =
//             _reminders[index].copyWith(isActive: !_reminders[index].isActive);
//       }
//     });
//     await _saveReminders();

//     // ✅ Reschedule or cancel based on new active state
//     final reminder = _reminders.firstWhere((r) => r.id == id);
//     if (reminder.isActive) {
//       await NotificationService.scheduleReminder(reminder);
//     } else {
//       await NotificationService.cancelReminder(id);
//     }
//   }

//   // ── Navigation ────────────────────────────────────────────────────────────

//   Future<void> _openAddReminderScreen() async {
//     final result = await Navigator.of(context).push<LearningReminder>(
//       MaterialPageRoute(builder: (_) => const AddReminderScreen()),
//     );
//     if (result != null) {
//       setState(() => _reminders.add(result));
//       await _saveReminders();

//       // ✅ Schedule the notification
//       await NotificationService.scheduleReminder(result);

//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('Reminder added & scheduled!'),
//             backgroundColor: Colors.green,
//             duration: Duration(seconds: 2),
//           ),
//         );
//       }
//     }
//   }

//   // ── Helpers ───────────────────────────────────────────────────────────────

//   String _formatTime(TimeOfDay time) {
//     final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
//     final minute = time.minute.toString().padLeft(2, '0');
//     final period = time.period == DayPeriod.am ? 'AM' : 'PM';
//     return '$hour:$minute $period';
//   }

//   String _formatDays(List<int> days) {
//     if (days.isEmpty) return 'No repeat';
//     if (days.length == 7) return 'Every day';
//     if (days.length == 5 && !days.contains(5) && !days.contains(6)) {
//       return 'Weekdays';
//     }
//     if (days.length == 2 && days.contains(5) && days.contains(6)) {
//       return 'Weekends';
//     }
//     return days.map((d) => _dayNames[d]).join(', ');
//   }

//   // ── Build ─────────────────────────────────────────────────────────────────

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//         title: const Text(
//           'Learning Reminders',
//           style: TextStyle(
//             color: Colors.black,
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         centerTitle: true,
//       ),
//       body: _isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : Padding(
//               padding: const EdgeInsets.symmetric(
//                   horizontal: 24.0, vertical: 40.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Set up push notifications to stay\non track for your learning goals.',
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: Colors.black87,
//                       height: 1.5,
//                     ),
//                   ),
//                   const SizedBox(height: 24),

//                   // Add reminder button
//                   InkWell(
//                     onTap: _openAddReminderScreen,
//                     borderRadius: BorderRadius.circular(8),
//                     child: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: const [
//                         Icon(Icons.add, color: Colors.black, size: 20),
//                         SizedBox(width: 8),
//                         Text(
//                           'Add a learning reminder',
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.black,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   const SizedBox(height: 32),

//                   // Reminders list
//                   if (_reminders.isEmpty)
//                     Expanded(
//                       child: Center(
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Icon(Icons.notifications_none,
//                                 size: 64, color: Colors.grey.shade300),
//                             const SizedBox(height: 16),
//                             Text(
//                               'No reminders yet',
//                               style: TextStyle(
//                                 fontSize: 16,
//                                 color: Colors.grey.shade500,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                             const SizedBox(height: 8),
//                             Text(
//                               'Tap "+ Add a learning reminder" to get started',
//                               style: TextStyle(
//                                   fontSize: 13, color: Colors.grey.shade400),
//                               textAlign: TextAlign.center,
//                             ),
//                           ],
//                         ),
//                       ),
//                     )
//                   else
//                     Expanded(
//                       child: ListView.separated(
//                         itemCount: _reminders.length,
//                         separatorBuilder: (_, __) =>
//                             const SizedBox(height: 12),
//                         itemBuilder: (context, index) {
//                           final reminder = _reminders[index];
//                           return _ReminderCard(
//                             reminder: reminder,
//                             formatTime: _formatTime,
//                             formatDays: _formatDays,
//                             onToggle: () => _toggleReminder(reminder.id),
//                             onDelete: () => _deleteReminder(reminder.id),
//                           );
//                         },
//                       ),
//                     ),
//                 ],
//               ),
//             ),
//     );
//   }
// }

// // ==================== REMINDER CARD ====================

// class _ReminderCard extends StatelessWidget {
//   final LearningReminder reminder;
//   final String Function(TimeOfDay) formatTime;
//   final String Function(List<int>) formatDays;
//   final VoidCallback onToggle;
//   final VoidCallback onDelete;

//   const _ReminderCard({
//     required this.reminder,
//     required this.formatTime,
//     required this.formatDays,
//     required this.onToggle,
//     required this.onDelete,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(
//           color: reminder.isActive
//               ? const Color(0xFF2A043B).withOpacity(0.3)
//               : Colors.grey.shade200,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.06),
//             blurRadius: 10,
//             offset: const Offset(0, 3),
//           ),
//         ],
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: const Color(0xFF2A043B).withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: const Icon(Icons.book_outlined,
//                       color: Color(0xFF2A043B), size: 18),
//                 ),
//                 const SizedBox(width: 10),
//                 Expanded(
//                   child: Text(
//                     reminder.courseName,
//                     style: TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.bold,
//                       color: reminder.isActive
//                           ? const Color(0xFF2A043B)
//                           : Colors.grey,
//                     ),
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                 ),
//                 Switch(
//                   value: reminder.isActive,
//                   onChanged: (_) => onToggle(),
//                   activeColor: const Color(0xFF2A043B),
//                 ),
//                 IconButton(
//                   icon: const Icon(Icons.delete_outline,
//                       color: Colors.red, size: 20),
//                   onPressed: onDelete,
//                   padding: EdgeInsets.zero,
//                   constraints: const BoxConstraints(),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 12),
//             const Divider(height: 1),
//             const SizedBox(height: 12),
//             Row(
//               children: [
//                 Row(
//                   children: [
//                     Icon(Icons.access_time,
//                         size: 16,
//                         color: reminder.isActive
//                             ? const Color(0xFF868528)
//                             : Colors.grey),
//                     const SizedBox(width: 6),
//                     Text(
//                       formatTime(reminder.time),
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.w700,
//                         color: reminder.isActive
//                             ? const Color(0xFF2A043B)
//                             : Colors.grey,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(width: 16),
//                 Expanded(
//                   child: Row(
//                     children: [
//                       Icon(Icons.repeat,
//                           size: 14,
//                           color: reminder.isActive
//                               ? const Color(0xFF868528)
//                               : Colors.grey),
//                       const SizedBox(width: 4),
//                       Expanded(
//                         child: Text(
//                           formatDays(reminder.repeatDays),
//                           style: TextStyle(
//                             fontSize: 13,
//                             color: reminder.isActive
//                                 ? Colors.black54
//                                 : Colors.grey,
//                           ),
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//             if (reminder.message.isNotEmpty) ...[
//               const SizedBox(height: 8),
//               Row(
//                 children: [
//                   Icon(Icons.notes,
//                       size: 14,
//                       color: reminder.isActive ? Colors.black38 : Colors.grey),
//                   const SizedBox(width: 4),
//                   Expanded(
//                     child: Text(
//                       reminder.message,
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: reminder.isActive
//                             ? Colors.black45
//                             : Colors.grey,
//                         fontStyle: FontStyle.italic,
//                       ),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ==================== ADD REMINDER SCREEN ====================

// class AddReminderScreen extends StatefulWidget {
//   const AddReminderScreen({super.key});

//   @override
//   State<AddReminderScreen> createState() => _AddReminderScreenState();
// }

// class _AddReminderScreenState extends State<AddReminderScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _courseController = TextEditingController();
//   final _messageController = TextEditingController();

//   TimeOfDay _selectedTime = TimeOfDay.now();
//   List<int> _selectedDays = [0, 1, 2, 3, 4];
//   bool _isSaving = false;

//   final List<String> _dayNames = [
//     'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'
//   ];

//   final List<String> _courses = [
//     'Data Science',
//     'Data Analytics',
//     'Artificial Intelligence',
//     'WordPress Development',
//     'Digital Marketing',
//     'SEO',
//     'Graphic Designing',
//     'Other',
//   ];

//   @override
//   void dispose() {
//     _courseController.dispose();
//     _messageController.dispose();
//     super.dispose();
//   }

//   Future<void> _pickTime() async {
//     final TimeOfDay? picked = await showTimePicker(
//       context: context,
//       initialTime: _selectedTime,
//       builder: (context, child) {
//         return Theme(
//           data: Theme.of(context).copyWith(
//             colorScheme: const ColorScheme.light(
//               primary: Color(0xFF2A043B),
//               onPrimary: Colors.white,
//               surface: Colors.white,
//               onSurface: Colors.black,
//             ),
//           ),
//           child: child!,
//         );
//       },
//     );
//     if (picked != null) setState(() => _selectedTime = picked);
//   }

//   void _toggleDay(int day) {
//     setState(() {
//       if (_selectedDays.contains(day)) {
//         _selectedDays.remove(day);
//       } else {
//         _selectedDays.add(day);
//         _selectedDays.sort();
//       }
//     });
//   }

//   void _saveReminder() {
//     if (!_formKey.currentState!.validate()) return;
//     if (_selectedDays.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Please select at least one day'),
//           backgroundColor: Colors.red,
//         ),
//       );
//       return;
//     }

//     setState(() => _isSaving = true);

//     final reminder = LearningReminder(
//       id: DateTime.now().millisecondsSinceEpoch.toString(),
//       courseName: _courseController.text.trim(),
//       time: _selectedTime,
//       repeatDays: List<int>.from(_selectedDays),
//       message: _messageController.text.trim(),
//     );

//     Navigator.of(context).pop(reminder);
//   }

//   String _formatTime(TimeOfDay time) {
//     final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
//     final minute = time.minute.toString().padLeft(2, '0');
//     final period = time.period == DayPeriod.am ? 'AM' : 'PM';
//     return '$hour:$minute $period';
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF2A043B),
//         foregroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.close),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//         title: const Text(
//           'Add Learning Reminder',
//           style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//         actions: [
//           TextButton(
//             onPressed: _isSaving ? null : _saveReminder,
//             child: const Text(
//               'Save',
//               style: TextStyle(
//                 color: Color(0xFFF9F493),
//                 fontWeight: FontWeight.bold,
//                 fontSize: 16,
//               ),
//             ),
//           ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Course selection
//               _sectionTitle('Course', Icons.book_outlined),
//               const SizedBox(height: 10),
//               DropdownButtonFormField<String>(
//                 value: _courseController.text.isEmpty
//                     ? null
//                     : _courseController.text,
//                 decoration: _inputDecoration('Select a course'),
//                 items: _courses
//                     .map((c) => DropdownMenuItem(value: c, child: Text(c)))
//                     .toList(),
//                 onChanged: (val) {
//                   if (val != null) _courseController.text = val;
//                 },
//                 validator: (val) => val == null || val.isEmpty
//                     ? 'Please select a course'
//                     : null,
//               ),
//               const SizedBox(height: 8),
//               TextFormField(
//                 controller: _courseController,
//                 decoration:
//                     _inputDecoration('Or type course name manually'),
//                 style: const TextStyle(fontSize: 14),
//               ),

//               const SizedBox(height: 24),

//               // Time picker
//               _sectionTitle('Reminder Time', Icons.access_time),
//               const SizedBox(height: 10),
//               GestureDetector(
//                 onTap: _pickTime,
//                 child: Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.symmetric(
//                       horizontal: 16, vertical: 18),
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey.shade300),
//                     borderRadius: BorderRadius.circular(12),
//                     color: Colors.grey.shade50,
//                   ),
//                   child: Row(
//                     children: [
//                       const Icon(Icons.access_time,
//                           color: Color(0xFF2A043B), size: 22),
//                       const SizedBox(width: 12),
//                       Text(
//                         _formatTime(_selectedTime),
//                         style: const TextStyle(
//                           fontSize: 22,
//                           fontWeight: FontWeight.w700,
//                           color: Color(0xFF2A043B),
//                         ),
//                       ),
//                       const Spacer(),
//                       const Icon(Icons.chevron_right,
//                           color: Colors.grey, size: 22),
//                     ],
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 24),

//               // Repeat days
//               _sectionTitle('Repeat Days', Icons.repeat),
//               const SizedBox(height: 10),
//               Row(
//                 children: [
//                   _quickSelectBtn('Every Day', () {
//                     setState(
//                         () => _selectedDays = [0, 1, 2, 3, 4, 5, 6]);
//                   }),
//                   const SizedBox(width: 8),
//                   _quickSelectBtn('Weekdays', () {
//                     setState(() => _selectedDays = [0, 1, 2, 3, 4]);
//                   }),
//                   const SizedBox(width: 8),
//                   _quickSelectBtn('Weekends', () {
//                     setState(() => _selectedDays = [5, 6]);
//                   }),
//                 ],
//               ),
//               const SizedBox(height: 12),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: List.generate(7, (index) {
//                   final isSelected = _selectedDays.contains(index);
//                   return GestureDetector(
//                     onTap: () => _toggleDay(index),
//                     child: AnimatedContainer(
//                       duration: const Duration(milliseconds: 200),
//                       width: 42,
//                       height: 42,
//                       decoration: BoxDecoration(
//                         color: isSelected
//                             ? const Color(0xFF2A043B)
//                             : Colors.grey.shade100,
//                         borderRadius: BorderRadius.circular(10),
//                         border: Border.all(
//                           color: isSelected
//                               ? const Color(0xFF2A043B)
//                               : Colors.grey.shade300,
//                         ),
//                       ),
//                       child: Center(
//                         child: Text(
//                           _dayNames[index],
//                           style: TextStyle(
//                             fontSize: 11,
//                             fontWeight: FontWeight.w600,
//                             color: isSelected
//                                 ? Colors.white
//                                 : Colors.black54,
//                           ),
//                         ),
//                       ),
//                     ),
//                   );
//                 }),
//               ),
//               if (_selectedDays.isEmpty)
//                 Padding(
//                   padding: const EdgeInsets.only(top: 6),
//                   child: Text(
//                     'Select at least one day',
//                     style:
//                         TextStyle(fontSize: 12, color: Colors.red.shade400),
//                   ),
//                 ),

//               const SizedBox(height: 24),

//               // Message
//               _sectionTitle(
//                   'Reminder Message (Optional)', Icons.notes),
//               const SizedBox(height: 10),
//               TextFormField(
//                 controller: _messageController,
//                 maxLines: 3,
//                 decoration: _inputDecoration(
//                     'e.g. Time to study! Complete today\'s lesson.'),
//                 style: const TextStyle(fontSize: 14),
//               ),

//               const SizedBox(height: 32),

//               // Save button
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton.icon(
//                   onPressed: _isSaving ? null : _saveReminder,
//                   icon: _isSaving
//                       ? const SizedBox(
//                           width: 18,
//                           height: 18,
//                           child: CircularProgressIndicator(
//                             strokeWidth: 2,
//                             color: Colors.white,
//                           ),
//                         )
//                       : const Icon(Icons.notifications_active, size: 20),
//                   label: Text(
//                     _isSaving ? 'Saving...' : 'Save Reminder',
//                     style: const TextStyle(
//                         fontSize: 16, fontWeight: FontWeight.bold),
//                   ),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFF2A043B),
//                     foregroundColor: Colors.white,
//                     padding: const EdgeInsets.symmetric(vertical: 16),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(14),
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 20),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _sectionTitle(String title, IconData icon) {
//     return Row(
//       children: [
//         Icon(icon, size: 18, color: const Color(0xFF2A043B)),
//         const SizedBox(width: 8),
//         Text(
//           title,
//           style: const TextStyle(
//             fontSize: 15,
//             fontWeight: FontWeight.w700,
//             color: Color(0xFF2A043B),
//           ),
//         ),
//       ],
//     );
//   }

//   InputDecoration _inputDecoration(String hint) {
//     return InputDecoration(
//       hintText: hint,
//       hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 13),
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(12),
//         borderSide: BorderSide(color: Colors.grey.shade300),
//       ),
//       enabledBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(12),
//         borderSide: BorderSide(color: Colors.grey.shade300),
//       ),
//       focusedBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(12),
//         borderSide:
//             const BorderSide(color: Color(0xFF2A043B), width: 2),
//       ),
//       filled: true,
//       fillColor: Colors.grey.shade50,
//       contentPadding:
//           const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//     );
//   }

//   Widget _quickSelectBtn(String label, VoidCallback onTap) {
//     return Expanded(
//       child: GestureDetector(
//         onTap: onTap,
//         child: Container(
//           padding: const EdgeInsets.symmetric(vertical: 8),
//           decoration: BoxDecoration(
//             color: const Color(0xFF2A043B).withOpacity(0.08),
//             borderRadius: BorderRadius.circular(8),
//             border:
//                 Border.all(color: const Color(0xFF2A043B).withOpacity(0.2)),
//           ),
//           child: Center(
//             child: Text(
//               label,
//               style: const TextStyle(
//                 fontSize: 11,
//                 fontWeight: FontWeight.w600,
//                 color: Color(0xFF2A043B),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

// ==================== NOTIFICATION SERVICE ====================

class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  static bool _initialized = false;

  static Future<void> init() async {
    if (_initialized) return;

    tz.initializeTimeZones();
    _setLocalTimezone();

    const AndroidInitializationSettings android =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings ios = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    await _plugin.initialize(
      const InitializationSettings(android: android, iOS: ios),
    );

    await _requestPermissions();

    _initialized = true;
    debugPrint('✅ NotificationService initialized. Local TZ: ${tz.local.name}');
  }

  // ✅ FIXED: Hardcoded offset map — loop was unreliable and slow
  static void _setLocalTimezone() {
    try {
      final int offsetMinutes = DateTime.now().timeZoneOffset.inMinutes;
      debugPrint('🕐 Device UTC offset: $offsetMinutes minutes');

      // Common timezone offset → IANA name map
      const Map<int, String> offsetToTz = {
        -720: 'Pacific/Auckland',   // UTC-12
        -660: 'Pacific/Samoa',      // UTC-11
        -600: 'Pacific/Honolulu',   // UTC-10
        -540: 'America/Anchorage',  // UTC-9
        -480: 'America/Los_Angeles',// UTC-8
        -420: 'America/Denver',     // UTC-7
        -360: 'America/Chicago',    // UTC-6
        -300: 'America/New_York',   // UTC-5
        -240: 'America/Caracas',    // UTC-4
        -180: 'America/Sao_Paulo',  // UTC-3
        -120: 'Atlantic/South_Georgia', // UTC-2
        -60:  'Atlantic/Azores',    // UTC-1
        0:    'Europe/London',      // UTC+0
        60:   'Europe/Paris',       // UTC+1
        120:  'Europe/Istanbul',    // UTC+2
        180:  'Asia/Riyadh',        // UTC+3
        210:  'Asia/Tehran',        // UTC+3:30
        240:  'Asia/Dubai',         // UTC+4
        270:  'Asia/Kabul',         // UTC+4:30
        300:  'Asia/Karachi',       // UTC+5  ← Pakistan
        330:  'Asia/Kolkata',       // UTC+5:30
        345:  'Asia/Kathmandu',     // UTC+5:45
        360:  'Asia/Dhaka',         // UTC+6
        390:  'Asia/Rangoon',       // UTC+6:30
        420:  'Asia/Bangkok',       // UTC+7
        480:  'Asia/Shanghai',      // UTC+8
        540:  'Asia/Tokyo',         // UTC+9
        570:  'Australia/Adelaide', // UTC+9:30
        600:  'Australia/Sydney',   // UTC+10
        660:  'Pacific/Guadalcanal',// UTC+11
        720:  'Pacific/Auckland',   // UTC+12
      };

      final String? tzName = offsetToTz[offsetMinutes];
      if (tzName != null) {
        tz.setLocalLocation(tz.getLocation(tzName));
        debugPrint('✅ Timezone set to: $tzName');
      } else {
        debugPrint('⚠️ No TZ match for offset $offsetMinutes, using UTC');
      }
    } catch (e) {
      debugPrint('❌ Timezone error: $e');
    }
  }

  static Future<void> _requestPermissions() async {
    if (Platform.isAndroid) {
      final androidImpl = _plugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();
      if (androidImpl != null) {
        final notifGranted =
            await androidImpl.requestNotificationsPermission();
        final alarmGranted =
            await androidImpl.requestExactAlarmsPermission();
        debugPrint(
            '🔔 Android permissions — notifications: $notifGranted, exactAlarm: $alarmGranted');
      }
    } else if (Platform.isIOS) {
      final iosImpl = _plugin
          .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>();
      final granted = await iosImpl?.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
      debugPrint('🔔 iOS permission granted: $granted');
    }
  }

  // ✅ TEST NOTIFICATION — fires in 10 seconds to confirm plugin works
  static Future<void> sendTestNotification() async {
    await init();
    final tz.TZDateTime fireTime =
        tz.TZDateTime.now(tz.local).add(const Duration(seconds: 10));

    debugPrint('🧪 Test notification scheduled for: $fireTime');

    await _plugin.zonedSchedule(
      99999, // unique test ID
      '🧪 Test Notification',
      'If you see this, notifications are working!',
      fireTime,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'learning_reminders_channel',
          'Learning Reminders',
          channelDescription: 'Scheduled learning reminder notifications',
          importance: Importance.max,
          priority: Priority.high,
          playSound: true,
          enableVibration: true,
        ),
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
    debugPrint('✅ Test notification scheduled successfully');
  }

  static Future<void> scheduleReminder(LearningReminder reminder) async {
    await init();
    await cancelReminder(reminder.id);

    if (!reminder.isActive || reminder.repeatDays.isEmpty) return;

    debugPrint(
        '📅 Scheduling reminder "${reminder.courseName}" at ${reminder.time.hour}:${reminder.time.minute.toString().padLeft(2, "0")} on days ${reminder.repeatDays}');

    for (final day in reminder.repeatDays) {
      await _scheduleWeekly(
        id: _notifId(reminder.id, day),
        title: '📚 Time to Learn!',
        body: reminder.message.isNotEmpty
            ? reminder.message
            : 'Continue your ${reminder.courseName} course',
        weekday: day + 1,
        hour: reminder.time.hour,
        minute: reminder.time.minute,
      );
    }
  }

  static Future<void> _scheduleWeekly({
    required int id,
    required String title,
    required String body,
    required int weekday,
    required int hour,
    required int minute,
  }) async {
    final tz.TZDateTime now = tz.TZDateTime.now(tz.local);

    tz.TZDateTime scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
      0,
    );

    int safety = 0;
    while (scheduled.weekday != weekday || scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
      if (++safety > 14) break;
    }

    debugPrint(
        '  → Notif ID $id | weekday $weekday | fires at: $scheduled');

    await _plugin.zonedSchedule(
      id,
      title,
      body,
      scheduled,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'learning_reminders_channel',
          'Learning Reminders',
          channelDescription: 'Scheduled learning reminder notifications',
          importance: Importance.max,
          priority: Priority.high,
          playSound: true,
          enableVibration: true,
        ),
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  static Future<void> cancelReminder(String reminderId) async {
    await init();
    for (int day = 0; day < 7; day++) {
      await _plugin.cancel(_notifId(reminderId, day));
    }
    debugPrint('🗑️ Cancelled notifications for reminder: $reminderId');
  }

  static int _notifId(String reminderId, int day) {
    return (reminderId.hashCode.abs() % 1000000) * 10 + day;
  }
}

// ==================== MODELS ====================

class LearningReminder {
  final String id;
  final String courseName;
  final TimeOfDay time;
  final List<int> repeatDays;
  final String message;
  final bool isActive;

  LearningReminder({
    required this.id,
    required this.courseName,
    required this.time,
    required this.repeatDays,
    required this.message,
    this.isActive = true,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'courseName': courseName,
        'timeHour': time.hour,
        'timeMinute': time.minute,
        'repeatDays': repeatDays,
        'message': message,
        'isActive': isActive,
      };

  factory LearningReminder.fromJson(Map<String, dynamic> json) =>
      LearningReminder(
        id: json['id'],
        courseName: json['courseName'],
        time: TimeOfDay(hour: json['timeHour'], minute: json['timeMinute']),
        repeatDays: List<int>.from(json['repeatDays']),
        message: json['message'],
        isActive: json['isActive'] ?? true,
      );

  LearningReminder copyWith({bool? isActive}) => LearningReminder(
        id: id,
        courseName: courseName,
        time: time,
        repeatDays: repeatDays,
        message: message,
        isActive: isActive ?? this.isActive,
      );
}

// ==================== MAIN SCREEN ====================

class LearningRemindersScreen extends StatefulWidget {
  const LearningRemindersScreen({super.key});

  @override
  State<LearningRemindersScreen> createState() =>
      _LearningRemindersScreenState();
}

class _LearningRemindersScreenState extends State<LearningRemindersScreen> {
  List<LearningReminder> _reminders = [];
  bool _isLoading = true;

  static const String _storageKey = 'learning_reminders';
  final List<String> _dayNames = [
    'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'
  ];

  @override
  void initState() {
    super.initState();
    NotificationService.init();
    _loadReminders();
  }

  Future<void> _loadReminders() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? data = prefs.getString(_storageKey);
      if (data != null && data.isNotEmpty) {
        final List<dynamic> list = json.decode(data);
        setState(() {
          _reminders = list.map((e) => LearningReminder.fromJson(e)).toList();
        });
      }
    } catch (_) {}
    setState(() => _isLoading = false);
  }

  Future<void> _saveReminders() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _storageKey,
        json.encode(_reminders.map((r) => r.toJson()).toList()),
      );
    } catch (_) {}
  }

  Future<void> _deleteReminder(String id) async {
    await NotificationService.cancelReminder(id);
    setState(() => _reminders.removeWhere((r) => r.id == id));
    await _saveReminders();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Reminder deleted'),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  Future<void> _toggleReminder(String id) async {
    setState(() {
      final index = _reminders.indexWhere((r) => r.id == id);
      if (index != -1) {
        _reminders[index] =
            _reminders[index].copyWith(isActive: !_reminders[index].isActive);
      }
    });
    await _saveReminders();

    final reminder = _reminders.firstWhere((r) => r.id == id);
    if (reminder.isActive) {
      await NotificationService.scheduleReminder(reminder);
    } else {
      await NotificationService.cancelReminder(id);
    }
  }

  Future<void> _openAddReminderScreen() async {
    final result = await Navigator.of(context).push<LearningReminder>(
      MaterialPageRoute(builder: (_) => const AddReminderScreen()),
    );
    if (result != null) {
      setState(() => _reminders.add(result));
      await _saveReminders();
      await NotificationService.scheduleReminder(result);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Reminder added & scheduled! ✅'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }

  String _formatTime(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  String _formatDays(List<int> days) {
    if (days.isEmpty) return 'No repeat';
    if (days.length == 7) return 'Every day';
    if (days.length == 5 && !days.contains(5) && !days.contains(6)) {
      return 'Weekdays';
    }
    if (days.length == 2 && days.contains(5) && days.contains(6)) {
      return 'Weekends';
    }
    return days.map((d) => _dayNames[d]).join(', ');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Learning Reminders',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        // ✅ TEST BUTTON — tap to send a notification in 10 seconds
        actions: [
          IconButton(
            icon: const Icon(Icons.bug_report, color: Colors.grey),
            tooltip: 'Send test notification (10s)',
            onPressed: () async {
              await NotificationService.sendTestNotification();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                        '🧪 Test notification fires in 10 seconds. Stay on this screen or lock phone.'),
                    backgroundColor: Colors.blue,
                    duration: Duration(seconds: 5),
                  ),
                );
              }
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 24.0, vertical: 40.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Set up push notifications to stay\non track for your learning goals.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24),
                  InkWell(
                    onTap: _openAddReminderScreen,
                    borderRadius: BorderRadius.circular(8),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.add, color: Colors.black, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'Add a learning reminder',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  if (_reminders.isEmpty)
                    Expanded(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.notifications_none,
                                size: 64, color: Colors.grey.shade300),
                            const SizedBox(height: 16),
                            Text(
                              'No reminders yet',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey.shade500,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Tap "+ Add a learning reminder" to get started',
                              style: TextStyle(
                                  fontSize: 13, color: Colors.grey.shade400),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    Expanded(
                      child: ListView.separated(
                        itemCount: _reminders.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final reminder = _reminders[index];
                          return _ReminderCard(
                            reminder: reminder,
                            formatTime: _formatTime,
                            formatDays: _formatDays,
                            onToggle: () => _toggleReminder(reminder.id),
                            onDelete: () => _deleteReminder(reminder.id),
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
    );
  }
}

// ==================== REMINDER CARD ====================

class _ReminderCard extends StatelessWidget {
  final LearningReminder reminder;
  final String Function(TimeOfDay) formatTime;
  final String Function(List<int>) formatDays;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const _ReminderCard({
    required this.reminder,
    required this.formatTime,
    required this.formatDays,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: reminder.isActive
              ? const Color(0xFF2A043B).withOpacity(0.3)
              : Colors.grey.shade200,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2A043B).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.book_outlined,
                      color: Color(0xFF2A043B), size: 18),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    reminder.courseName,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: reminder.isActive
                          ? const Color(0xFF2A043B)
                          : Colors.grey,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Switch(
                  value: reminder.isActive,
                  onChanged: (_) => onToggle(),
                  activeColor: const Color(0xFF2A043B),
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline,
                      color: Colors.red, size: 20),
                  onPressed: onDelete,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(height: 1),
            const SizedBox(height: 12),
            Row(
              children: [
                Row(
                  children: [
                    Icon(Icons.access_time,
                        size: 16,
                        color: reminder.isActive
                            ? const Color(0xFF868528)
                            : Colors.grey),
                    const SizedBox(width: 6),
                    Text(
                      formatTime(reminder.time),
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: reminder.isActive
                            ? const Color(0xFF2A043B)
                            : Colors.grey,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Row(
                    children: [
                      Icon(Icons.repeat,
                          size: 14,
                          color: reminder.isActive
                              ? const Color(0xFF868528)
                              : Colors.grey),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          formatDays(reminder.repeatDays),
                          style: TextStyle(
                            fontSize: 13,
                            color: reminder.isActive
                                ? Colors.black54
                                : Colors.grey,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (reminder.message.isNotEmpty) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.notes,
                      size: 14,
                      color: reminder.isActive
                          ? Colors.black38
                          : Colors.grey),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      reminder.message,
                      style: TextStyle(
                        fontSize: 12,
                        color: reminder.isActive
                            ? Colors.black45
                            : Colors.grey,
                        fontStyle: FontStyle.italic,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ==================== ADD REMINDER SCREEN ====================

class AddReminderScreen extends StatefulWidget {
  const AddReminderScreen({super.key});

  @override
  State<AddReminderScreen> createState() => _AddReminderScreenState();
}

class _AddReminderScreenState extends State<AddReminderScreen> {
  final _formKey = GlobalKey<FormState>();

  String? _selectedCourse;
  final _manualCourseController = TextEditingController();
  final _messageController = TextEditingController();
  bool _useManualInput = false;

  TimeOfDay _selectedTime = TimeOfDay.now();
  List<int> _selectedDays = [0, 1, 2, 3, 4];
  bool _isSaving = false;

  final List<String> _dayNames = [
    'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'
  ];

  final List<String> _courses = [
    'Data Science',
    'Data Analytics',
    'Artificial Intelligence',
    'WordPress Development',
    'Digital Marketing',
    'SEO',
    'Graphic Designing',
    'Other (type below)',
  ];

  @override
  void dispose() {
    _manualCourseController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  String get _effectiveCourseName {
    if (_useManualInput) return _manualCourseController.text.trim();
    return _selectedCourse ?? '';
  }

  Future<void> _pickTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: Color(0xFF2A043B),
            onPrimary: Colors.white,
            surface: Colors.white,
            onSurface: Colors.black,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _selectedTime = picked);
  }

  void _toggleDay(int day) {
    setState(() {
      if (_selectedDays.contains(day)) {
        _selectedDays.remove(day);
      } else {
        _selectedDays.add(day);
        _selectedDays.sort();
      }
    });
  }

  void _saveReminder() {
    if (!_formKey.currentState!.validate()) return;
    if (_effectiveCourseName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter or select a course name'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    if (_selectedDays.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select at least one day'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _isSaving = true);

    final reminder = LearningReminder(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      courseName: _effectiveCourseName,
      time: _selectedTime,
      repeatDays: List<int>.from(_selectedDays),
      message: _messageController.text.trim(),
    );

    Navigator.of(context).pop(reminder);
  }

  String _formatTime(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF2A043B),
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Add Learning Reminder',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: _isSaving ? null : _saveReminder,
            child: const Text(
              'Save',
              style: TextStyle(
                color: Color(0xFFF9F493),
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sectionTitle('Course', Icons.book_outlined),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: _selectedCourse,
                decoration: _inputDecoration('Select a course'),
                items: _courses
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (val) {
                  setState(() {
                    _selectedCourse = val;
                    _useManualInput =
                        val != null && val.startsWith('Other');
                    if (!_useManualInput) _manualCourseController.clear();
                  });
                },
                validator: (val) {
                  if (!_useManualInput && (val == null || val.isEmpty)) {
                    return 'Please select a course';
                  }
                  return null;
                },
              ),
              if (_useManualInput) ...[
                const SizedBox(height: 10),
                TextFormField(
                  controller: _manualCourseController,
                  decoration: _inputDecoration('Type your course name'),
                  style: const TextStyle(fontSize: 14),
                  validator: (val) {
                    if (_useManualInput &&
                        (val == null || val.trim().isEmpty)) {
                      return 'Please enter your course name';
                    }
                    return null;
                  },
                ),
              ],

              const SizedBox(height: 24),
              _sectionTitle('Reminder Time', Icons.access_time),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: _pickTime,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 18),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.grey.shade50,
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.access_time,
                          color: Color(0xFF2A043B), size: 22),
                      const SizedBox(width: 12),
                      Text(
                        _formatTime(_selectedTime),
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF2A043B),
                        ),
                      ),
                      const Spacer(),
                      const Icon(Icons.chevron_right,
                          color: Colors.grey, size: 22),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),
              _sectionTitle('Repeat Days', Icons.repeat),
              const SizedBox(height: 10),
              Row(
                children: [
                  _quickSelectBtn('Every Day',
                      () => setState(() => _selectedDays = [0,1,2,3,4,5,6])),
                  const SizedBox(width: 8),
                  _quickSelectBtn('Weekdays',
                      () => setState(() => _selectedDays = [0,1,2,3,4])),
                  const SizedBox(width: 8),
                  _quickSelectBtn('Weekends',
                      () => setState(() => _selectedDays = [5,6])),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(7, (index) {
                  final isSelected = _selectedDays.contains(index);
                  return GestureDetector(
                    onTap: () => _toggleDay(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF2A043B)
                            : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF2A043B)
                              : Colors.grey.shade300,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          _dayNames[index],
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: isSelected
                                ? Colors.white
                                : Colors.black54,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
              if (_selectedDays.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    'Select at least one day',
                    style: TextStyle(
                        fontSize: 12, color: Colors.red.shade400),
                  ),
                ),

              const SizedBox(height: 24),
              _sectionTitle('Reminder Message (Optional)', Icons.notes),
              const SizedBox(height: 10),
              TextFormField(
                controller: _messageController,
                maxLines: 3,
                decoration: _inputDecoration(
                    "e.g. Time to study! Complete today's lesson."),
                style: const TextStyle(fontSize: 14),
              ),

              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _isSaving ? null : _saveReminder,
                  icon: _isSaving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.notifications_active, size: 20),
                  label: Text(
                    _isSaving ? 'Saving...' : 'Save Reminder',
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2A043B),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 18, color: const Color(0xFF2A043B)),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Color(0xFF2A043B),
          ),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 13),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF2A043B), width: 2),
      ),
      filled: true,
      fillColor: Colors.grey.shade50,
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }

  Widget _quickSelectBtn(String label, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF2A043B).withOpacity(0.08),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
                color: const Color(0xFF2A043B).withOpacity(0.2)),
          ),
          child: Center(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Color(0xFF2A043B),
              ),
            ),
          ),
        ),
      ),
    );
  }
}