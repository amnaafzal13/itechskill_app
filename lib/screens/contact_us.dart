// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// class ContactScreen extends StatefulWidget {
//     final VoidCallback? onNavigateToCourses;
//   const ContactScreen({Key? key, this.onNavigateToCourses}) : super(key: key);

//   @override
//   State<ContactScreen> createState() => _ContactScreenState();
// }

// class _ContactScreenState extends State<ContactScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _nameController = TextEditingController();
//   final _emailController = TextEditingController();
//   final _phoneController = TextEditingController();
//   final _countryController = TextEditingController();
//   final _messageController = TextEditingController();
//   String _selectedSubject = '';
//   bool _isSending = false;
//   String _error = '';

//   final List<Map<String, dynamic>> contactMethods = [
//     {
//       'id': 1,
//       'title': 'Email Us',
//       'info': 'itechskill6@gmail.com',
//       'description': 'General inquiries and course information',
//       'icon': FontAwesomeIcons.envelope,
//       'color': const Color(0xFF22013A),
//       'link': 'mailto:itechskill6@gmail.com',
//     },
//     {
//       'id': 2,
//       'title': 'Call Us',
//       'info': '+92 330 9998880',
//       'description': 'Monday - Saturday, 10 AM - 7 PM PKT',
//       'icon': FontAwesomeIcons.phone,
//       'color': const Color(0xFF8E5203),
//       'link': 'tel:+923309998880',
//     },
//     {
//       'id': 3,
//       'title': 'WhatsApp',
//       'info': '+92 330 9998880',
//       'description': 'Quick queries and instant support',
//       'icon': FontAwesomeIcons.whatsapp,
//       'color': const Color(0xFF25D366),
//       'link': 'https://wa.me/923309998880',
//     },
//     {
//       'id': 4,
//       'title': 'Visit Website',
//       'info': 'itechskill.com',
//       'description': 'Explore courses and resources',
//       'icon': FontAwesomeIcons.globe,
//       'color': const Color(0xFF22013A),
//       'link': 'https://itechskill.com',
//     },
//   ];

//   final List<String> contactReasons = [
//     'Course Admissions & Enrollment',
//     'Certification & Course Details',
//     'Payment & Fee Structure',
//     'Technical Support and Platform Access',
//     'Career Guidance & Counseling',
//     'Corporate Training Programs',
//     'Partnership & Collaboration',
//     'Feedback & Suggestions',
//   ];

//   final List<Map<String, String>> faqs = [
//     {
//       'question': 'What are the admission requirements?',
//       'answer':
//           'The essential requirements are: 1) One must possess matriculation or equivalent, 2) Basic knowledge of computer, 3) A valid Email-Id and mobile Number. Certain courses may have additional prerequisites.',
//     },
//     {
//       'question': 'How many hours does a course take?',
//       'answer':
//           'Programs durations are different: Short Term (2 months), Standard Programmes (3 months), Advance Courses (4-6 months). Most courses offer flexible pacing.',
//     },
//     {
//       'question': 'Are certifications internationally recognized?',
//       'answer':
//           'Yes! Our qualifications are accredited by employers and industry worldwide. They are tools that focus on the practical skills employers want.',
//     },
//     {
//       'question': 'How do I pay you?',
//       'answer':
//           'We take: Bank Transfer, EasyPaisa, JazzCash, Credit/Debit and installment plans on most courses.',
//     },
//   ];

//   @override
//   void dispose() {
//     _nameController.dispose();
//     _emailController.dispose();
//     _phoneController.dispose();
//     _countryController.dispose();
//     _messageController.dispose();
//     super.dispose();
//   }

//   Future<void> _launchUrl(String url) async {
//     final Uri uri = Uri.parse(url);
//     if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
//       if (mounted) {
//         ScaffoldMessenger.of(
//           context,
//         ).showSnackBar(const SnackBar(content: Text('Could not open link')));
//       }
//     }
//   }

//   // ✅ Email Sent Success Popup
//   void _showEmailSentSuccessDialog() {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Container(
//                 width: 70,
//                 height: 70,
//                 decoration: const BoxDecoration(
//                   color: Color(0xFFE8F5E9),
//                   shape: BoxShape.circle,
//                 ),
//                 child: const Icon(
//                   Icons.check_circle,
//                   color: Colors.green,
//                   size: 45,
//                 ),
//               ),
//               const SizedBox(height: 16),
//               const Text(
//                 'Email Sent Successfully!',
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   color: Color(0xFF22013A),
//                 ),
//               ),
//               const SizedBox(height: 10),
//               const Text(
//                 'Your message has been sent to our team at itechskill6@gmail.com. We will reply within 24 hours.',
//                 style: TextStyle(
//                   fontSize: 13,
//                   color: Colors.black54,
//                   height: 1.5,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//             ],
//           ),
//           actions: [
//             Center(
//               child: ElevatedButton(
//                 onPressed: () {
//                   Navigator.pop(context);
//                    widget.onNavigateToCourses?.call();
//                 },
//                 style: ElevatedButton.styleFrom(
//                    backgroundColor: const Color(0xFFF9F493),
//                   foregroundColor: Colors.white,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 32,
//                     vertical: 12,
//                   ),
//                 ),
//                 child: const Text('Great, Thanks!'),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   // ✅ Email Error Popup
//   void _showEmailErrorDialog(String error) {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           title: const Row(
//             children: [
//               Icon(Icons.error, color: Colors.red),
//               SizedBox(width: 8),
//               Text('Failed to Send'),
//             ],
//           ),
//           content: Text(
//             'Could not send your message. Please try again or contact us directly at itechskill6@gmail.com\n\nError: $error',
//             style: const TextStyle(fontSize: 13),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text('OK'),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   // ✅ Email Dialog Box (SAME as terms_screen.dart)
//   void _showEmailDialog() {
//     final nameController = TextEditingController();
//     final messageController = TextEditingController();
//     final formKey = GlobalKey<FormState>();
//     bool isSending = false;

//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (BuildContext dialogContext) {
//         return StatefulBuilder(
//           builder: (context, setState) {
//             return AlertDialog(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               title: const Row(
//                 children: [
//                   Icon(Icons.email, color: Color(0xFF22013A)),
//                   SizedBox(width: 10),
//                   Text(
//                     'Contact Us',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Color(0xFF22013A),
//                     ),
//                   ),
//                 ],
//               ),
//               content: SingleChildScrollView(
//                 child: Form(
//                   key: formKey,
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Text(
//                         'Send your query to our support team.',
//                         style: TextStyle(fontSize: 12, color: Colors.black54),
//                       ),
//                       const SizedBox(height: 16),

//                       // Name field
//                       TextFormField(
//                         controller: nameController,
//                         decoration: InputDecoration(
//                           labelText: 'Your Name',
//                           prefixIcon: const Icon(Icons.person,
//                               color: Color(0xFF22013A), size: 18),
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           focusedBorder: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(10),
//                             borderSide: const BorderSide(
//                                 color: Color(0xFF22013A), width: 2),
//                           ),
//                           contentPadding: const EdgeInsets.symmetric(
//                               horizontal: 12, vertical: 10),
//                         ),
//                         validator: (value) {
//                           if (value == null || value.trim().isEmpty) {
//                             return 'Please enter your name';
//                           }
//                           return null;
//                         },
//                       ),
//                       const SizedBox(height: 12),

//                       // Message field
//                       TextFormField(
//                         controller: messageController,
//                         maxLines: 4,
//                         decoration: InputDecoration(
//                           labelText: 'Your Message',
//                           alignLabelWithHint: true,
//                           prefixIcon: const Padding(
//                             padding: EdgeInsets.only(bottom: 60),
//                             child: Icon(Icons.message,
//                                 color: Color(0xFF22013A), size: 18),
//                           ),
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           focusedBorder: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(10),
//                             borderSide: const BorderSide(
//                                 color: Color(0xFF22013A), width: 2),
//                           ),
//                           contentPadding: const EdgeInsets.symmetric(
//                               horizontal: 12, vertical: 10),
//                         ),
//                         validator: (value) {
//                           if (value == null || value.trim().isEmpty) {
//                             return 'Please enter your message';
//                           }
//                           return null;
//                         },
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               actions: [
//                 // Cancel button
//                 TextButton(
//                   onPressed: isSending
//                       ? null
//                       : () => Navigator.pop(dialogContext),
//                   child: const Text(
//                     'Cancel',
//                     style: TextStyle(color: Colors.grey),
//                   ),
//                 ),

//                 // Send button
//                 ElevatedButton.icon(
//                   onPressed: isSending
//                       ? null
//                       : () async {
//                           if (!formKey.currentState!.validate()) return;

//                           setState(() => isSending = true);

//                           try {
//                             final response = await http
//                                 .post(
//                                   Uri.parse(
//                                       'https://itechskill.com/api/send-email'),
//                                   headers: {
//                                     'Content-Type': 'application/json',
//                                     'Accept': 'application/json',
//                                   },
//                                   body: json.encode({
//                                     'to': 'itechskill6@gmail.com',
//                                     'name': nameController.text.trim(),
//                                     'program': 'Contact Form Query',
//                                     'subject':
//                                         'Contact Form Query from ${nameController.text.trim()}',
//                                     'body':
//                                         'Name: ${nameController.text.trim()}\n\nMessage:\n${messageController.text.trim()}',
//                                   }),
//                                 )
//                                 .timeout(const Duration(seconds: 30));

//                             // Close contact form dialog
//                             if (dialogContext.mounted) {
//                               Navigator.pop(dialogContext);
//                             }

//                             if (response.statusCode >= 200 &&
//                                 response.statusCode < 300) {
//                               // Show Email Sent success popup
//                               if (mounted) {
//                                 _showEmailSentSuccessDialog();
//                               }
//                             } else {
//                               if (mounted) {
//                                 _showEmailErrorDialog(
//                                     'Server error: ${response.statusCode}');
//                               }
//                             }
//                           } catch (e) {
//                             setState(() => isSending = false);
//                             if (mounted) {
//                               _showEmailErrorDialog(
//                                   'Could not send email: $e');
//                             }
//                           }
//                         },
//                   icon: isSending
//                       ? const SizedBox(
//                           width: 14,
//                           height: 14,
//                           child: CircularProgressIndicator(
//                             strokeWidth: 2,
//                             color: Colors.white,
//                           ),
//                         )
//                       : const Icon(Icons.send, size: 16),
//                   label: Text(isSending ? 'Sending...' : 'Send Email'),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFF22013A),
//                     foregroundColor: Colors.white,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                 ),
//               ],
//             );
//           },
//         );
//       },
//     );
//   }

//   void _clearForm() {
//     _nameController.clear();
//     _emailController.clear();
//     _phoneController.clear();
//     _countryController.clear();
//     _messageController.clear();
//     setState(() {
//       _selectedSubject = '';
//       _error = '';
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF2A043B),
//         title: const Text('Contact Us', style: TextStyle(color: Colors.white)),
//         iconTheme: const IconThemeData(color: Colors.white),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildHeroSection(),
//             _buildContactMethodsSection(),
//             _buildFormAndReasonsSection(),
//             _buildFaqSection(),
//             _buildCtaSection(),
//             _buildFooter(),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildHeroSection() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 36),
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Color(0xFF2A043B), Color(0xFF868528)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//       ),
//       child: const Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             'Contact iTechSkill',
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 26,
//               fontWeight: FontWeight.w700,
//               fontStyle: FontStyle.italic,
//             ),
//           ),
//           SizedBox(height: 8),
//           Text(
//             "We're Here So You Can Succeed",
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 16,
//               fontStyle: FontStyle.italic,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           SizedBox(height: 14),
//           Text(
//             'Questions about programs, applications, certifications or learning experience? New to tech and looking for a friendly community? We\'re here for you!',
//             style: TextStyle(color: Colors.white, fontSize: 13, height: 1.6),
//           ),
//           SizedBox(height: 10),
//           Text(
//             'At iTechSkill, communication matters. We mentor you, answer your questions and point you in the right direction when it comes to finding the best learning path for your goals.',
//             style: TextStyle(color: Colors.white, fontSize: 13, height: 1.6),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildContactMethodsSection() {
//     return Container(
//       margin: const EdgeInsets.all(16),
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: const Color(0xFFF8F9FF),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'Get in Touch With Us',
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.w700,
//               color: Color(0xFF22013A),
//             ),
//           ),
//           const SizedBox(height: 16),
//           Wrap(
//             spacing: 16,
//             runSpacing: 16,
//             children: contactMethods
//                 .map((method) => _buildContactMethodCard(method))
//                 .toList(),
//           ),
//           const SizedBox(height: 16),
//           _buildBusinessHours(),
//         ],
//       ),
//     );
//   }

//   Widget _buildContactMethodCard(Map<String, dynamic> method) {
//     return GestureDetector(
//       onTap: () {
//         if (method['title'] == 'Email Us') {
//           _showEmailDialog(); // ✅ Opens the email dialog with name and message fields
//         } else {
//           _launchUrl(method['link'] as String);
//         }
//       },
//       child: Container(
//         width: MediaQuery.of(context).size.width > 600 ? 250 : double.infinity,
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(12),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.08),
//               blurRadius: 10,
//               offset: const Offset(0, 3),
//             ),
//           ],
//         ),
//         child: Column(
//           children: [
//             Container(
//               width: 52,
//               height: 52,
//               clipBehavior: Clip.antiAlias,
//               decoration: BoxDecoration(
//                 color: method['color'] as Color,
//                 shape: BoxShape.circle,
//               ),
//               child: Center(
//                 child: FaIcon(
//                   method['icon'] as FaIconData,
//                   color: Colors.white,
//                   size: 22,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 12),
//             Text(
//               method['title'] as String,
//               style: const TextStyle(
//                 fontSize: 15,
//                 fontWeight: FontWeight.w700,
//                 color: Color(0xFF22013A),
//               ),
//             ),
//             const SizedBox(height: 4),
//             Text(
//               method['info'] as String,
//               style: const TextStyle(
//                 fontSize: 13,
//                 color: Color(0xFF22013A),
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//             const SizedBox(height: 4),
//             Text(
//               method['description'] as String,
//               style: TextStyle(fontSize: 11, color: Colors.grey[600]),
//               textAlign: TextAlign.center,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildBusinessHours() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(10),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.06),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           const FaIcon(
//             FontAwesomeIcons.clock,
//             color: Color(0xFF22013A),
//             size: 36,
//           ),
//           const SizedBox(width: 16),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text(
//                   'Business Hours',
//                   style: TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.w700,
//                     color: Color(0xFF22013A),
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 const Text(
//                   'Monday - Saturday | 10:00 AM - 7:00 PM (PKT)',
//                   style: TextStyle(fontSize: 12, color: Colors.black87),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   'Closed on Sundays and Public Holidays',
//                   style: TextStyle(fontSize: 11, color: Colors.orange.shade800),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildFormAndReasonsSection() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: LayoutBuilder(
//         builder: (context, constraints) {
//           if (constraints.maxWidth > 800) {
//             return Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Expanded(flex: 2, child: _buildContactForm()),
//                 const SizedBox(width: 20),
//                 Expanded(flex: 1, child: _buildContactReasons()),
//               ],
//             );
//           } else {
//             return Column(
//               children: [
//                 _buildContactForm(),
//                 const SizedBox(height: 20),
//                 _buildContactReasons(),
//               ],
//             );
//           }
//         },
//       ),
//     );
//   }

//   Widget _buildContactForm() {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.06),
//             blurRadius: 10,
//             offset: const Offset(0, 3),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'Send Us a Message',
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.w700,
//               color: Color(0xFF22013A),
//             ),
//           ),
//           const SizedBox(height: 6),
//           Text(
//             "Fill out the form below or click 'Email Us' above.",
//             style: TextStyle(fontSize: 13, color: Colors.grey[600]),
//           ),
//           const SizedBox(height: 20),
//           _buildForm(),
//         ],
//       ),
//     );
//   }

//   Widget _buildForm() {
//     final subjects = [
//       'Course Admissions',
//       'Course Information',
//       'Certifications',
//       'Payment & Fees',
//       'Technical Support',
//       'Career Guidance',
//       'Other Inquiry',
//     ];

//     return Form(
//       key: _formKey,
//       child: Column(
//         children: [
//           Row(
//             children: [
//               Expanded(
//                 child: _buildTextField(
//                   controller: _nameController,
//                   label: 'Full Name *',
//                   hint: 'Enter your full name',
//                   validator: (v) => v == null || v.isEmpty ? 'Required' : null,
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: _buildTextField(
//                   controller: _emailController,
//                   label: 'Email Address *',
//                   hint: 'Enter your email',
//                   keyboardType: TextInputType.emailAddress,
//                   validator: (v) {
//                     if (v == null || v.isEmpty) return 'Required';
//                     if (!v.contains('@') || !v.contains('.'))
//                       return 'Enter valid email';
//                     return null;
//                   },
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 14),
//           Row(
//             children: [
//               Expanded(
//                 child: _buildTextField(
//                   controller: _phoneController,
//                   label: 'Phone Number',
//                   hint: '+92 XXX XXXXXXX',
//                   keyboardType: TextInputType.phone,
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: _buildTextField(
//                   controller: _countryController,
//                   label: 'Country',
//                   hint: 'e.g. Pakistan, UAE, UK',
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 14),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 'Subject *',
//                 style: TextStyle(
//                   fontSize: 13,
//                   fontWeight: FontWeight.w600,
//                   color: Color(0xFF333333),
//                 ),
//               ),
//               const SizedBox(height: 6),
//               DropdownButtonFormField<String>(
//                 value: _selectedSubject.isEmpty ? null : _selectedSubject,
//                 hint: const Text(
//                   'Select a topic',
//                   style: TextStyle(fontSize: 13),
//                 ),
//                 decoration: InputDecoration(
//                   contentPadding: const EdgeInsets.symmetric(
//                     horizontal: 14,
//                     vertical: 12,
//                   ),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(6),
//                     borderSide: const BorderSide(color: Color(0xFFDDDDDD)),
//                   ),
//                   focusedBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(6),
//                     borderSide: const BorderSide(
//                       color: Color(0xFF22013A),
//                       width: 2,
//                     ),
//                   ),
//                   enabledBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(6),
//                     borderSide: const BorderSide(color: Color(0xFFDDDDDD)),
//                   ),
//                 ),
//                 validator: (v) =>
//                     v == null || v.isEmpty ? 'Please select a subject' : null,
//                 items: subjects
//                     .map(
//                       (s) => DropdownMenuItem(
//                         value: s,
//                         child: Text(s, style: const TextStyle(fontSize: 13)),
//                       ),
//                     )
//                     .toList(),
//                 onChanged: (v) => setState(() => _selectedSubject = v ?? ''),
//               ),
//             ],
//           ),
//           const SizedBox(height: 14),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 'Your Message *',
//                 style: TextStyle(
//                   fontSize: 13,
//                   fontWeight: FontWeight.w600,
//                   color: Color(0xFF333333),
//                 ),
//               ),
//               const SizedBox(height: 6),
//               TextFormField(
//                 controller: _messageController,
//                 maxLines: 6,
//                 decoration: InputDecoration(
//                   hintText: 'Tell us how we can help you...',
//                   hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
//                   contentPadding: const EdgeInsets.all(14),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(6),
//                     borderSide: const BorderSide(color: Color(0xFFDDDDDD)),
//                   ),
//                   focusedBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(6),
//                     borderSide: const BorderSide(
//                       color: Color(0xFF22013A),
//                       width: 2,
//                     ),
//                   ),
//                   enabledBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(6),
//                     borderSide: const BorderSide(color: Color(0xFFDDDDDD)),
//                   ),
//                 ),
//                 validator: (v) => v == null || v.isEmpty ? 'Required' : null,
//               ),
//             ],
//           ),
//           if (_error.isNotEmpty) ...[
//             const SizedBox(height: 10),
//             Container(
//               padding: const EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                 color: const Color(0xFFFFF1F2),
//                 borderRadius: BorderRadius.circular(8),
//                 border: Border.all(color: const Color(0xFFFCA5A5)),
//               ),
//               child: Text(
//                 _error,
//                 style: const TextStyle(color: Color(0xFFE11D48), fontSize: 13),
//               ),
//             ),
//           ],
//           const SizedBox(height: 16),
//           SizedBox(
//             width: double.infinity,
//             child: ElevatedButton.icon(
//               onPressed: _isSending
//                   ? null
//                   : () {
//                       if (_formKey.currentState!.validate()) {
//                         if (_selectedSubject.isEmpty) {
//                           setState(() => _error = 'Please select a subject');
//                         } else {
//                           setState(() => _error = '');
//                           _showEmailDialog(); // ✅ Opens email dialog with form data
//                         }
//                       }
//                     },
//               icon: _isSending
//                   ? const SizedBox(
//                       width: 18,
//                       height: 18,
//                       child: CircularProgressIndicator(
//                         color: Colors.white,
//                         strokeWidth: 2,
//                       ),
//                     )
//                   : const FaIcon(FontAwesomeIcons.paperPlane, size: 18),
//               label: Text(
//                 _isSending ? 'Please wait...' : 'Send Message',
//                 style: const TextStyle(
//                   fontSize: 15,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color(0xFF22013A),
//                 foregroundColor: Colors.white,
//                 padding: const EdgeInsets.symmetric(vertical: 16),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String label,
//     required String hint,
//     TextInputType? keyboardType,
//     String? Function(String?)? validator,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: const TextStyle(
//             fontSize: 13,
//             fontWeight: FontWeight.w600,
//             color: Color(0xFF333333),
//           ),
//         ),
//         const SizedBox(height: 6),
//         TextFormField(
//           controller: controller,
//           keyboardType: keyboardType,
//           validator: validator,
//           style: const TextStyle(fontSize: 13),
//           decoration: InputDecoration(
//             hintText: hint,
//             hintStyle: const TextStyle(fontSize: 12, color: Colors.grey),
//             contentPadding: const EdgeInsets.symmetric(
//               horizontal: 14,
//               vertical: 12,
//             ),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(6),
//               borderSide: const BorderSide(color: Color(0xFFDDDDDD)),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(6),
//               borderSide: const BorderSide(color: Color(0xFF22013A), width: 2),
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(6),
//               borderSide: const BorderSide(color: Color(0xFFDDDDDD)),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildContactReasons() {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: const Color(0xFFF8F9FF),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'Common Reasons to Contact Us',
//             style: TextStyle(
//               fontSize: 17,
//               fontWeight: FontWeight.w700,
//               color: Color(0xFF22013A),
//             ),
//           ),
//           const SizedBox(height: 14),
//           ...contactReasons.map(
//             (reason) => Container(
//               margin: const EdgeInsets.only(bottom: 10),
//               padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(8),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.04),
//                     blurRadius: 4,
//                     offset: const Offset(0, 1),
//                   ),
//                 ],
//               ),
//               child: Row(
//                 children: [
//                   const FaIcon(
//                     FontAwesomeIcons.graduationCap,
//                     color: Color(0xFF22013A),
//                     size: 18,
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: Text(
//                       reason,
//                       style: const TextStyle(
//                         fontSize: 13,
//                         fontWeight: FontWeight.w500,
//                         color: Color(0xFF333333),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 16),
//           Container(
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(10),
//               border: const Border(
//                 left: BorderSide(color: Color(0xFF8E5203), width: 5),
//               ),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text(
//                   'Need Immediate Assistance?',
//                   style: TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.w700,
//                     color: Color(0xFF22013A),
//                   ),
//                 ),
//                 const SizedBox(height: 6),
//                 Text(
//                   'For quick enquiries call or WhatsApp us directly.',
//                   style: TextStyle(fontSize: 13, color: Colors.grey[600]),
//                 ),
//                 const SizedBox(height: 12),
//                 GestureDetector(
//                   onTap: () => _launchUrl('tel:+923309998880'),
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 16,
//                       vertical: 12,
//                     ),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF22013A),
//                       borderRadius: BorderRadius.circular(6),
//                     ),
//                     child: const Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         FaIcon(
//                           FontAwesomeIcons.phone,
//                           color: Colors.white,
//                           size: 16,
//                         ),
//                         SizedBox(width: 8),
//                         Text(
//                           'Call Now: +92 330 9998880',
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontWeight: FontWeight.w600,
//                             fontSize: 13,
//                           ),
//                         ),
//                       ],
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

//   Widget _buildFaqSection() {
//     return Container(
//       margin: const EdgeInsets.all(16),
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           colors: [Color(0xFFF8F9FF), Color(0xFFF0F2FF)],
//         ),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'Frequently Asked Questions',
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.w700,
//               color: Color(0xFF22013A),
//             ),
//           ),
//           const SizedBox(height: 16),
//           ...faqs.map(
//             (faq) => Container(
//               margin: const EdgeInsets.only(bottom: 14),
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(10),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.06),
//                     blurRadius: 8,
//                     offset: const Offset(0, 2),
//                   ),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const FaIcon(
//                         FontAwesomeIcons.questionCircle,
//                         color: Color(0xFF22013A),
//                         size: 22,
//                       ),
//                       const SizedBox(width: 10),
//                       Expanded(
//                         child: Text(
//                           faq['question']!,
//                           style: const TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w600,
//                             color: Color(0xFF22013A),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 10),
//                   Padding(
//                     padding: const EdgeInsets.only(left: 32),
//                     child: Text(
//                       faq['answer']!,
//                       style: TextStyle(
//                         fontSize: 13,
//                         color: Colors.grey[600],
//                         height: 1.6,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 8),
//           const Divider(),
//           const SizedBox(height: 8),
//           Text(
//             'Need more answers? Review our full FAQ section or contact us.',
//             style: TextStyle(fontSize: 13, color: Colors.grey[600]),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildCtaSection() {
//     return Container(
//       margin: const EdgeInsets.all(16),
//       padding: const EdgeInsets.all(24),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           colors: [Color(0xFF2A043B), Color(0xFF868528)],
//         ),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'All Set to Begin Your Tech Journey?',
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 20,
//               fontWeight: FontWeight.w700,
//             ),
//           ),
//           const SizedBox(height: 10),
//           const Text(
//             "Enroll today and start your technology career with iTechSkill. We're here to walk you through the process.",
//             style: TextStyle(color: Colors.white, fontSize: 13, height: 1.6),
//           ),
//           const SizedBox(height: 20),
//           SizedBox(
//             width: double.infinity,
//             child: ElevatedButton(
//               onPressed: () {},
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color(0xFFF9F493),
//                 foregroundColor: const Color(0xFF22013A),
//                 padding: const EdgeInsets.symmetric(vertical: 14),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//               ),
//               child: const Text(
//                 'Explore All Courses',
//                 style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
//               ),
//             ),
//           ),
//           const SizedBox(height: 10),
//           SizedBox(
//             width: double.infinity,
//             child: OutlinedButton(
//               onPressed: () {
//                   Navigator.pop(context);
//   widget.onNavigateToCourses?.call();
//               },
//               style: OutlinedButton.styleFrom(
//                 foregroundColor: Colors.white,
//                 side: const BorderSide(color: Colors.white, width: 2),
//                 padding: const EdgeInsets.symmetric(vertical: 14),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//               ),
//               child: const Text(
//                 'Apply for Admission',
//                 style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
//               ),
//             ),
//           ),
//           const SizedBox(height: 10),
//           SizedBox(
//             width: double.infinity,
//             child: ElevatedButton.icon(
//               onPressed: () => _launchUrl('https://wa.me/923309998880'),
//               icon: const FaIcon(FontAwesomeIcons.whatsapp, size: 18),
//               label: const Text(
//                 'Chat on WhatsApp',
//                 style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
//               ),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color(0xFF25D366),
//                 foregroundColor: Colors.white,
//                 padding: const EdgeInsets.symmetric(vertical: 14),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(height: 16),
//           const Text(
//             'Typical Response Time: 2-4 hours on business days',
//             style: TextStyle(color: Colors.white, fontSize: 12),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildFooter() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
//       color: const Color(0xFF22013A),
//       child: const Column(
//         children: [
//           Text(
//             'iTechSkill',
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           SizedBox(height: 8),
//           Text(
//             'Empowering learners with industry-ready skills.',
//             textAlign: TextAlign.center,
//             style: TextStyle(color: Colors.white60, fontSize: 13),
//           ),
//           SizedBox(height: 16),
//           Divider(color: Colors.white24),
//           SizedBox(height: 12),
//           Text(
//             '© 2026 iTechSkill. All rights reserved.',
//             style: TextStyle(color: Colors.white38, fontSize: 12),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ContactScreen extends StatefulWidget {
    final VoidCallback? onNavigateToCourses;
  const ContactScreen({Key? key, this.onNavigateToCourses}) : super(key: key);

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _countryController = TextEditingController();
  final _messageController = TextEditingController();
  String _selectedSubject = '';
  bool _isSending = false;
  String _error = '';

  final List<Map<String, dynamic>> contactMethods = [
    {
      'id': 1,
      'title': 'Email Us',
      'info': 'itechskill6@gmail.com',
      'description': 'General inquiries and course information',
      'icon': FontAwesomeIcons.envelope,
      'color': const Color(0xFF22013A),
      'link': 'mailto:itechskill6@gmail.com',
    },
    {
      'id': 2,
      'title': 'Call Us',
      'info': '+92 330 9998880',
      'description': 'Monday - Saturday, 10 AM - 7 PM PKT',
      'icon': FontAwesomeIcons.phone,
      'color': const Color(0xFF8E5203),
      'link': 'tel:+923309998880',
    },
    {
      'id': 3,
      'title': 'WhatsApp',
      'info': '+92 330 9998880',
      'description': 'Quick queries and instant support',
      'icon': FontAwesomeIcons.whatsapp,
      'color': const Color(0xFF25D366),
      'link': 'https://wa.me/923309998880',
    },
    {
      'id': 4,
      'title': 'Visit Website',
      'info': 'itechskill.com',
      'description': 'Explore courses and resources',
      'icon': FontAwesomeIcons.globe,
      'color': const Color(0xFF22013A),
      'link': 'https://itechskill.com',
    },
  ];

  final List<String> contactReasons = [
    'Course Admissions & Enrollment',
    'Certification & Course Details',
    'Payment & Fee Structure',
    'Technical Support and Platform Access',
    'Career Guidance & Counseling',
    'Corporate Training Programs',
    'Partnership & Collaboration',
    'Feedback & Suggestions',
  ];

  final List<Map<String, String>> faqs = [
    {
      'question': 'What are the admission requirements?',
      'answer':
          'The essential requirements are: 1) One must possess matriculation or equivalent, 2) Basic knowledge of computer, 3) A valid Email-Id and mobile Number. Certain courses may have additional prerequisites.',
    },
    {
      'question': 'How many hours does a course take?',
      'answer':
          'Programs durations are different: Short Term (2 months), Standard Programmes (3 months), Advance Courses (4-6 months). Most courses offer flexible pacing.',
    },
    {
      'question': 'Are certifications internationally recognized?',
      'answer':
          'Yes! Our qualifications are accredited by employers and industry worldwide. They are tools that focus on the practical skills employers want.',
    },
    {
      'question': 'How do I pay you?',
      'answer':
          'We take: Bank Transfer, EasyPaisa, JazzCash, Credit/Debit and installment plans on most courses.',
    },
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _countryController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Could not open link')));
      }
    }
  }

  // ✅ Email Sent Success Popup
  void _showEmailSentSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 70,
                height: 70,
                decoration: const BoxDecoration(
                  color: Color(0xFFE8F5E9),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 45,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Email Sent Successfully!',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF22013A),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Your message has been sent to our team at itechskill6@gmail.com. We will reply within 24 hours.',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.black54,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actions: [
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                   widget.onNavigateToCourses?.call();
                },
                style: ElevatedButton.styleFrom(
                   backgroundColor: const Color(0xFFF9F493),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 12,
                  ),
                ),
                child: const Text('Great, Thanks!'),
              ),
            ),
          ],
        );
      },
    );
  }

  // ✅ Email Error Popup
  void _showEmailErrorDialog(String error) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Row(
            children: [
              Icon(Icons.error, color: Colors.red),
              SizedBox(width: 8),
              Text('Failed to Send'),
            ],
          ),
          content: Text(
            'Could not send your message. Please try again or contact us directly at itechskill6@gmail.com\n\nError: $error',
            style: const TextStyle(fontSize: 13),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  // ✅ Email Dialog Box (SAME as terms_screen.dart)
  void _showEmailDialog() {
    final nameController = TextEditingController();
    final messageController = TextEditingController();
    final formKey = GlobalKey<FormState>();
    bool isSending = false;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: const Row(
                children: [
                  Icon(Icons.email, color: Color(0xFF22013A)),
                  SizedBox(width: 10),
                  Text(
                    'Contact Us',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF22013A),
                    ),
                  ),
                ],
              ),
              content: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Send your query to our support team.',
                        style: TextStyle(fontSize: 12, color: Colors.black54),
                      ),
                      const SizedBox(height: 16),

                      // Name field
                      TextFormField(
                        controller: nameController,
                        decoration: InputDecoration(
                          labelText: 'Your Name',
                          prefixIcon: const Icon(Icons.person,
                              color: Color(0xFF22013A), size: 18),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                                color: Color(0xFF22013A), width: 2),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),

                      // Message field
                      TextFormField(
                        controller: messageController,
                        maxLines: 4,
                        decoration: InputDecoration(
                          labelText: 'Your Message',
                          alignLabelWithHint: true,
                          prefixIcon: const Padding(
                            padding: EdgeInsets.only(bottom: 60),
                            child: Icon(Icons.message,
                                color: Color(0xFF22013A), size: 18),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                                color: Color(0xFF22013A), width: 2),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your message';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                // Cancel button
                TextButton(
                  onPressed: isSending
                      ? null
                      : () => Navigator.pop(dialogContext),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),

                // Send button
                ElevatedButton.icon(
                  onPressed: isSending
                      ? null
                      : () async {
                          if (!formKey.currentState!.validate()) return;

                          setState(() => isSending = true);

                          try {
                            final response = await http
                                .post(
                                  Uri.parse(
                                      'https://itechskill.com/api/send-email'),
                                  headers: {
                                    'Content-Type': 'application/json',
                                    'Accept': 'application/json',
                                  },
                                  body: json.encode({
                                    'to': 'itechskill6@gmail.com',
                                    'name': nameController.text.trim(),
                                    'program': 'Contact Form Query',
                                    'subject':
                                        'Contact Form Query from ${nameController.text.trim()}',
                                    'body':
                                        'Name: ${nameController.text.trim()}\n\nMessage:\n${messageController.text.trim()}',
                                  }),
                                )
                                .timeout(const Duration(seconds: 30));

                            // Close contact form dialog
                            if (dialogContext.mounted) {
                              Navigator.pop(dialogContext);
                            }

                            if (response.statusCode >= 200 &&
                                response.statusCode < 300) {
                              // Show Email Sent success popup
                              if (mounted) {
                                _showEmailSentSuccessDialog();
                              }
                            } else {
                              if (mounted) {
                                _showEmailErrorDialog(
                                    'Server error: ${response.statusCode}');
                              }
                            }
                          } catch (e) {
                            setState(() => isSending = false);
                            if (mounted) {
                              _showEmailErrorDialog(
                                  'Could not send email: $e');
                            }
                          }
                        },
                  icon: isSending
                      ? const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.send, size: 16),
                  label: Text(isSending ? 'Sending...' : 'Send Email'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF22013A),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _clearForm() {
    _nameController.clear();
    _emailController.clear();
    _phoneController.clear();
    _countryController.clear();
    _messageController.clear();
    setState(() {
      _selectedSubject = '';
      _error = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2A043B),
        title: const Text('Contact Us', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeroSection(),
            _buildContactMethodsSection(),
            _buildFormAndReasonsSection(),
            _buildFaqSection(),
            _buildCtaSection(),
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 36),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2A043B), Color(0xFF868528)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Contact iTechSkill',
            style: TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w700,
              fontStyle: FontStyle.italic,
            ),
          ),
          SizedBox(height: 8),
          Text(
            "We're Here So You Can Succeed",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 14),
          Text(
            'Questions about programs, applications, certifications or learning experience? New to tech and looking for a friendly community? We\'re here for you!',
            style: TextStyle(color: Colors.white, fontSize: 13, height: 1.6),
          ),
          SizedBox(height: 10),
          Text(
            'At iTechSkill, communication matters. We mentor you, answer your questions and point you in the right direction when it comes to finding the best learning path for your goals.',
            style: TextStyle(color: Colors.white, fontSize: 13, height: 1.6),
          ),
        ],
      ),
    );
  }

  Widget _buildContactMethodsSection() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Get in Touch With Us',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Color(0xFF22013A),
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: contactMethods
                .map((method) => _buildContactMethodCard(method))
                .toList(),
          ),
          const SizedBox(height: 16),
          _buildBusinessHours(),
        ],
      ),
    );
  }

  Widget _buildContactMethodCard(Map<String, dynamic> method) {
    return GestureDetector(
      onTap: () {
        if (method['title'] == 'Email Us') {
          _showEmailDialog(); // ✅ Opens the email dialog with name and message fields
        } else {
          _launchUrl(method['link'] as String);
        }
      },
      child: Container(
        width: MediaQuery.of(context).size.width > 600 ? 250 : double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              width: 52,
              height: 52,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: method['color'] as Color,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: FaIcon(
                  method['icon'] as IconData,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              method['title'] as String,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Color(0xFF22013A),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              method['info'] as String,
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF22013A),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              method['description'] as String,
              style: TextStyle(fontSize: 11, color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBusinessHours() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          const FaIcon(
            FontAwesomeIcons.clock,
            color: Color(0xFF22013A),
            size: 36,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Business Hours',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF22013A),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Monday - Saturday | 10:00 AM - 7:00 PM (PKT)',
                  style: TextStyle(fontSize: 12, color: Colors.black87),
                ),
                const SizedBox(height: 4),
                Text(
                  'Closed on Sundays and Public Holidays',
                  style: TextStyle(fontSize: 11, color: Colors.orange.shade800),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormAndReasonsSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > 800) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 2, child: _buildContactForm()),
                const SizedBox(width: 20),
                Expanded(flex: 1, child: _buildContactReasons()),
              ],
            );
          } else {
            return Column(
              children: [
                _buildContactForm(),
                const SizedBox(height: 20),
                _buildContactReasons(),
              ],
            );
          }
        },
      ),
    );
  }

  Widget _buildContactForm() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Send Us a Message',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Color(0xFF22013A),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "Fill out the form below or click 'Email Us' above.",
            style: TextStyle(fontSize: 13, color: Colors.grey[600]),
          ),
          const SizedBox(height: 20),
          _buildForm(),
        ],
      ),
    );
  }

  Widget _buildForm() {
    final subjects = [
      'Course Admissions',
      'Course Information',
      'Certifications',
      'Payment & Fees',
      'Technical Support',
      'Career Guidance',
      'Other Inquiry',
    ];

    return Form(
      key: _formKey,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  controller: _nameController,
                  label: 'Full Name *',
                  hint: 'Enter your full name',
                  validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildTextField(
                  controller: _emailController,
                  label: 'Email Address *',
                  hint: 'Enter your email',
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Required';
                    if (!v.contains('@') || !v.contains('.'))
                      return 'Enter valid email';
                    return null;
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  controller: _phoneController,
                  label: 'Phone Number',
                  hint: '+92 XXX XXXXXXX',
                  keyboardType: TextInputType.phone,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildTextField(
                  controller: _countryController,
                  label: 'Country',
                  hint: 'e.g. Pakistan, UAE, UK',
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Subject *',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF333333),
                ),
              ),
              const SizedBox(height: 6),
              DropdownButtonFormField<String>(
                value: _selectedSubject.isEmpty ? null : _selectedSubject,
                hint: const Text(
                  'Select a topic',
                  style: TextStyle(fontSize: 13),
                ),
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                    borderSide: const BorderSide(color: Color(0xFFDDDDDD)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                    borderSide: const BorderSide(
                      color: Color(0xFF22013A),
                      width: 2,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                    borderSide: const BorderSide(color: Color(0xFFDDDDDD)),
                  ),
                ),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Please select a subject' : null,
                items: subjects
                    .map(
                      (s) => DropdownMenuItem(
                        value: s,
                        child: Text(s, style: const TextStyle(fontSize: 13)),
                      ),
                    )
                    .toList(),
                onChanged: (v) => setState(() => _selectedSubject = v ?? ''),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Your Message *',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF333333),
                ),
              ),
              const SizedBox(height: 6),
              TextFormField(
                controller: _messageController,
                maxLines: 6,
                decoration: InputDecoration(
                  hintText: 'Tell us how we can help you...',
                  hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
                  contentPadding: const EdgeInsets.all(14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                    borderSide: const BorderSide(color: Color(0xFFDDDDDD)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                    borderSide: const BorderSide(
                      color: Color(0xFF22013A),
                      width: 2,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                    borderSide: const BorderSide(color: Color(0xFFDDDDDD)),
                  ),
                ),
                validator: (v) => v == null || v.isEmpty ? 'Required' : null,
              ),
            ],
          ),
          if (_error.isNotEmpty) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF1F2),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFFCA5A5)),
              ),
              child: Text(
                _error,
                style: const TextStyle(color: Color(0xFFE11D48), fontSize: 13),
              ),
            ),
          ],
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _isSending
                  ? null
                  : () {
                      if (_formKey.currentState!.validate()) {
                        if (_selectedSubject.isEmpty) {
                          setState(() => _error = 'Please select a subject');
                        } else {
                          setState(() => _error = '');
                          _showEmailDialog(); // ✅ Opens email dialog with form data
                        }
                      }
                    },
              icon: _isSending
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const FaIcon(FontAwesomeIcons.paperPlane, size: 18),
              label: Text(
                _isSending ? 'Please wait...' : 'Send Message',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF22013A),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Color(0xFF333333),
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          validator: validator,
          style: const TextStyle(fontSize: 13),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(fontSize: 12, color: Colors.grey),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(color: Color(0xFFDDDDDD)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(color: Color(0xFF22013A), width: 2),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(color: Color(0xFFDDDDDD)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContactReasons() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Common Reasons to Contact Us',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: Color(0xFF22013A),
            ),
          ),
          const SizedBox(height: 14),
          ...contactReasons.map(
            (reason) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const FaIcon(
                    FontAwesomeIcons.graduationCap,
                    color: Color(0xFF22013A),
                    size: 18,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      reason,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF333333),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: const Border(
                left: BorderSide(color: Color(0xFF8E5203), width: 5),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Need Immediate Assistance?',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF22013A),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'For quick enquiries call or WhatsApp us directly.',
                  style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                ),
                const SizedBox(height: 12),
                GestureDetector(
                  onTap: () => _launchUrl('tel:+923309998880'),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF22013A),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        FaIcon(
                          FontAwesomeIcons.phone,
                          color: Colors.white,
                          size: 16,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Call Now: +92 330 9998880',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ],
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

  Widget _buildFaqSection() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFF8F9FF), Color(0xFFF0F2FF)],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Frequently Asked Questions',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Color(0xFF22013A),
            ),
          ),
          const SizedBox(height: 16),
          ...faqs.map(
            (faq) => Container(
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const FaIcon(
                        FontAwesomeIcons.questionCircle,
                        color: Color(0xFF22013A),
                        size: 22,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          faq['question']!,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF22013A),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.only(left: 32),
                    child: Text(
                      faq['answer']!,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                        height: 1.6,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Divider(),
          const SizedBox(height: 8),
          Text(
            'Need more answers? Review our full FAQ section or contact us.',
            style: TextStyle(fontSize: 13, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildCtaSection() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2A043B), Color(0xFF868528)],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'All Set to Begin Your Tech Journey?',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Enroll today and start your technology career with iTechSkill. We're here to walk you through the process.",
            style: TextStyle(color: Colors.white, fontSize: 13, height: 1.6),
          ),
          const SizedBox(height: 20),
          // ── FIX 1: "Explore All Courses" now navigates to courses screen ──
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                widget.onNavigateToCourses?.call();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF9F493),
                foregroundColor: const Color(0xFF22013A),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Explore All Courses',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
              ),
            ),
          ),
          const SizedBox(height: 10),
          // ── FIX 2: "Apply for Admission" now navigates to courses screen ──
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                widget.onNavigateToCourses?.call();
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.white, width: 2),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Apply for Admission',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _launchUrl('https://wa.me/923309998880'),
              icon: const FaIcon(FontAwesomeIcons.whatsapp, size: 18),
              label: const Text(
                'Chat on WhatsApp',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF25D366),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Typical Response Time: 2-4 hours on business days',
            style: TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      color: const Color(0xFF22013A),
      child: const Column(
        children: [
          Text(
            'iTechSkill',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Empowering learners with industry-ready skills.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white60, fontSize: 13),
          ),
          SizedBox(height: 16),
          Divider(color: Colors.white24),
          SizedBox(height: 12),
          Text(
            '© 2026 iTechSkill. All rights reserved.',
            style: TextStyle(color: Colors.white38, fontSize: 12),
          ),
        ],
      ),
    );
  }
}