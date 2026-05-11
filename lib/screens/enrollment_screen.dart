

// import 'package:flutter/material.dart';
// import 'dart:convert';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:itechskill_app/services/api_service.dart';
// import 'package:http/http.dart' as http;

// // ═══════════════════════════════════════════════════════════════════════════════
// // ─── ENROLLMENT MODAL ────────────────────────────────────────────────────────
// // ═══════════════════════════════════════════════════════════════════════════════

// class EnrollmentModal extends StatefulWidget {
//   final Map<String, dynamic>? course;
//   final VoidCallback onClose;
//   final Map<String, dynamic>? user;

//   const EnrollmentModal({
//     super.key,
//     this.course,
//     required this.onClose,
//     this.user,
//   });

//   @override
//   State<EnrollmentModal> createState() => _EnrollmentModalState();
// }

// class _EnrollmentModalState extends State<EnrollmentModal> {
//   late TextEditingController _nameController;
//   late TextEditingController _emailController;
//   late TextEditingController _phoneController;
//   late TextEditingController _ageController;
//   late TextEditingController _countryController;
//   late TextEditingController _messageController;

//   String _gender = '';
//   String _interestedIn = '';
//   String _selectedProgram = '';
//   String _programFee = '';

//   List<dynamic> _courses = [];
//   List<dynamic> _diplomas = [];
//   bool _fetchingData = true;
//   bool _submitted = false;
//   bool _loading = false;

//   int get _discountPercent => widget.course?['discountPercent'] ?? 0;

//   @override
//   void initState() {
//     super.initState();
//     final user = widget.user;

//     _nameController = TextEditingController(
//       text: user?['fullName']?.toString() ?? user?['name']?.toString() ?? '',
//     );
//     _emailController = TextEditingController(
//       text: user?['email']?.toString() ?? '',
//     );
//     _phoneController = TextEditingController(
//       text: user?['phone']?.toString() ?? '',
//     );
//     _ageController = TextEditingController();
//     _countryController = TextEditingController();
//     _messageController = TextEditingController();

//     _interestedIn = widget.course != null
//         ? (widget.course!['category'] == 'diploma' ? 'Diploma' : 'Course')
//         : '';
//     _selectedProgram = widget.course?['title'] ?? '';
//     _programFee = widget.course?['installmentFee']?.toString() ?? '';

//     _fetchData();
//   }

//   @override
//   void dispose() {
//     _nameController.dispose();
//     _emailController.dispose();
//     _phoneController.dispose();
//     _ageController.dispose();
//     _countryController.dispose();
//     _messageController.dispose();
//     super.dispose();
//   }

//   // ── Fetch courses + diplomas via ApiService ──────────────────────────────────
//   Future<void> _fetchData() async {
//     setState(() => _fetchingData = true);

//     try {
//       // ── Programs ──
//       final programsResponse = await ApiService.getAllPrograms();
//       if (programsResponse != null && programsResponse['data'] is List) {
//         final all = programsResponse['data'] as List;
//         setState(() {
//           // Keep all active courses (both professional + short) for the dropdown
//           _courses = all
//               .where((p) =>
//                   p['isActive'] != false &&
//                   (p['category'] == 'professional' ||
//                       p['category'] == 'short'))
//               .toList();
//         });
//       }
//     } catch (e) {
//       debugPrint('Error fetching programs: $e');
//       setState(() => _courses = []);
//     }

//     try {
//       // ── Diplomas ──
//       final diplomasResponse = await ApiService.getDiplomas();
//       if (diplomasResponse != null) {
//         setState(() {
//           _diplomas = (diplomasResponse as List)
//               .where((d) => d['isActive'] != false)
//               .toList();
//         });
//       }
//     } catch (e) {
//       debugPrint('Error fetching diplomas: $e');
//       setState(() => _diplomas = []);
//     }

//     setState(() => _fetchingData = false);
//   }

//   // ── Helpers ──────────────────────────────────────────────────────────────────
//   double? _getDiscountedFee(String fee) {
//     if (fee.isEmpty || _discountPercent == 0) return null;
//     final numeric = double.tryParse(fee.replaceAll(RegExp(r'[^0-9.]'), ''));
//     if (numeric == null) return null;
//     return numeric * (1 - _discountPercent / 100);
//   }

//   String? _validate() {
//     if (_nameController.text.trim().isEmpty) return 'Name is required';
//     if (_emailController.text.trim().isEmpty) return 'Email is required';
//     if (!RegExp(r'^[^@]+@[^@]+\.[^@]+')
//         .hasMatch(_emailController.text.trim())) {
//       return 'Enter a valid email';
//     }
//     if (_phoneController.text.trim().isEmpty) return 'Phone is required';
//     if (!RegExp(r'^[0-9+\-\s]{10,15}$')
//         .hasMatch(_phoneController.text.trim())) {
//       return 'Enter a valid phone number';
//     }
//     if (_ageController.text.trim().isEmpty) return 'Age is required';
//     final age = int.tryParse(_ageController.text.trim());
//     if (age == null || age < 10 || age > 70) {
//       return 'Enter a valid age (10–70)';
//     }
//     if (_gender.isEmpty) return 'Please select gender';
//     if (_countryController.text.trim().isEmpty) {
//       return 'Please enter your country';
//     }
//     if (_interestedIn.isEmpty) return 'Please select type';
//     if (_selectedProgram.isEmpty) return 'Please select a program';
//     return null;
//   }

//   // ── Submit using ApiService.baseUrl so it always points to production ────────
//   Future<void> _handleSubmit() async {
//     final error = _validate();
//     if (error != null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(error), backgroundColor: Colors.red),
//       );
//       return;
//     }

//     setState(() => _loading = true);

//     String finalFee = _programFee;
//     final discounted = _getDiscountedFee(_programFee);
//     if (_discountPercent > 0 && discounted != null) {
//       finalFee =
//           'PKR ${discounted.toInt()} ($_discountPercent% discount from Spin Wheel. Original: $_programFee)';
//     }

//     try {
//       // Uses ApiService.baseUrl → always https://itechskill.com/api
//       final headers = await _authHeaders();
//       final url = Uri.parse('${ApiService.baseUrl}/inquiries');
//       final response = await http.post(
//         url,
//         headers: headers,
//         body: jsonEncode({
//           'name': _nameController.text.trim(),
//           'email': _emailController.text.trim(),
//           'phone': _phoneController.text.trim(),
//           'age': int.tryParse(_ageController.text.trim()),
//           'gender': _gender,
//           'country': _countryController.text.trim(),
//           'interestedIn': _interestedIn,
//           'program': _selectedProgram,
//           'programFee': finalFee,
//           'message': _messageController.text.trim(),
//         }),
//       );

//       if (response.statusCode != 200 && response.statusCode != 201) {
//         debugPrint('Enrollment error: ${response.body}');
//       }
//     } catch (err) {
//       debugPrint('Enrollment submit error: $err');
//     }

//     setState(() {
//       _loading = false;
//       _submitted = true;
//     });
//   }

//   Future<Map<String, String>> _authHeaders() async {
//     final token = await ApiService.getToken();
//     return {
//       'Content-Type': 'application/json',
//       'Accept': 'application/json',
//       if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
//     };
//   }

//   void _handleProgramChange(String value) {
//     setState(() {
//       _selectedProgram = value;
//       if (_interestedIn == 'Course') {
//         final found = _courses.firstWhere(
//           (c) => c['title'] == value,
//           orElse: () => <String, dynamic>{},
//         );
//         _programFee = found['installmentFee']?.toString() ??
//             found['discountedFee']?.toString() ??
//             found['fee']?.toString() ??
//             '';
//       } else if (_interestedIn == 'Diploma') {
//         final found = _diplomas.firstWhere(
//           (d) => d['title'] == value,
//           orElse: () => <String, dynamic>{},
//         );
//         final price = found['price'];
//         _programFee = found['installmentFee']?.toString() ??
//             found['fee']?.toString() ??
//             (price == 0
//                 ? 'Free'
//                 : price != null
//                     ? 'PKR $price'
//                     : '');
//       }
//     });
//   }

//   void _handleInterestedInChange(String value) {
//     setState(() {
//       _interestedIn = value;
//       _selectedProgram = '';
//       _programFee = '';
//     });
//   }

//   // ═══════════════════════════════════════════════════════════════════════════
//   // BUILD
//   // ═══════════════════════════════════════════════════════════════════════════
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;

//     return Dialog(
//       insetPadding:
//           const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
//       child: Container(
//         width: screenWidth.clamp(0.0, 520.0),
//         constraints: BoxConstraints(maxHeight: screenHeight * 0.88),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(18),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             _buildHeader(),
//             if (widget.course != null &&
//                 widget.course!['installmentFee'] != null)
//               _buildFeeStrip(),
//             Expanded(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.all(16),
//                 child:
//                     _submitted ? _buildSuccessScreen() : _buildForm(),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ── Header ───────────────────────────────────────────────────────────────────
//   Widget _buildHeader() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Color(0xFF22013A), Color(0xFF7C1ABD), Color(0xFF8E5203)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.only(
//           topLeft: Radius.circular(18),
//           topRight: Radius.circular(18),
//         ),
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             width: 40,
//             height: 40,
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.15),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: const Icon(Icons.assignment_outlined,
//                 color: Colors.white, size: 20),
//           ),
//           const SizedBox(width: 12),
//           const Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   'Enrollment Application',
//                   style: TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.w700,
//                     color: Colors.white,
//                   ),
//                 ),
//                 SizedBox(height: 3),
//                 Text(
//                   'ITechSkill — Fill in your details below',
//                   style: TextStyle(fontSize: 11, color: Colors.white70),
//                 ),
//               ],
//             ),
//           ),
//           GestureDetector(
//             onTap: widget.onClose,
//             child: Container(
//               width: 30,
//               height: 30,
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.15),
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child:
//                   const Icon(Icons.close, color: Colors.white, size: 16),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── Fee strip (shown when course is pre-selected) ────────────────────────────
//   Widget _buildFeeStrip() {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//       decoration: BoxDecoration(
//         color: const Color(0xFFFAF5FF),
//         border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _buildFeeItem(
//               '💰 Installment:',
//               widget.course!['installmentFee']?.toString() ?? ''),
//           const SizedBox(height: 4),
//           _buildFeeItem(
//               '🏷️ Advance:',
//               widget.course!['discountedFee']?.toString() ?? ''),
//           const SizedBox(height: 4),
//           _buildFeeItem(
//               '⏱ Duration:',
//               widget.course!['duration']?.toString() ?? ''),
//         ],
//       ),
//     );
//   }

//   Widget _buildFeeItem(String label, String value) {
//     return Row(
//       children: [
//         Text(label,
//             style: const TextStyle(
//                 fontSize: 12, color: Color(0xFF4B3F6B))),
//         const SizedBox(width: 4),
//         Flexible(
//           child: Text(
//             value,
//             style: const TextStyle(
//                 fontSize: 12,
//                 fontWeight: FontWeight.bold,
//                 color: Color(0xFF1A1228)),
//             overflow: TextOverflow.ellipsis,
//           ),
//         ),
//       ],
//     );
//   }

//   // ── Main form ─────────────────────────────────────────────────────────────────
//   Widget _buildForm() {
//     return Form(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _buildTextField(
//               'Full Name *', _nameController, Icons.person_outline),
//           const SizedBox(height: 12),
//           _buildTextField('Phone / WhatsApp *', _phoneController,
//               Icons.phone_outlined),
//           const SizedBox(height: 12),
//           _buildTextField('Email Address *', _emailController,
//               Icons.email_outlined),
//           const SizedBox(height: 12),
//           _buildTextField('Age *', _ageController, Icons.cake_outlined,
//               keyboardType: TextInputType.number),
//           const SizedBox(height: 12),
//           _buildGenderDropdown(),
//           const SizedBox(height: 12),
//           _buildTextField(
//               'Country *', _countryController, Icons.public_outlined),
//           const SizedBox(height: 12),
//           _buildInterestedInDropdown(),
//           const SizedBox(height: 12),
//           if (_interestedIn.isNotEmpty) _buildProgramDropdown(),
//           if (_interestedIn.isNotEmpty) const SizedBox(height: 12),
//           if (_programFee.isNotEmpty) _buildFeeDisplay(),
//           if (_programFee.isNotEmpty) const SizedBox(height: 12),
//           _buildMessageField(),
//           const SizedBox(height: 18),
//           SizedBox(
//             width: double.infinity,
//             height: 48,
//             child: ElevatedButton(
//               onPressed: _loading ? null : _handleSubmit,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color(0xFF22013A),
//                 foregroundColor: Colors.white,
//                 shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10)),
//               ),
//               child: _loading
//                   ? const SizedBox(
//                       width: 22,
//                       height: 22,
//                       child: CircularProgressIndicator(
//                           strokeWidth: 2.5, color: Colors.white),
//                     )
//                   : const Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(Icons.send, size: 16),
//                         SizedBox(width: 8),
//                         Text('Submit Application',
//                             style:
//                                 TextStyle(fontWeight: FontWeight.w800)),
//                       ],
//                     ),
//             ),
//           ),
//           const SizedBox(height: 10),
//           const Center(
//             child: Text(
//               '🔒 Your information is safe and only used for enrollment purposes.',
//               style: TextStyle(
//                   fontSize: 11, color: Color(0xFF9B8DB0)),
//               textAlign: TextAlign.center,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── Form field widgets ────────────────────────────────────────────────────────
//   Widget _buildTextField(
//     String label,
//     TextEditingController controller,
//     IconData icon, {
//     TextInputType keyboardType = TextInputType.text,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(label,
//             style: const TextStyle(
//                 fontSize: 12,
//                 fontWeight: FontWeight.w700,
//                 color: Color(0xFF22013A))),
//         const SizedBox(height: 5),
//         TextFormField(
//           controller: controller,
//           keyboardType: keyboardType,
//           decoration: InputDecoration(
//             prefixIcon:
//                 Icon(icon, size: 18, color: Colors.grey.shade400),
//             border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(9)),
//             contentPadding: const EdgeInsets.symmetric(
//                 horizontal: 12, vertical: 10),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildGenderDropdown() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text('Gender *',
//             style: TextStyle(
//                 fontSize: 12,
//                 fontWeight: FontWeight.w700,
//                 color: Color(0xFF22013A))),
//         const SizedBox(height: 5),
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 12),
//           decoration: BoxDecoration(
//             border: Border.all(color: Colors.grey.shade300),
//             borderRadius: BorderRadius.circular(9),
//           ),
//           child: DropdownButtonHideUnderline(
//             child: DropdownButton<String>(
//               value: _gender.isEmpty ? null : _gender,
//               hint: const Text('Select gender'),
//               isExpanded: true,
//               items: ['Male', 'Female', 'Prefer not to say'].map((g) {
//                 return DropdownMenuItem(value: g, child: Text(g));
//               }).toList(),
//               onChanged: (value) =>
//                   setState(() => _gender = value!),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildInterestedInDropdown() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text('Interested In *',
//             style: TextStyle(
//                 fontSize: 12,
//                 fontWeight: FontWeight.w700,
//                 color: Color(0xFF22013A))),
//         const SizedBox(height: 5),
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 12),
//           decoration: BoxDecoration(
//             border: Border.all(color: Colors.grey.shade300),
//             borderRadius: BorderRadius.circular(9),
//           ),
//           child: DropdownButtonHideUnderline(
//             child: DropdownButton<String>(
//               value: _interestedIn.isEmpty ? null : _interestedIn,
//               hint: const Text('Select type'),
//               isExpanded: true,
//               items: const [
//                 DropdownMenuItem(
//                     value: 'Course', child: Text('Course')),
//                 DropdownMenuItem(
//                     value: 'Diploma', child: Text('Diploma')),
//               ],
//               onChanged: (value) =>
//                   _handleInterestedInChange(value!),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildProgramDropdown() {
//     final items =
//         _interestedIn == 'Course' ? _courses : _diplomas;
//     final label = _interestedIn == 'Course'
//         ? 'Select Course *'
//         : 'Select Diploma *';

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(label,
//             style: const TextStyle(
//                 fontSize: 12,
//                 fontWeight: FontWeight.w700,
//                 color: Color(0xFF22013A))),
//         const SizedBox(height: 5),
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 12),
//           decoration: BoxDecoration(
//             border: Border.all(color: Colors.grey.shade300),
//             borderRadius: BorderRadius.circular(9),
//           ),
//           child: DropdownButtonHideUnderline(
//             child: DropdownButton<String>(
//               value: _selectedProgram.isEmpty
//                   ? null
//                   : _selectedProgram,
//               hint: Text(_fetchingData
//                   ? 'Loading...'
//                   : items.isEmpty
//                       ? 'No ${_interestedIn.toLowerCase()}s available'
//                       : '— select a ${_interestedIn.toLowerCase()} —'),
//               isExpanded: true,
//               items: _fetchingData
//                   ? [
//                       const DropdownMenuItem(
//                           value: '', child: Text('Loading...'))
//                     ]
//                   : items.isEmpty
//                       ? [
//                           const DropdownMenuItem(
//                               value: '',
//                               child: Text('No items available'))
//                         ]
//                       : items.map((item) {
//                           final title =
//                               item['title']?.toString() ?? '';
//                           String? fee;
//                           if (_interestedIn == 'Course') {
//                             fee =
//                                 item['installmentFee']?.toString() ??
//                                     item['discountedFee']
//                                         ?.toString() ??
//                                     item['fee']?.toString();
//                           } else {
//                             final price = item['price'];
//                             fee =
//                                 item['installmentFee']?.toString() ??
//                                     item['fee']?.toString() ??
//                                     (price == 0
//                                         ? 'Free'
//                                         : price != null
//                                             ? 'PKR $price'
//                                             : null);
//                           }
//                           final displayText =
//                               fee != null && fee.isNotEmpty
//                                   ? '$title — $fee'
//                                   : title;
//                           return DropdownMenuItem(
//                             value: title,
//                             child: Text(
//                               displayText,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                           );
//                         }).toList(),
//               onChanged: _fetchingData || items.isEmpty
//                   ? null
//                   : (value) {
//                       if (value != null && value.isNotEmpty) {
//                         _handleProgramChange(value);
//                       }
//                     },
//             ),
//           ),
//         ),
//         if (items.isEmpty && !_fetchingData)
//           Padding(
//             padding: const EdgeInsets.only(top: 8.0),
//             child: Text(
//               'No ${_interestedIn.toLowerCase()}s available. Please contact support.',
//               style:
//                   const TextStyle(fontSize: 11, color: Colors.red),
//             ),
//           ),
//       ],
//     );
//   }

//   Widget _buildFeeDisplay() {
//     final discounted = _getDiscountedFee(_programFee);
//     final hasDiscount = _discountPercent > 0 && discounted != null;

//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         gradient: hasDiscount
//             ? const LinearGradient(
//                 colors: [Color(0xFFF0FDF4), Color(0xFFDCFCE7)])
//             : const LinearGradient(
//                 colors: [Color(0xFFFAF5FF), Color(0xFFFFF8F0)]),
//         border: Border.all(
//             color: hasDiscount
//                 ? Colors.green.shade200
//                 : const Color(0xFFDDD5F0)),
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text('Program Fee',
//               style: TextStyle(
//                   fontSize: 11,
//                   color: Color(0xFF9B8DB0),
//                   fontWeight: FontWeight.w600)),
//           const SizedBox(height: 6),
//           if (hasDiscount) ...[
//             Text(_programFee,
//                 style: const TextStyle(
//                     fontSize: 13,
//                     color: Color(0xFF9CA3AF),
//                     decoration: TextDecoration.lineThrough)),
//             const SizedBox(height: 4),
//             Row(
//               children: [
//                 Text('PKR ${discounted!.toInt()}',
//                     style: const TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                         color: Color(0xFF15803D))),
//                 const SizedBox(width: 8),
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                       horizontal: 8, vertical: 2),
//                   decoration: BoxDecoration(
//                     color: Colors.green.shade100,
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: Text('-$_discountPercent% OFF',
//                       style: const TextStyle(
//                           fontSize: 11,
//                           fontWeight: FontWeight.bold,
//                           color: Color(0xFF15803D))),
//                 ),
//               ],
//             ),
//           ] else ...[
//             Text(_programFee,
//                 style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xFF22013A))),
//           ],
//           const SizedBox(height: 6),
//           Container(
//             padding: const EdgeInsets.symmetric(
//                 horizontal: 10, vertical: 4),
//             decoration: BoxDecoration(
//               color: hasDiscount
//                   ? Colors.green.shade100
//                   : const Color(0xFFFFF8F0),
//               border: Border.all(
//                   color: hasDiscount
//                       ? Colors.green.shade200
//                       : const Color(0xFFF0D9B5)),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Text(
//               hasDiscount
//                   ? '🎉 Spin Wheel Discount!'
//                   : '💡 Payment after confirmation',
//               style: TextStyle(
//                   fontSize: 11,
//                   fontWeight: FontWeight.bold,
//                   color: hasDiscount
//                       ? const Color(0xFF15803D)
//                       : const Color(0xFF8E5203)),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildMessageField() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text('Message',
//             style: TextStyle(
//                 fontSize: 12,
//                 fontWeight: FontWeight.w700,
//                 color: Color(0xFF22013A))),
//         const SizedBox(height: 5),
//         TextFormField(
//           controller: _messageController,
//           maxLines: 3,
//           decoration: InputDecoration(
//             hintText: 'Any questions or preferred batch timing...',
//             border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(9)),
//             contentPadding: const EdgeInsets.symmetric(
//                 horizontal: 12, vertical: 10),
//           ),
//         ),
//       ],
//     );
//   }

//   // ── Success screen ─────────────────────────────────────────────────────────
//   Widget _buildSuccessScreen() {
//     final firstName =
//         _nameController.text.trim().split(' ').first;
//     final discounted = _getDiscountedFee(_programFee);
//     final hasDiscount = _discountPercent > 0 && discounted != null;

//     return Column(
//       children: [
//         const Icon(Icons.celebration,
//             size: 60, color: Color(0xFF22013A)),
//         const SizedBox(height: 16),
//         const Text(
//           'Application Submitted!',
//           style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//               color: Color(0xFF22013A)),
//         ),
//         const SizedBox(height: 8),
//         Text(
//           'Thank you $firstName! Your application for $_selectedProgram has been received.',
//           textAlign: TextAlign.center,
//           style:
//               const TextStyle(fontSize: 14, color: Color(0xFF4B3F6B)),
//         ),
//         const SizedBox(height: 16),
//         if (_programFee.isNotEmpty)
//           Text(
//             hasDiscount
//                 ? 'Your discounted fee is PKR ${discounted!.toInt()} 🎉 ($_discountPercent% spin wheel discount applied!)'
//                 : 'The fee for this program is $_programFee.',
//             textAlign: TextAlign.center,
//             style: const TextStyle(fontSize: 13),
//           ),
//         const SizedBox(height: 20),
//         Container(
//           width: double.infinity,
//           padding: const EdgeInsets.all(14),
//           decoration: BoxDecoration(
//             color: const Color(0xFFFAF5FF),
//             border: Border.all(color: const Color(0xFFEDE9F8)),
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text('WHAT HAPPENS NEXT?',
//                   style: TextStyle(
//                       fontSize: 11,
//                       fontWeight: FontWeight.bold,
//                       color: Color(0xFF7C3AED))),
//               const SizedBox(height: 12),
//               _buildStep(
//                 '1',
//                 'Our team reviews your application',
//                 'We\'ll contact you at ${_phoneController.text} or ${_emailController.text} within 24 hours',
//               ),
//               _buildStep(
//                 '2',
//                 'Seat confirmation & payment details',
//                 'We\'ll share our JazzCash / Easypaisa / bank account details with you',
//               ),
//               _buildStep(
//                 '3',
//                 'Make payment & send screenshot',
//                 'Send your payment proof via WhatsApp to confirm your seat',
//               ),
//               _buildStep(
//                 '4',
//                 'Get course access',
//                 'Your account will be activated and you\'ll receive login credentials',
//                 isLast: true,
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 16),
//         SizedBox(
//           width: double.infinity,
//           child: ElevatedButton.icon(
//             onPressed: () async {
//               final message =
//                   'Hi ITechSkill! I just applied for *$_selectedProgram*.\n\n'
//                   'Name: ${_nameController.text.trim()}\n'
//                   'Email: ${_emailController.text.trim()}\n'
//                   'Phone: ${_phoneController.text.trim()}\n'
//                   'Age: ${_ageController.text.trim()}\n'
//                   'Gender: $_gender\n'
//                   'Country: ${_countryController.text.trim()}\n'
//                   'Fee: ${hasDiscount ? 'PKR ${discounted!.toInt()} ($_discountPercent% Spin Wheel Discount Applied! Original: $_programFee)' : _programFee}'
//                   '${_messageController.text.trim().isNotEmpty ? '\nMessage: ${_messageController.text.trim()}' : ''}';

//               final whatsappUrl =
//                   'https://wa.me/923309998880?text=${Uri.encodeComponent(message)}';
//               if (await canLaunchUrl(Uri.parse(whatsappUrl))) {
//                 await launchUrl(Uri.parse(whatsappUrl));
//               }
//             },
//             icon: const Icon(Icons.message),
//             label: const Text('Message Us on WhatsApp',
//                 style: TextStyle(fontWeight: FontWeight.bold)),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: const Color(0xFF25D366),
//               foregroundColor: Colors.white,
//               padding: const EdgeInsets.symmetric(vertical: 13),
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10)),
//             ),
//           ),
//         ),
//         const SizedBox(height: 10),
//         SizedBox(
//           width: double.infinity,
//           child: OutlinedButton(
//             onPressed: widget.onClose,
//             style: OutlinedButton.styleFrom(
//               padding: const EdgeInsets.symmetric(vertical: 12),
//               side: const BorderSide(color: Color(0xFFEDE9F8)),
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10)),
//             ),
//             child: const Text('Close',
//                 style: TextStyle(color: Color(0xFF7C3AED))),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildStep(
//     String number,
//     String title,
//     String description, {
//     bool isLast = false,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 5),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             width: 26,
//             height: 26,
//             decoration: BoxDecoration(
//               gradient: isLast
//                   ? const LinearGradient(
//                       colors: [Color(0xFF7C1ABD), Color(0xFF8E5203)])
//                   : const LinearGradient(
//                       colors: [Color(0xFF22013A), Color(0xFF7C1ABD)]),
//               shape: BoxShape.circle,
//             ),
//             child: Center(
//               child: Text(number,
//                   style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 11,
//                       fontWeight: FontWeight.bold)),
//             ),
//           ),
//           const SizedBox(width: 10),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(title,
//                     style: const TextStyle(
//                         fontSize: 13,
//                         fontWeight: FontWeight.bold,
//                         color: Color(0xFF1A1228))),
//                 const SizedBox(height: 2),
//                 Text(description,
//                     style: const TextStyle(
//                         fontSize: 12,
//                         color: Color(0xFF6B7280))),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:url_launcher/url_launcher.dart';
import 'package:itechskill_app/services/api_service.dart';
import 'package:http/http.dart' as http;

// ═══════════════════════════════════════════════════════════════════════════════
// ─── ENROLLMENT MODAL ────────────────────────────────────────────────────────
// ═══════════════════════════════════════════════════════════════════════════════

class EnrollmentModal extends StatefulWidget {
  final Map<String, dynamic>? course;
  final VoidCallback onClose;
  final Map<String, dynamic>? user;

  const EnrollmentModal({
    super.key,
    this.course,
    required this.onClose,
    this.user,
  });

  @override
  State<EnrollmentModal> createState() => _EnrollmentModalState();
}

class _EnrollmentModalState extends State<EnrollmentModal> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _ageController;
  late TextEditingController _countryController;
  late TextEditingController _messageController;

  String _gender = '';
  String _interestedIn = '';
  String _selectedProgram = '';
  String _programFee = '';

  List<dynamic> _courses = [];
  List<dynamic> _diplomas = [];

  // ── Three-state loading: null = not started, true = loading, false = done ──
  // This prevents any "empty" UI from flashing before the first fetch completes.
  bool? _fetchingData;   // null = not yet started (shows nothing), true = loading, false = done

  bool _submitted = false;
  bool _loading = false;
  bool _fetchError = false;   // true only after a confirmed network failure

  int get _discountPercent => widget.course?['discountPercent'] ?? 0;

  @override
  void initState() {
    super.initState();
    final user = widget.user;

    _nameController = TextEditingController(
      text: user?['fullName']?.toString() ?? user?['name']?.toString() ?? '',
    );
    _emailController = TextEditingController(
      text: user?['email']?.toString() ?? '',
    );
    _phoneController = TextEditingController(
      text: user?['phone']?.toString() ?? '',
    );
    _ageController = TextEditingController();
    _countryController = TextEditingController();
    _messageController = TextEditingController();

    _interestedIn = widget.course != null
        ? (widget.course!['category'] == 'diploma' ? 'Diploma' : 'Course')
        : '';
    _selectedProgram = widget.course?['title'] ?? '';
    _programFee = widget.course?['installmentFee']?.toString() ?? '';

    // Kick off fetch on the next frame so the dialog renders its chrome first,
    // then data loads — no premature "empty" state is ever shown.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _fetchData();
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _ageController.dispose();
    _countryController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  // ── Fetch ─────────────────────────────────────────────────────────────────────
  Future<void> _fetchData() async {
    if (!mounted) return;
    setState(() {
      _fetchingData = true;   // now explicitly loading
      _fetchError = false;
    });

    bool anyError = false;

    // ── Programs ──────────────────────────────────────────────────────────────
    try {
      final programsResponse = await ApiService.getAllPrograms();
      if (!mounted) return;
      if (programsResponse != null && programsResponse['data'] is List) {
        final all = programsResponse['data'] as List;
        setState(() {
          _courses = all
              .where((p) =>
                  p['isActive'] != false &&
                  (p['category'] == 'professional' ||
                      p['category'] == 'short'))
              .toList();
        });
      }
    } catch (e) {
      debugPrint('Error fetching programs: $e');
      anyError = true;
    }

    // ── Diplomas ──────────────────────────────────────────────────────────────
    try {
      final diplomasResponse = await ApiService.getDiplomas();
      if (!mounted) return;
      if (diplomasResponse != null) {
        setState(() {
          _diplomas = (diplomasResponse as List)
              .where((d) => d['isActive'] != false)
              .toList();
        });
      }
    } catch (e) {
      debugPrint('Error fetching diplomas: $e');
      anyError = true;
    }

    if (!mounted) return;
    setState(() {
      _fetchingData = false;   // done — now safe to show dropdowns
      _fetchError = anyError && _courses.isEmpty && _diplomas.isEmpty;
    });
  }

  // ── Helpers ──────────────────────────────────────────────────────────────────
  double? _getDiscountedFee(String fee) {
    if (fee.isEmpty || _discountPercent == 0) return null;
    final numeric = double.tryParse(fee.replaceAll(RegExp(r'[^0-9.]'), ''));
    if (numeric == null) return null;
    return numeric * (1 - _discountPercent / 100);
  }

  String? _validate() {
    if (_nameController.text.trim().isEmpty) return 'Name is required';
    if (_emailController.text.trim().isEmpty) return 'Email is required';
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+')
        .hasMatch(_emailController.text.trim())) {
      return 'Enter a valid email';
    }
    if (_phoneController.text.trim().isEmpty) return 'Phone is required';
    if (!RegExp(r'^[0-9+\-\s]{10,15}$')
        .hasMatch(_phoneController.text.trim())) {
      return 'Enter a valid phone number';
    }
    if (_ageController.text.trim().isEmpty) return 'Age is required';
    final age = int.tryParse(_ageController.text.trim());
    if (age == null || age < 10 || age > 70) {
      return 'Enter a valid age (10–70)';
    }
    if (_gender.isEmpty) return 'Please select gender';
    if (_countryController.text.trim().isEmpty) {
      return 'Please enter your country';
    }
    if (_interestedIn.isEmpty) return 'Please select type';
    if (_selectedProgram.isEmpty) return 'Please select a program';
    return null;
  }

  Future<void> _handleSubmit() async {
    final error = _validate();
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error), backgroundColor: Colors.red),
      );
      return;
    }

    setState(() => _loading = true);

    String finalFee = _programFee;
    final discounted = _getDiscountedFee(_programFee);
    if (_discountPercent > 0 && discounted != null) {
      finalFee =
          'PKR ${discounted.toInt()} ($_discountPercent% discount from Spin Wheel. Original: $_programFee)';
    }

    try {
      final headers = await _authHeaders();
      final url = Uri.parse('${ApiService.baseUrl}/inquiries');
      final response = await http.post(
        url,
        headers: headers,
        body: jsonEncode({
          'name': _nameController.text.trim(),
          'email': _emailController.text.trim(),
          'phone': _phoneController.text.trim(),
          'age': int.tryParse(_ageController.text.trim()),
          'gender': _gender,
          'country': _countryController.text.trim(),
          'interestedIn': _interestedIn,
          'program': _selectedProgram,
          'programFee': finalFee,
          'message': _messageController.text.trim(),
        }),
      );

      if (response.statusCode != 200 && response.statusCode != 201) {
        debugPrint('Enrollment error: ${response.body}');
      }
    } catch (err) {
      debugPrint('Enrollment submit error: $err');
    }

    if (!mounted) return;
    setState(() {
      _loading = false;
      _submitted = true;
    });
  }

  Future<Map<String, String>> _authHeaders() async {
    final token = await ApiService.getToken();
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };
  }

  void _handleProgramChange(String value) {
    setState(() {
      _selectedProgram = value;
      if (_interestedIn == 'Course') {
        final found = _courses.firstWhere(
          (c) => c['title'] == value,
          orElse: () => <String, dynamic>{},
        );
        _programFee = found['installmentFee']?.toString() ??
            found['discountedFee']?.toString() ??
            found['fee']?.toString() ??
            '';
      } else if (_interestedIn == 'Diploma') {
        final found = _diplomas.firstWhere(
          (d) => d['title'] == value,
          orElse: () => <String, dynamic>{},
        );
        final price = found['price'];
        _programFee = found['installmentFee']?.toString() ??
            found['fee']?.toString() ??
            (price == 0
                ? 'Free'
                : price != null
                    ? 'PKR $price'
                    : '');
      }
    });
  }

  void _handleInterestedInChange(String value) {
    setState(() {
      _interestedIn = value;
      _selectedProgram = '';
      _programFee = '';
    });
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // BUILD
  // ═══════════════════════════════════════════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Dialog(
      insetPadding:
          const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
      child: Container(
        width: screenWidth.clamp(0.0, 520.0),
        constraints: BoxConstraints(maxHeight: screenHeight * 0.88),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeader(),
            if (widget.course != null &&
                widget.course!['installmentFee'] != null)
              _buildFeeStrip(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: _submitted ? _buildSuccessScreen() : _buildForm(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Header ───────────────────────────────────────────────────────────────────
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF22013A), Color(0xFF7C1ABD), Color(0xFF8E5203)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(18),
          topRight: Radius.circular(18),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.assignment_outlined,
                color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Enrollment Application',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'ITechSkill — Fill in your details below',
                  style: TextStyle(fontSize: 11, color: Colors.white70),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: widget.onClose,
            child: Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child:
                  const Icon(Icons.close, color: Colors.white, size: 16),
            ),
          ),
        ],
      ),
    );
  }

  // ── Fee strip ─────────────────────────────────────────────────────────────────
  Widget _buildFeeStrip() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF5FF),
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFeeItem(
              '💰 Installment:',
              widget.course!['installmentFee']?.toString() ?? ''),
          const SizedBox(height: 4),
          _buildFeeItem(
              '🏷️ Advance:',
              widget.course!['discountedFee']?.toString() ?? ''),
          const SizedBox(height: 4),
          _buildFeeItem(
              '⏱ Duration:',
              widget.course!['duration']?.toString() ?? ''),
        ],
      ),
    );
  }

  Widget _buildFeeItem(String label, String value) {
    return Row(
      children: [
        Text(label,
            style: const TextStyle(fontSize: 12, color: Color(0xFF4B3F6B))),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            value,
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1228)),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  // ── Main form ─────────────────────────────────────────────────────────────────
  Widget _buildForm() {
    return Form(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextField(
              'Full Name *', _nameController, Icons.person_outline),
          const SizedBox(height: 12),
          _buildTextField('Phone / WhatsApp *', _phoneController,
              Icons.phone_outlined),
          const SizedBox(height: 12),
          _buildTextField('Email Address *', _emailController,
              Icons.email_outlined),
          const SizedBox(height: 12),
          _buildTextField('Age *', _ageController, Icons.cake_outlined,
              keyboardType: TextInputType.number),
          const SizedBox(height: 12),
          _buildGenderDropdown(),
          const SizedBox(height: 12),
          _buildTextField(
              'Country *', _countryController, Icons.public_outlined),
          const SizedBox(height: 12),
          _buildInterestedInDropdown(),
          const SizedBox(height: 12),
          if (_interestedIn.isNotEmpty) _buildProgramDropdown(),
          if (_interestedIn.isNotEmpty) const SizedBox(height: 12),
          if (_programFee.isNotEmpty) _buildFeeDisplay(),
          if (_programFee.isNotEmpty) const SizedBox(height: 12),
          _buildMessageField(),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: _loading ? null : _handleSubmit,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF22013A),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              child: _loading
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                          strokeWidth: 2.5, color: Colors.white),
                    )
                  : const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.send, size: 16),
                        SizedBox(width: 8),
                        Text('Submit Application',
                            style:
                                TextStyle(fontWeight: FontWeight.w800)),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 10),
          const Center(
            child: Text(
              '🔒 Your information is safe and only used for enrollment purposes.',
              style: TextStyle(fontSize: 11, color: Color(0xFF9B8DB0)),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  // ── Field widgets ─────────────────────────────────────────────────────────────
  Widget _buildTextField(
    String label,
    TextEditingController controller,
    IconData icon, {
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFF22013A))),
        const SizedBox(height: 5),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            prefixIcon: Icon(icon, size: 18, color: Colors.grey.shade400),
            border:
                OutlineInputBorder(borderRadius: BorderRadius.circular(9)),
            contentPadding: const EdgeInsets.symmetric(
                horizontal: 12, vertical: 10),
          ),
        ),
      ],
    );
  }

  Widget _buildGenderDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Gender *',
            style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFF22013A))),
        const SizedBox(height: 5),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(9),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _gender.isEmpty ? null : _gender,
              hint: const Text('Select gender'),
              isExpanded: true,
              items: ['Male', 'Female', 'Prefer not to say'].map((g) {
                return DropdownMenuItem(value: g, child: Text(g));
              }).toList(),
              onChanged: (value) => setState(() => _gender = value!),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInterestedInDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Interested In *',
            style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFF22013A))),
        const SizedBox(height: 5),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(9),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _interestedIn.isEmpty ? null : _interestedIn,
              hint: const Text('Select type'),
              isExpanded: true,
              items: const [
                DropdownMenuItem(value: 'Course', child: Text('Course')),
                DropdownMenuItem(value: 'Diploma', child: Text('Diploma')),
              ],
              onChanged: (value) => _handleInterestedInChange(value!),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProgramDropdown() {
    // ── KEY FIX: while _fetchingData is null or true, show a shimmer/loader
    // instead of an empty dropdown — this eliminates the 2-3 second flash. ──
    final isLoading = _fetchingData != false;   // null OR true → still loading

    final items = _interestedIn == 'Course' ? _courses : _diplomas;
    final label = _interestedIn == 'Course'
        ? 'Select Course *'
        : 'Select Diploma *';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFF22013A))),
        const SizedBox(height: 5),

        // ── While loading: show a placeholder box with a spinner ─────────────
        if (isLoading)
          Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(9),
              color: Colors.grey.shade50,
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.grey.shade400,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  'Loading ${_interestedIn.toLowerCase()}s...',
                  style: TextStyle(
                      fontSize: 13, color: Colors.grey.shade500),
                ),
              ],
            ),
          )

        // ── After loading: show real dropdown (or fetch-error retry) ─────────
        else if (_fetchError && items.isEmpty)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.red.shade200),
                  borderRadius: BorderRadius.circular(9),
                  color: Colors.red.shade50,
                ),
                child: Row(
                  children: [
                    Icon(Icons.wifi_off_rounded,
                        size: 16, color: Colors.red.shade400),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Failed to load. Tap to retry.',
                        style:
                            TextStyle(fontSize: 13, color: Colors.red),
                      ),
                    ),
                    TextButton(
                      onPressed: _fetchData,
                      child: const Text('Retry',
                          style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF22013A),
                              fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
            ],
          )

        // ── Normal dropdown ───────────────────────────────────────────────────
        else
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(9),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value:
                    _selectedProgram.isEmpty ? null : _selectedProgram,
                hint: Text(items.isEmpty
                    ? 'No ${_interestedIn.toLowerCase()}s available'
                    : '— select a ${_interestedIn.toLowerCase()} —'),
                isExpanded: true,
                items: items.map((item) {
                  final title = item['title']?.toString() ?? '';
                  String? fee;
                  if (_interestedIn == 'Course') {
                    fee = item['installmentFee']?.toString() ??
                        item['discountedFee']?.toString() ??
                        item['fee']?.toString();
                  } else {
                    final price = item['price'];
                    fee = item['installmentFee']?.toString() ??
                        item['fee']?.toString() ??
                        (price == 0
                            ? 'Free'
                            : price != null
                                ? 'PKR $price'
                                : null);
                  }
                  final displayText =
                      fee != null && fee.isNotEmpty ? '$title — $fee' : title;
                  return DropdownMenuItem(
                    value: title,
                    child: Text(
                      displayText,
                      overflow: TextOverflow.ellipsis,
                    ),
                  );
                }).toList(),
                onChanged: items.isEmpty
                    ? null
                    : (value) {
                        if (value != null && value.isNotEmpty) {
                          _handleProgramChange(value);
                        }
                      },
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildFeeDisplay() {
    final discounted = _getDiscountedFee(_programFee);
    final hasDiscount = _discountPercent > 0 && discounted != null;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: hasDiscount
            ? const LinearGradient(
                colors: [Color(0xFFF0FDF4), Color(0xFFDCFCE7)])
            : const LinearGradient(
                colors: [Color(0xFFFAF5FF), Color(0xFFFFF8F0)]),
        border: Border.all(
            color: hasDiscount
                ? Colors.green.shade200
                : const Color(0xFFDDD5F0)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Program Fee',
              style: TextStyle(
                  fontSize: 11,
                  color: Color(0xFF9B8DB0),
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          if (hasDiscount) ...[
            Text(_programFee,
                style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF9CA3AF),
                    decoration: TextDecoration.lineThrough)),
            const SizedBox(height: 4),
            Row(
              children: [
                Text('PKR ${discounted!.toInt()}',
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF15803D))),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text('-$_discountPercent% OFF',
                      style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF15803D))),
                ),
              ],
            ),
          ] else ...[
            Text(_programFee,
                style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF22013A))),
          ],
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: hasDiscount
                  ? Colors.green.shade100
                  : const Color(0xFFFFF8F0),
              border: Border.all(
                  color: hasDiscount
                      ? Colors.green.shade200
                      : const Color(0xFFF0D9B5)),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              hasDiscount
                  ? '🎉 Spin Wheel Discount!'
                  : '💡 Payment after confirmation',
              style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: hasDiscount
                      ? const Color(0xFF15803D)
                      : const Color(0xFF8E5203)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Message',
            style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFF22013A))),
        const SizedBox(height: 5),
        TextFormField(
          controller: _messageController,
          maxLines: 3,
          decoration: InputDecoration(
            hintText: 'Any questions or preferred batch timing...',
            border:
                OutlineInputBorder(borderRadius: BorderRadius.circular(9)),
            contentPadding: const EdgeInsets.symmetric(
                horizontal: 12, vertical: 10),
          ),
        ),
      ],
    );
  }

  // ── Success screen ─────────────────────────────────────────────────────────
  Widget _buildSuccessScreen() {
    final firstName = _nameController.text.trim().split(' ').first;
    final discounted = _getDiscountedFee(_programFee);
    final hasDiscount = _discountPercent > 0 && discounted != null;

    return Column(
      children: [
        const Icon(Icons.celebration, size: 60, color: Color(0xFF22013A)),
        const SizedBox(height: 16),
        const Text(
          'Application Submitted!',
          style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF22013A)),
        ),
        const SizedBox(height: 8),
        Text(
          'Thank you $firstName! Your application for $_selectedProgram has been received.',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 14, color: Color(0xFF4B3F6B)),
        ),
        const SizedBox(height: 16),
        if (_programFee.isNotEmpty)
          Text(
            hasDiscount
                ? 'Your discounted fee is PKR ${discounted!.toInt()} 🎉 ($_discountPercent% spin wheel discount applied!)'
                : 'The fee for this program is $_programFee.',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13),
          ),
        const SizedBox(height: 20),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFFAF5FF),
            border: Border.all(color: const Color(0xFFEDE9F8)),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('WHAT HAPPENS NEXT?',
                  style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF7C3AED))),
              const SizedBox(height: 12),
              _buildStep('1', 'Our team reviews your application',
                  'We\'ll contact you at ${_phoneController.text} or ${_emailController.text} within 24 hours'),
              _buildStep('2', 'Seat confirmation & payment details',
                  'We\'ll share our JazzCash / Easypaisa / bank account details with you'),
              _buildStep('3', 'Make payment & send screenshot',
                  'Send your payment proof via WhatsApp to confirm your seat'),
              _buildStep('4', 'Get course access',
                  'Your account will be activated and you\'ll receive login credentials',
                  isLast: true),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () async {
              final message =
                  'Hi ITechSkill! I just applied for *$_selectedProgram*.\n\n'
                  'Name: ${_nameController.text.trim()}\n'
                  'Email: ${_emailController.text.trim()}\n'
                  'Phone: ${_phoneController.text.trim()}\n'
                  'Age: ${_ageController.text.trim()}\n'
                  'Gender: $_gender\n'
                  'Country: ${_countryController.text.trim()}\n'
                  'Fee: ${hasDiscount ? 'PKR ${discounted!.toInt()} ($_discountPercent% Spin Wheel Discount Applied! Original: $_programFee)' : _programFee}'
                  '${_messageController.text.trim().isNotEmpty ? '\nMessage: ${_messageController.text.trim()}' : ''}';

              final whatsappUrl =
                  'https://wa.me/923309998880?text=${Uri.encodeComponent(message)}';
              if (await canLaunchUrl(Uri.parse(whatsappUrl))) {
                await launchUrl(Uri.parse(whatsappUrl));
              }
            },
            icon: const Icon(Icons.message),
            label: const Text('Message Us on WhatsApp',
                style: TextStyle(fontWeight: FontWeight.bold)),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF25D366),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 13),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: widget.onClose,
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 12),
              side: const BorderSide(color: Color(0xFFEDE9F8)),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Close',
                style: TextStyle(color: Color(0xFF7C3AED))),
          ),
        ),
      ],
    );
  }

  Widget _buildStep(
    String number,
    String title,
    String description, {
    bool isLast = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              gradient: isLast
                  ? const LinearGradient(
                      colors: [Color(0xFF7C1ABD), Color(0xFF8E5203)])
                  : const LinearGradient(
                      colors: [Color(0xFF22013A), Color(0xFF7C1ABD)]),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(number,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A1228))),
                const SizedBox(height: 2),
                Text(description,
                    style: const TextStyle(
                        fontSize: 12, color: Color(0xFF6B7280))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}