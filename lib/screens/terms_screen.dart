// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'dart:io';

// class TermsPage extends StatelessWidget {
//   const TermsPage({super.key});

//   Future<void> _downloadPDF(BuildContext context) async {
//     try {
//       // Show loading indicator
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Downloading Terms PDF...'),
//           duration: Duration(seconds: 2),
//         ),
//       );

//       // Load the PDF from assets
//       final byteData = await rootBundle.load('assets/pdfs/Terms.pdf');
//       final bytes = byteData.buffer.asUint8List();
      
//       // Get temporary directory
//       final dir = await getTemporaryDirectory();
//       final file = File('${dir.path}/terms.pdf');
      
//       // Write bytes to file
//       await file.writeAsBytes(bytes, flush: true);
      
//       // Show success message
//       if (context.mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('PDF downloaded successfully!'),
//             backgroundColor: Colors.green,
//             duration: Duration(seconds: 2),
//           ),
//         );
//       }
//     } catch (e) {
//       if (context.mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('Could not download PDF. Error: ${e.toString()}'),
//             backgroundColor: Colors.red,
//             duration: Duration(seconds: 3),
//           ),
//         );
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Terms & Conditions'),
//         backgroundColor: const Color(0xFF2A043B),
//         foregroundColor: Colors.white,
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             // Hero Section
//             _buildHeroSection(),

//             Padding(
//               padding: const EdgeInsets.all(12.0),
//               child: Column(
//                 children: [
//                   // Important Notice
//                   _buildNoticeSection(),

//                   const SizedBox(height: 24),

//                   // Key Points Section
//                   _buildKeyPointsSection(),

//                   const SizedBox(height: 32),

//                   // Main Terms Sections
//                   _buildTermsSections(),

//                   const SizedBox(height: 32),

//                   // Contact Section
//                   _buildContactSection(context),
                  
//                   const SizedBox(height: 16),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ==================== HERO SECTION ====================
//   Widget _buildHeroSection() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [Color(0xFF2A043B), Color(0xFF868528)],
//         ),
//       ),
//       child: Column(
//         children: [
//           const Icon(
//             Icons.description,
//             size: 45,
//             color: Color(0xFFF9F493),
//           ),
//           const SizedBox(height: 10),
//           const Text(
//             "Terms & Conditions",
//             style: TextStyle(
//               fontSize: 22,
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//               height: 1.2,
//             ),
//             textAlign: TextAlign.center,
//           ),
//           const SizedBox(height: 10),
//           const Text(
//             "When using iTechSkill.com, you need to agree to the following Terms and Conditions. "
//             "Please study them carefully before enrolling in any course.",
//             style: TextStyle(
//               fontSize: 12,
//               color: Colors.white,
//               height: 1.3,
//             ),
//             textAlign: TextAlign.center,
//           ),
//         ],
//       ),
//     );
//   }

//   // ==================== IMPORTANT NOTICE ====================
//   Widget _buildNoticeSection() {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: const Color(0xFFFFF8E1),
//         borderRadius: BorderRadius.circular(10),
//         border: const Border(
//           left: BorderSide(color: Color(0xFF22013A), width: 4),
//         ),
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Icon(
//             Icons.warning_amber_rounded,
//             size: 24,
//             color: Color(0xFF22013A),
//           ),
//           const SizedBox(width: 10),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: const [
//                 Text(
//                   "Important Notice",
//                   style: TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xFF22013A),
//                   ),
//                 ),
//                 SizedBox(height: 4),
//                 Text(
//                   "These Terms & Conditions are a legally binding agreement between you and iTechSkill. "
//                   "You accept these terms by logging in or using our platform.",
//                   style: TextStyle(
//                     fontSize: 11,
//                     color: Colors.black87,
//                     height: 1.3,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ==================== KEY POINTS ====================
//   Widget _buildKeyPointsSection() {
//     final keyPoints = [
//       {
//         "icon": Icons.school,
//         "title": "For Educational Use Only",
//         "desc": "All materials for personal learning",
//         "color": const Color(0xFF22013A),
//       },
//       {
//         "icon": Icons.verified,
//         "title": "All Requirements Completed",
//         "desc": "Certificates require full completion",
//         "color": const Color(0xFF8E5203),
//       },
//       {
//         "icon": Icons.gavel,
//         "title": "Binding Agreement",
//         "desc": "Using platform means you accept terms",
//         "color": const Color(0xFF22013A),
//       },
//       {
//         "icon": Icons.update,
//         "title": "Stay Current",
//         "desc": "Check for term updates regularly",
//         "color": const Color(0xFF868528),
//       },
//     ];

//     return Column(
//       children: [
//         const Text(
//           "Key Points to Remember",
//           style: TextStyle(
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//             color: Color(0xFF22013A),
//           ),
//           textAlign: TextAlign.center,
//         ),
//         const SizedBox(height: 20),
//         GridView.builder(
//           shrinkWrap: true,
//           physics: const NeverScrollableScrollPhysics(),
//           gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//             crossAxisCount: 2,
//             crossAxisSpacing: 12,
//             mainAxisSpacing: 12,
//             childAspectRatio: 1.1,
//           ),
//           itemCount: keyPoints.length,
//           itemBuilder: (context, index) {
//             final point = keyPoints[index];
//             return Card(
//               elevation: 3,
//               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//               child: Padding(
//                 padding: const EdgeInsets.all(10),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     CircleAvatar(
//                       radius: 22,
//                       backgroundColor: point['color'] as Color,
//                       child: Icon(
//                         point['icon'] as IconData,
//                         size: 24,
//                         color: Colors.white,
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     Text(
//                       point['title'] as String,
//                       style: const TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.bold,
//                         color: Color(0xFF22013A),
//                       ),
//                       textAlign: TextAlign.center,
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       point['desc'] as String,
//                       style: const TextStyle(fontSize: 10, color: Colors.black87, height: 1.2),
//                       textAlign: TextAlign.center,
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ],
//     );
//   }

//   // ==================== MAIN TERMS SECTIONS ====================
//   Widget _buildTermsSections() {
//     final sections = [
//       {
//         "title": "Using the Platform",
//         "icon": Icons.menu_book,
//         "items": [
//           "Personal & educational use only",
//           "No reproduction of course content",
//           "No account sharing",
//           "One account per user",
//           "No commercial use without permission",
//           "Comply with copyright laws",
//           "Respect intellectual property"
//         ],
//         "color": const Color(0xFF22013A),
//       },
//       {
//         "title": "Enrollment & Payments",
//         "icon": Icons.payment,
//         "items": [
//           "Pay fees to access courses",
//           "Prices subject to change",
//           "Refund policies apply",
//           "Payment in advance",
//           "Auto-renewal unless cancelled",
//           "No refunds for digital products",
//           "Payment disputes may suspend account"
//         ],
//         "color": const Color(0xFF8E5203),
//       },
//       {
//         "title": "Certificate",
//         "icon": Icons.workspace_premium,
//         "items": [
//           "Complete course for certificate",
//           "Submit all projects",
//           "Meet all assessments",
//           "Employers can verify digitally",
//           "Digital cert within 14 business days",
//           "Online verification available",
//           "Replacement fees may apply"
//         ],
//         "color": const Color(0xFF22013A),
//       },
//       {
//         "title": "User Conduct",
//         "icon": Icons.people,
//         "items": [
//           "Be polite to teachers & students",
//           "No misuse of platform",
//           "Maintain ethical behavior",
//           "No harassment or discrimination",
//           "Follow community guidelines",
//           "Report technical issues",
//           "Provide constructive feedback"
//         ],
//         "color": const Color(0xFF868528),
//       },
//       {
//         "title": "Limitation of Liability",
//         "icon": Icons.security,
//         "items": [
//           "No guarantee of career outcomes",
//           "Not responsible for technical issues",
//           "No employment guarantee",
//           "Maintenance may cause disruptions",
//           "Third-party issues not covered",
//           "User responsible for device & internet",
//           "No warranty for content accuracy"
//         ],
//         "color": const Color(0xFF2A043B),
//       },
//       {
//         "title": "Changes to Terms",
//         "icon": Icons.update,
//         "items": [
//           "We can modify these Terms",
//           "Use implies acceptance of changes",
//           "Major changes announced",
//           "30 days notice for major changes",
//           "Regularly review Terms",
//           "Previous versions available on request",
//           "Governing law & jurisdiction apply"
//         ],
//         "color": const Color(0xFF22013A),
//       },
//       {
//         "title": "Content Protection",
//         "icon": Icons.shield,
//         "items": [
//           "No screenshots of content",
//           "No screen recording allowed",
//           "Violations cause enrollment removal",
//           "No refund for violations",
//           "We monitor and enforce policy"
//         ],
//         "color": const Color(0xFF2A043B),
//       },
//     ];

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: sections.map((section) {
//         return Card(
//           margin: const EdgeInsets.only(bottom: 16),
//           elevation: 3,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//           child: Column(
//             children: [
//               // Header
//               Container(
//                 padding: const EdgeInsets.all(12),
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [section['color'] as Color, (section['color'] as Color).withOpacity(0.85)],
//                   ),
//                   borderRadius: const BorderRadius.only(
//                     topLeft: Radius.circular(10),
//                     topRight: Radius.circular(10),
//                   ),
//                 ),
//                 child: Row(
//                   children: [
//                     Icon(
//                       section['icon'] as IconData,
//                       color: Colors.white,
//                       size: 20,
//                     ),
//                     const SizedBox(width: 8),
//                     Expanded(
//                       child: Text(
//                         section['title'] as String,
//                         style: const TextStyle(
//                           fontSize: 14,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               // Content
//               Padding(
//                 padding: const EdgeInsets.all(12),
//                 child: Column(
//                   children: (section['items'] as List<String>)
//                       .map((item) => Padding(
//                             padding: const EdgeInsets.only(bottom: 8),
//                             child: Row(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 const Icon(
//                                   Icons.check_circle,
//                                   color: Colors.green,
//                                   size: 14,
//                                 ),
//                                 const SizedBox(width: 8),
//                                 Expanded(
//                                   child: Text(
//                                     item,
//                                     style: const TextStyle(
//                                       fontSize: 11,
//                                       height: 1.3,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ))
//                       .toList(),
//                 ),
//               ),
//             ],
//           ),
//         );
//       }).toList(),
//     );
//   }

//   // ==================== CONTACT SECTION ====================
//   Widget _buildContactSection(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 4),
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           colors: [Color(0xFF2A043B), Color(0xFF868528)],
//         ),
//         borderRadius: BorderRadius.circular(14),
//       ),
//       child: Column(
//         children: [
//           const Icon(
//             Icons.contact_support,
//             size: 42,
//             color: Color(0xFFEEE0F8),
//           ),
//           const SizedBox(height: 10),
//           const Text(
//             "Questions about Our Terms?",
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//             ),
//             textAlign: TextAlign.center,
//           ),
//           const SizedBox(height: 6),
//           const Text(
//             "Contact our legal team for questions about Terms & Conditions.",
//             style: TextStyle(
//               fontSize: 11,
//               color: Colors.white70,
//               height: 1.3,
//             ),
//             textAlign: TextAlign.center,
//           ),
//           const SizedBox(height: 20),

//           Wrap(
//             spacing: 8,
//             runSpacing: 8,
//             alignment: WrapAlignment.center,
//             children: [
//               // Email Button
//               ElevatedButton.icon(
//                 onPressed: () => launchUrl(Uri.parse("mailto:itechskill6@gmail.com")),
//                 icon: const Icon(Icons.email, size: 16),
//                 label: const Text("Email Us"),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFF22013A),
//                   foregroundColor: Colors.white,
//                   padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                   textStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
//                 ),
//               ),

//               // WhatsApp Button
//               ElevatedButton.icon(
//                 onPressed: () => launchUrl(Uri.parse("https://wa.me/03309998880")),
//                 icon: const Icon(Icons.chat, size: 16, color: Colors.white),
//                 label: const Text("WhatsApp Us"),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFF25D366),
//                   foregroundColor: Colors.white,
//                   padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                   textStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
//                 ),
//               ),

//               // Download PDF Button
//               OutlinedButton.icon(
//                 onPressed: () => _downloadPDF(context),
//                 icon: const Icon(Icons.download, size: 16),
//                 label: const Text("Download PDF"),
//                 style: OutlinedButton.styleFrom(
//                   foregroundColor: Colors.white,
//                   side: const BorderSide(color: Colors.white, width: 1.2),
//                   padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                   textStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:open_filex/open_filex.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;

class TermsPage extends StatelessWidget {
  const TermsPage({super.key});

  // ==================== SEND EMAIL VIA BACKEND ====================
  // Opens a contact form popup, user fills name + message,
  // then sends to itechskill6@gmail.com via Node.js /send-email endpoint
  void _showContactFormDialog(BuildContext context) {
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
                        'Send your query to our legal team.',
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
                            // ✅ Call backend /api/send-email endpoint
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
                                    'program': 'Terms & Conditions Query',
                                    'subject':
                                        'Terms & Conditions Query from ${nameController.text.trim()}',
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
                              // ✅ Show Email Sent success popup
                              if (context.mounted) {
                                _showEmailSentSuccessDialog(context);
                              }
                            } else {
                              if (context.mounted) {
                                _showEmailErrorDialog(context,
                                    'Server error: ${response.statusCode}');
                              }
                            }
                          } catch (e) {
                            setState(() => isSending = false);
                            if (context.mounted) {
                              _showEmailErrorDialog(
                                  context, 'Could not send email: $e');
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

  // ✅ Email Sent Success Popup
  void _showEmailSentSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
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
                'Email Sent!',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF22013A),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Your message has been sent to our legal team at itechskill6@gmail.com. We will reply within 24 hours.',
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
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF22013A),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 32, vertical: 12),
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
  void _showEmailErrorDialog(BuildContext context, String error) {
    showDialog(
      context: context,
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
            'Could not send your email. Please try again or contact us directly at itechskill6@gmail.com\n\nError: $error',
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

  // ==================== DOWNLOAD PDF ====================
  Future<void> _downloadPDF(BuildContext context) async {
    try {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Downloading Terms PDF...'),
          duration: Duration(seconds: 2),
        ),
      );

      if (Platform.isAndroid) {
        final androidVersion = await _getAndroidSdkVersion();
        if (androidVersion < 33) {
          final status = await Permission.storage.request();
          if (status.isDenied || status.isPermanentlyDenied) {
            if (context.mounted) {
              ScaffoldMessenger.of(context).clearSnackBars();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text(
                    'Storage permission required. Please allow it in Settings.',
                  ),
                  backgroundColor: Colors.red,
                  duration: const Duration(seconds: 4),
                  action: SnackBarAction(
                    label: 'SETTINGS',
                    textColor: Colors.white,
                    onPressed: () => openAppSettings(),
                  ),
                ),
              );
            }
            return;
          }
        }
      }

      final byteData = await rootBundle.load('assets/pdfs/Terms.pdf');
      final bytes = byteData.buffer.asUint8List();

      if (bytes.isEmpty) {
        throw Exception('PDF file is empty. Please check the file.');
      }

      String filePath;
      const fileName = 'iTechSkill_Terms.pdf';

      if (Platform.isAndroid) {
        final downloadsDir = Directory('/storage/emulated/0/Download');
        if (!await downloadsDir.exists()) {
          await downloadsDir.create(recursive: true);
        }
        filePath = '${downloadsDir.path}/$fileName';
      } else {
        final dir = await getApplicationDocumentsDirectory();
        filePath = '${dir.path}/$fileName';
      }

      final file = File(filePath);
      await file.writeAsBytes(bytes, flush: true);

      final int fileSize = await file.length();

      if (context.mounted) {
        ScaffoldMessenger.of(context).clearSnackBars();

        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Row(
                children: [
                  Icon(Icons.check_circle, color: Colors.green),
                  SizedBox(width: 10),
                  Text('PDF Downloaded!'),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Your PDF has been saved to:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SelectableText(
                          filePath,
                          style: const TextStyle(
                            fontSize: 12,
                            fontFamily: 'monospace',
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'File Name: $fileName',
                          style: const TextStyle(fontSize: 11),
                        ),
                        Text(
                          'File Size: ${(fileSize / 1024).toStringAsFixed(2)} KB',
                          style: const TextStyle(fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'File saved to your Downloads folder. You can find it in your File Manager.',
                    style: TextStyle(fontSize: 11, color: Colors.green),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('OK'),
                ),
                ElevatedButton.icon(
                  onPressed: () async {
                    Navigator.pop(context);
                    try {
                      await OpenFilex.open(filePath);
                    } catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                                'Could not open PDF. Please check your PDF viewer.'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      }
                    }
                  },
                  icon: const Icon(Icons.open_in_new, size: 16),
                  label: const Text('Open PDF'),
                ),
              ],
            );
          },
        );

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('PDF Downloaded Successfully!'),
                Text(
                  'Saved to: Downloads/$fileName',
                  style: const TextStyle(fontSize: 11),
                ),
              ],
            ),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 4),
            action: SnackBarAction(
              label: 'OPEN',
              textColor: Colors.white,
              onPressed: () async {
                await OpenFilex.open(filePath);
              },
            ),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not download PDF. Error: ${e.toString()}'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 4),
          ),
        );
      }
    }
  }

  Future<int> _getAndroidSdkVersion() async {
    try {
      final version = Platform.operatingSystemVersion;
      final sdkMatch = RegExp(r'SDK (\d+)').firstMatch(version);
      if (sdkMatch != null) {
        return int.tryParse(sdkMatch.group(1) ?? '0') ?? 0;
      }
      return 0;
    } catch (e) {
      return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Terms & Conditions'),
        backgroundColor: const Color(0xFF2A043B),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeroSection(),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  _buildNoticeSection(),
                  const SizedBox(height: 24),
                  _buildKeyPointsSection(),
                  const SizedBox(height: 32),
                  _buildTermsSections(),
                  const SizedBox(height: 32),
                  _buildContactSection(context),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==================== HERO SECTION ====================
  Widget _buildHeroSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2A043B), Color(0xFF868528)],
        ),
      ),
      child: Column(
        children: [
          const Icon(Icons.description, size: 45, color: Color(0xFFF9F493)),
          const SizedBox(height: 10),
          const Text(
            "Terms & Conditions",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              height: 1.2,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          const Text(
            "When using iTechSkill.com, you need to agree to the following Terms and Conditions. "
            "Please study them carefully before enrolling in any course.",
            style: TextStyle(fontSize: 12, color: Colors.white, height: 1.3),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // ==================== IMPORTANT NOTICE ====================
  Widget _buildNoticeSection() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8E1),
        borderRadius: BorderRadius.circular(10),
        border: const Border(
          left: BorderSide(color: Color(0xFF22013A), width: 4),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.warning_amber_rounded,
              size: 24, color: Color(0xFF22013A)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Important Notice",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF22013A),
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "These Terms & Conditions are a legally binding agreement between you and iTechSkill. "
                  "You accept these terms by logging in or using our platform.",
                  style: TextStyle(
                      fontSize: 11, color: Colors.black87, height: 1.3),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================== KEY POINTS ====================
  Widget _buildKeyPointsSection() {
    final keyPoints = [
      {
        "icon": Icons.school,
        "title": "For Educational Use Only",
        "desc": "All materials for personal learning",
        "color": const Color(0xFF22013A),
      },
      {
        "icon": Icons.verified,
        "title": "All Requirements Completed",
        "desc": "Certificates require full completion",
        "color": const Color(0xFF8E5203),
      },
      {
        "icon": Icons.gavel,
        "title": "Binding Agreement",
        "desc": "Using platform means you accept terms",
        "color": const Color(0xFF22013A),
      },
      {
        "icon": Icons.update,
        "title": "Stay Current",
        "desc": "Check for term updates regularly",
        "color": const Color(0xFF868528),
      },
    ];

    return Column(
      children: [
        const Text(
          "Key Points to Remember",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF22013A),
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.1,
          ),
          itemCount: keyPoints.length,
          itemBuilder: (context, index) {
            final point = keyPoints[index];
            return Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: point['color'] as Color,
                      child: Icon(point['icon'] as IconData,
                          size: 24, color: Colors.white),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      point['title'] as String,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF22013A),
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      point['desc'] as String,
                      style: const TextStyle(
                          fontSize: 10, color: Colors.black87, height: 1.2),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  // ==================== MAIN TERMS SECTIONS ====================
  Widget _buildTermsSections() {
    final sections = [
      {
        "title": "Using the Platform",
        "icon": Icons.menu_book,
        "items": [
          "Personal & educational use only",
          "No reproduction of course content",
          "No account sharing",
          "One account per user",
          "No commercial use without permission",
          "Comply with copyright laws",
          "Respect intellectual property"
        ],
        "color": const Color(0xFF22013A),
      },
      {
        "title": "Enrollment & Payments",
        "icon": Icons.payment,
        "items": [
          "Pay fees to access courses",
          "Prices subject to change",
          "Refund policies apply",
          "Payment in advance",
          "Auto-renewal unless cancelled",
          "No refunds for digital products",
          "Payment disputes may suspend account"
        ],
        "color": const Color(0xFF8E5203),
      },
      {
        "title": "Certificate",
        "icon": Icons.workspace_premium,
        "items": [
          "Complete course for certificate",
          "Submit all projects",
          "Meet all assessments",
          "Employers can verify digitally",
          "Digital cert within 14 business days",
          "Online verification available",
          "Replacement fees may apply"
        ],
        "color": const Color(0xFF22013A),
      },
      {
        "title": "User Conduct",
        "icon": Icons.people,
        "items": [
          "Be polite to teachers & students",
          "No misuse of platform",
          "Maintain ethical behavior",
          "No harassment or discrimination",
          "Follow community guidelines",
          "Report technical issues",
          "Provide constructive feedback"
        ],
        "color": const Color(0xFF868528),
      },
      {
        "title": "Limitation of Liability",
        "icon": Icons.security,
        "items": [
          "No guarantee of career outcomes",
          "Not responsible for technical issues",
          "No employment guarantee",
          "Maintenance may cause disruptions",
          "Third-party issues not covered",
          "User responsible for device & internet",
          "No warranty for content accuracy"
        ],
        "color": const Color(0xFF2A043B),
      },
      {
        "title": "Changes to Terms",
        "icon": Icons.update,
        "items": [
          "We can modify these Terms",
          "Use implies acceptance of changes",
          "Major changes announced",
          "30 days notice for major changes",
          "Regularly review Terms",
          "Previous versions available on request",
          "Governing law & jurisdiction apply"
        ],
        "color": const Color(0xFF22013A),
      },
      {
        "title": "Content Protection",
        "icon": Icons.shield,
        "items": [
          "No screenshots of content",
          "No screen recording allowed",
          "Violations cause enrollment removal",
          "No refund for violations",
          "We monitor and enforce policy"
        ],
        "color": const Color(0xFF2A043B),
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: sections.map((section) {
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          elevation: 3,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      section['color'] as Color,
                      (section['color'] as Color).withOpacity(0.85)
                    ],
                  ),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(section['icon'] as IconData,
                        color: Colors.white, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        section['title'] as String,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: (section['items'] as List<String>)
                      .map((item) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(Icons.check_circle,
                                    color: Colors.green, size: 14),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    item,
                                    style: const TextStyle(
                                        fontSize: 11, height: 1.3),
                                  ),
                                ),
                              ],
                            ),
                          ))
                      .toList(),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  // ==================== CONTACT SECTION ====================
  Widget _buildContactSection(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2A043B), Color(0xFF868528)],
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          const Icon(Icons.contact_support, size: 42, color: Color(0xFFEEE0F8)),
          const SizedBox(height: 10),
          const Text(
            "Questions about Our Terms?",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          const Text(
            "Contact our legal team for questions about Terms & Conditions.",
            style: TextStyle(fontSize: 11, color: Colors.white70, height: 1.3),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: [
              // ✅ Email Button — opens contact form popup
              ElevatedButton.icon(
                onPressed: () => _showContactFormDialog(context),
                icon: const Icon(Icons.email, size: 16),
                label: const Text("Email Us"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF22013A),
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  textStyle: const TextStyle(
                      fontSize: 11, fontWeight: FontWeight.bold),
                ),
              ),
              // WhatsApp Button
              ElevatedButton.icon(
                onPressed: () =>
                    launchUrl(Uri.parse("https://wa.me/923309998880")),
                icon: const Icon(Icons.chat, size: 16, color: Colors.white),
                label: const Text("WhatsApp Us"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF25D366),
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  textStyle: const TextStyle(
                      fontSize: 11, fontWeight: FontWeight.bold),
                ),
              ),
              // Download PDF Button
              OutlinedButton.icon(
                onPressed: () => _downloadPDF(context),
                icon: const Icon(Icons.download, size: 16),
                label: const Text("Download PDF"),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: const BorderSide(color: Colors.white, width: 1.2),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  textStyle: const TextStyle(
                      fontSize: 11, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}