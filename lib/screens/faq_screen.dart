// import 'package:flutter/material.dart';
// import 'package:itechskill_app/screens/contact_us.dart';
// import 'package:itechskill_app/screens/helpcenter_screen.dart';
// import 'package:url_launcher/url_launcher.dart';

// class FaqScreen extends StatefulWidget {
//   const FaqScreen({Key? key}) : super(key: key);

//   @override
//   _FaqScreenState createState() => _FaqScreenState();
// }

// class _FaqScreenState extends State<FaqScreen> {
//   int? _activeIndex;

//   void _toggleFAQ(int index) {
//     setState(() {
//       _activeIndex = _activeIndex == index ? null : index;
//     });
//   }

//   final List<Map<String, dynamic>> faqs = [
//     {
//       'id': 1,
//       'question': 'What training programs do you offer?',
//       'answer':
//           'We offer professional training in Data Science, Artificial Intelligence, Generative AI, DevOps, Cloud Computing, Full Stack Development, Mobile App Development, Blockchain Development, Cyber Security, Front-End Development, Back-End Development, Laravel Development, Database Management, WordPress Development, Digital Marketing, Social Media Marketing, SEO, Content Writing, Graphic Designing, Adobe Photoshop, Video & Audio Editing, Business Development, and E-Commerce Specialization.',
//       'icon': Icons.school,
//     },
//     {
//       'id': 2,
//       'question': 'Are your courses designed according to industry standards?',
//       'answer':
//           'Yes, all programs are designed in alignment with current industry trends, tools, and market demands.',
//       'icon': Icons.laptop,
//     },
//     {
//       'id': 3,
//       'question': 'Who can enroll in these training programs?',
//       'answer':
//           'Students, fresh graduates, professionals, freelancers, and entrepreneurs looking to enhance their digital and technical skills can enroll.',
//       'icon': Icons.all_inclusive,
//     },
//     {
//       'id': 4,
//       'question': 'Do you offer beginner to advanced level training?',
//       'answer':
//           'Yes, we provide structured learning paths from foundational to advanced levels.',
//       'icon': Icons.card_membership,
//     },
//     {
//       'id': 5,
//       'question': 'Is practical training included in all courses?',
//       'answer':
//           'Yes, our programs emphasize hands-on training, live projects, case studies, and real-world applications.',
//       'icon': Icons.emoji_events,
//     },
//     {
//       'id': 6,
//       'question': 'What skills will I gain in Data Science and AI training?',
//       'answer':
//           'You will develop expertise in data analysis, machine learning, AI models, predictive analytics, and Generative AI applications.',
//       'icon': Icons.headset_mic,
//     },
//     {
//       'id': 7,
//       'question': 'What does the Full Stack and Web Development program cover?',
//       'answer':
//           'It covers front-end technologies, back-end development, databases, APIs, Laravel, WordPress, and complete web application development.',
//       'icon': Icons.check_circle,
//     },
//     {
//       'id': 8,
//       'question': 'What is included in the Cloud Computing and DevOps training?',
//       'answer':
//           'The program includes cloud platforms, deployment strategies, automation tools, CI/CD pipelines, and infrastructure management.',
//       'icon': Icons.laptop,
//     },
//     {
//       'id': 9,
//       'question': 'Do you provide Mobile App Development training?',
//       'answer':
//           'Yes, we offer comprehensive mobile app development training covering UI/UX, app architecture, and deployment processes.',
//       'icon': Icons.check_circle,
//     },
//     {
//       'id': 10,
//       'question': 'What will I learn in Cyber Security and Blockchain Development?',
//       'answer':
//           'You will learn system security principles, threat management, ethical security practices, and blockchain fundamentals and applications.',
//       'icon': Icons.book,
//     },
//     {
//       'id': 11,
//       'question': 'What tools are used in Graphic Designing and Adobe Photoshop training?',
//       'answer':
//           'Students are trained on professional design tools including Adobe Photoshop and other industry-standard creative software.',
//       'icon': Icons.all_inclusive,
//     },
//     {
//       'id': 12,
//       'question': 'What does Video & Audio Editing training include?',
//       'answer':
//           'The course covers professional editing techniques, post-production processes, and multimedia content creation.',
//       'icon': Icons.group,
//     },
//     {
//       'id': 13,
//       'question': 'What is covered in Digital Marketing and SEO training?',
//       'answer':
//           'The program includes social media marketing, paid advertising, search engine optimization, keyword research, analytics, and campaign strategy.',
//       'icon': Icons.group,
//     },
//     {
//       'id': 14,
//       'question': 'Do you offer Social Media Marketing specialization?',
//       'answer':
//           'Yes, we provide dedicated training in platform strategy, audience targeting, ad campaigns, and performance analysis.',
//       'icon': Icons.group,
//     },
//     {
//       'id': 15,
//       'question': 'What does the Business Development and E-Commerce Specialist program focus on?',
//       'answer':
//           'It focuses on online business growth strategies, sales funnels, digital marketplaces, brand positioning, and revenue optimization.',
//       'icon': Icons.group,
//     },
//     {
//       'id': 16,
//       'question': 'Are certifications provided after course completion?',
//       'answer':
//           'Yes, participants receive a professional certificate upon successful completion of the training.',
//       'icon': Icons.group,
//     },
//     {
//       'id': 17,
//       'question': 'Do you provide career support or job assistance?',
//       'answer':
//           'We provide career counseling, CV and portfolio development, interview preparation, and freelancing guidance.',
//       'icon': Icons.group,
//     },
//     {
//       'id': 18,
//       'question': 'Are classes available online and on-campus?',
//       'answer':
//           'Yes, we offer both online and physical classroom training for flexibility.',
//       'icon': Icons.group,
//     },
//     {
//       'id': 19,
//       'question': 'How long are the training programs?',
//       'answer':
//           'Course duration typically ranges from 2 to 6 months depending on the specialization and learning track.',
//       'icon': Icons.group,
//     },
//     {
//       'id': 20,
//       'question': 'How can I enroll in a course?',
//       'answer':
//           'You can enroll by contacting our admissions team through our website, phone, or by visiting our campus for consultation and registration.',
//       'icon': Icons.group,
//     },
//   ];

//   Future<void> _launchUrl(String url) async {
//     final Uri uri = Uri.parse(url);
//     if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Could not open link')),
//       );
//     }
//   }

//   // ✅ Navigate based on resource route
//   void _handleResourceTap(Map<String, dynamic> resource) {
//     final route = resource['route'] as String;
//     switch (route) {
//       case '/HelpCenter':
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => const HelpCenterScreen()),
//         );
//         break;
//       case '/contact':
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => const ContactScreen()),
//         );
//         break;
//       default:
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Navigating to ${resource['title']}')),
//         );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF2D1B4E),
//         title: const Text('FAQs', style: TextStyle(color: Colors.white)),
//         iconTheme: const IconThemeData(color: Colors.white),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             _buildHeroSection(),
//             _buildFaqAccordionSection(),
//             _buildContactSupportSection(),
//             _buildAdditionalResourcesSection(),
//             _buildFooter(),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildHeroSection() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Color(0xFF2D1B4E), Color(0xFF3D1A6E)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//       ),
//       child: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.15),
//               shape: BoxShape.circle,
//             ),
//             child: const Icon(Icons.help_outline, color: Colors.white, size: 40),
//           ),
//           const SizedBox(height: 20),
//           const Text(
//             'Frequently Asked Questions',
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 22,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           const SizedBox(height: 12),
//           const Text(
//             'Get fast answers to your questions about courses, enrollment, certificates and more.',
//             textAlign: TextAlign.center,
//             style: TextStyle(color: Colors.white70, fontSize: 13),
//           ),
//           const SizedBox(height: 8),
//           const Text(
//             "Looking for something you can't find? We are always stand by to assist you.",
//             textAlign: TextAlign.center,
//             style: TextStyle(color: Colors.white60, fontSize: 12),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildFaqAccordionSection() {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const SizedBox(height: 8),
//           const Text(
//             'All Frequently Asked Questions',
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: Color(0xFF2D1B4E),
//             ),
//           ),
//           const SizedBox(height: 6),
//           const Text(
//             'Click on a question to see the answer.',
//             style: TextStyle(fontSize: 13, color: Colors.grey),
//           ),
//           const SizedBox(height: 16),
//           ...faqs.asMap().entries.map((entry) {
//             final index = entry.key;
//             final faq = entry.value;
//             final isActive = _activeIndex == index;
//             return _buildFaqItem(faq, index, isActive);
//           }).toList(),
//         ],
//       ),
//     );
//   }

//   Widget _buildFaqItem(Map<String, dynamic> faq, int index, bool isActive) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 10),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(
//           color: isActive ? const Color(0xFF3D1A6E) : Colors.grey.shade200,
//           width: isActive ? 1.5 : 1,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 6,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           InkWell(
//             onTap: () => _toggleFAQ(index),
//             borderRadius: BorderRadius.circular(12),
//             child: Padding(
//               padding: const EdgeInsets.all(14),
//               child: Row(
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF3D1A6E).withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Icon(
//                       faq['icon'] as IconData,
//                       color: const Color(0xFF3D1A6E),
//                       size: 18,
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: Text(
//                       faq['question'],
//                       style: TextStyle(
//                         fontSize: 13,
//                         fontWeight: FontWeight.w600,
//                         color: isActive
//                             ? const Color(0xFF3D1A6E)
//                             : const Color(0xFF1A1A1A),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 8),
//                   Icon(
//                     isActive ? Icons.keyboard_arrow_down : Icons.arrow_forward,
//                     color: const Color(0xFF3D1A6E),
//                     size: 18,
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           if (isActive)
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
//               decoration: BoxDecoration(
//                 color: const Color(0xFF3D1A6E).withOpacity(0.03),
//                 borderRadius: const BorderRadius.only(
//                   bottomLeft: Radius.circular(12),
//                   bottomRight: Radius.circular(12),
//                 ),
//               ),
//               child: Text(
//                 faq['answer'],
//                 style: const TextStyle(
//                   fontSize: 13,
//                   color: Colors.black87,
//                   height: 1.6,
//                 ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }

//   Widget _buildContactSupportSection() {
//     return Container(
//       margin: const EdgeInsets.all(16),
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           colors: [Color(0xFF2D1B4E), Color(0xFF3D1A6E)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Column(
//         children: [
//           const Icon(Icons.help_outline, color: Colors.white, size: 32),
//           const SizedBox(height: 10),
//           const Text(
//             'Still Have Questions?',
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           const SizedBox(height: 8),
//           const Text(
//             'Our customer service is happy to assist you with any questions or issues that you have.',
//             textAlign: TextAlign.center,
//             style: TextStyle(color: Colors.white70, fontSize: 12),
//           ),
//           const SizedBox(height: 16),
//           _buildContactCard(
//             icon: Icons.email,
//             title: 'Email Support',
//             subtitle: 'For detailed inquiries and documentation',
//             linkText: 'itechskill6@gmail.com',
//             onTap: () => _launchUrl('mailto:itechskill6@gmail.com'),
//             iconColor: const Color(0xFF4A90D9),
//           ),
//           const SizedBox(height: 10),
//           _buildContactCard(
//             icon: Icons.chat,
//             title: 'WhatsApp Support',
//             subtitle: 'Quick answers and instant assistance',
//             linkText: '+92 330 9998880',
//             onTap: () => _launchUrl('https://wa.me/923309998880'),
//             iconColor: const Color(0xFF25D366),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildContactCard({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required String linkText,
//     required VoidCallback onTap,
//     required Color iconColor,
//   }) {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.12),
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.white24),
//       ),
//       child: Row(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(10),
//             decoration: BoxDecoration(
//               color: iconColor.withOpacity(0.2),
//               shape: BoxShape.circle,
//             ),
//             child: Icon(icon, color: iconColor, size: 20),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 13,
//                   ),
//                 ),
//                 const SizedBox(height: 2),
//                 Text(
//                   subtitle,
//                   style: const TextStyle(color: Colors.white60, fontSize: 11),
//                 ),
//                 const SizedBox(height: 4),
//                 GestureDetector(
//                   onTap: onTap,
//                   child: Text(
//                     linkText,
//                     style: const TextStyle(
//                       color: Color(0xFF90CAF9),
//                       fontSize: 11,
//                       decoration: TextDecoration.underline,
//                       decorationColor: Color(0xFF90CAF9),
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

//   Widget _buildAdditionalResourcesSection() {
//     final resources = [
//       {
//         'icon': Icons.headset_mic,
//         'title': 'Help Center',
//         'subtitle': 'Detailed guides and troubleshooting articles',
//         'link': 'Explore Help Center',
//         'route': '/HelpCenter',
//       },
//       {
//         'icon': Icons.school,
//         'title': 'Course Catalog',
//         'subtitle': 'View all programs and courses that are available',
//         'link': 'View Courses',
//         'route': '/courses',
//       },
//       {
//         'icon': Icons.card_membership,
//         'title': 'Certifications',
//         'subtitle': 'Learn about our certification programs',
//         'link': 'View Certifications',
//         'route': '/certification',
//       },
//       {
//         'icon': Icons.email,
//         'title': 'Contact Form',
//         'subtitle': 'If you have any in-depth questions, send them to our staff',
//         'link': 'Contact Us',
//         'route': '/contact',
//       },
//     ];

//     return Padding(
//       padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'Additional Resources',
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: Color(0xFF2D1B4E),
//             ),
//           ),
//           const SizedBox(height: 14),
//           Row(
//             children: [
//               Expanded(child: _buildResourceCard(resources[0])),
//               const SizedBox(width: 12),
//               Expanded(child: _buildResourceCard(resources[1])),
//             ],
//           ),
//           const SizedBox(height: 12),
//           Row(
//             children: [
//               Expanded(child: _buildResourceCard(resources[2])),
//               const SizedBox(width: 12),
//               Expanded(child: _buildResourceCard(resources[3])),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildResourceCard(Map<String, dynamic> resource) {
//     return GestureDetector(
//       // ✅ UPDATED: Navigate to correct screen
//       onTap: () => _handleResourceTap(resource),
//       child: Container(
//         padding: const EdgeInsets.all(14),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: Colors.grey.shade200),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.05),
//               blurRadius: 6,
//               offset: const Offset(0, 2),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: const Color(0xFF3D1A6E).withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Icon(
//                 resource['icon'] as IconData,
//                 color: const Color(0xFF3D1A6E),
//                 size: 22,
//               ),
//             ),
//             const SizedBox(height: 10),
//             Text(
//               resource['title'] as String,
//               style: const TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: 13,
//                 color: Color(0xFF1A1A1A),
//               ),
//             ),
//             const SizedBox(height: 4),
//             Text(
//               resource['subtitle'] as String,
//               style: TextStyle(fontSize: 11, color: Colors.grey[600]),
//               maxLines: 2,
//               overflow: TextOverflow.ellipsis,
//             ),
//             const SizedBox(height: 10),
//             Row(
//               children: [
//                 Flexible(
//                   child: Text(
//                     resource['link'] as String,
//                     style: const TextStyle(
//                       fontSize: 11,
//                       color: Color(0xFF3D1A6E),
//                       fontWeight: FontWeight.w600,
//                     ),
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                 ),
//                 const SizedBox(width: 4),
//                 const Icon(Icons.arrow_forward,
//                     size: 11, color: Color(0xFF3D1A6E)),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildFooter() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
//       color: const Color(0xFF2D1B4E),
//       child: Column(
//         children: [
//           const Text(
//             'iTechSkill',
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           const SizedBox(height: 8),
//           const Text(
//             'Empowering learners with industry-ready skills.',
//             textAlign: TextAlign.center,
//             style: TextStyle(color: Colors.white60, fontSize: 13),
//           ),
//           const SizedBox(height: 16),
//           const Divider(color: Colors.white24),
//           const SizedBox(height: 12),
//           const Text(
//             '© 2026 iTechSkill. All rights reserved.',
//             style: TextStyle(color: Colors.white38, fontSize: 12),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:itechskill_app/screens/contact_us.dart';
import 'package:itechskill_app/screens/helpcenter_screen.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class FaqScreen extends StatefulWidget {
  const FaqScreen({Key? key}) : super(key: key);

  @override
  _FaqScreenState createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  int? _activeIndex;

  void _toggleFAQ(int index) {
    setState(() {
      _activeIndex = _activeIndex == index ? null : index;
    });
  }

  final List<Map<String, dynamic>> faqs = [
    {
      'id': 1,
      'question': 'What training programs do you offer?',
      'answer':
          'We offer professional training in Data Science, Artificial Intelligence, Generative AI, DevOps, Cloud Computing, Full Stack Development, Mobile App Development, Blockchain Development, Cyber Security, Front-End Development, Back-End Development, Laravel Development, Database Management, WordPress Development, Digital Marketing, Social Media Marketing, SEO, Content Writing, Graphic Designing, Adobe Photoshop, Video & Audio Editing, Business Development, and E-Commerce Specialization.',
      'icon': Icons.school,
    },
    {
      'id': 2,
      'question': 'Are your courses designed according to industry standards?',
      'answer':
          'Yes, all programs are designed in alignment with current industry trends, tools, and market demands.',
      'icon': Icons.laptop,
    },
    {
      'id': 3,
      'question': 'Who can enroll in these training programs?',
      'answer':
          'Students, fresh graduates, professionals, freelancers, and entrepreneurs looking to enhance their digital and technical skills can enroll.',
      'icon': Icons.all_inclusive,
    },
    {
      'id': 4,
      'question': 'Do you offer beginner to advanced level training?',
      'answer':
          'Yes, we provide structured learning paths from foundational to advanced levels.',
      'icon': Icons.card_membership,
    },
    {
      'id': 5,
      'question': 'Is practical training included in all courses?',
      'answer':
          'Yes, our programs emphasize hands-on training, live projects, case studies, and real-world applications.',
      'icon': Icons.emoji_events,
    },
    {
      'id': 6,
      'question': 'What skills will I gain in Data Science and AI training?',
      'answer':
          'You will develop expertise in data analysis, machine learning, AI models, predictive analytics, and Generative AI applications.',
      'icon': Icons.headset_mic,
    },
    {
      'id': 7,
      'question': 'What does the Full Stack and Web Development program cover?',
      'answer':
          'It covers front-end technologies, back-end development, databases, APIs, Laravel, WordPress, and complete web application development.',
      'icon': Icons.check_circle,
    },
    {
      'id': 8,
      'question':
          'What is included in the Cloud Computing and DevOps training?',
      'answer':
          'The program includes cloud platforms, deployment strategies, automation tools, CI/CD pipelines, and infrastructure management.',
      'icon': Icons.laptop,
    },
    {
      'id': 9,
      'question': 'Do you provide Mobile App Development training?',
      'answer':
          'Yes, we offer comprehensive mobile app development training covering UI/UX, app architecture, and deployment processes.',
      'icon': Icons.check_circle,
    },
    {
      'id': 10,
      'question':
          'What will I learn in Cyber Security and Blockchain Development?',
      'answer':
          'You will learn system security principles, threat management, ethical security practices, and blockchain fundamentals and applications.',
      'icon': Icons.book,
    },
    {
      'id': 11,
      'question':
          'What tools are used in Graphic Designing and Adobe Photoshop training?',
      'answer':
          'Students are trained on professional design tools including Adobe Photoshop and other industry-standard creative software.',
      'icon': Icons.all_inclusive,
    },
    {
      'id': 12,
      'question': 'What does Video & Audio Editing training include?',
      'answer':
          'The course covers professional editing techniques, post-production processes, and multimedia content creation.',
      'icon': Icons.group,
    },
    {
      'id': 13,
      'question': 'What is covered in Digital Marketing and SEO training?',
      'answer':
          'The program includes social media marketing, paid advertising, search engine optimization, keyword research, analytics, and campaign strategy.',
      'icon': Icons.group,
    },
    {
      'id': 14,
      'question': 'Do you offer Social Media Marketing specialization?',
      'answer':
          'Yes, we provide dedicated training in platform strategy, audience targeting, ad campaigns, and performance analysis.',
      'icon': Icons.group,
    },
    {
      'id': 15,
      'question':
          'What does the Business Development and E-Commerce Specialist program focus on?',
      'answer':
          'It focuses on online business growth strategies, sales funnels, digital marketplaces, brand positioning, and revenue optimization.',
      'icon': Icons.group,
    },
    {
      'id': 16,
      'question': 'Are certifications provided after course completion?',
      'answer':
          'Yes, participants receive a professional certificate upon successful completion of the training.',
      'icon': Icons.group,
    },
    {
      'id': 17,
      'question': 'Do you provide career support or job assistance?',
      'answer':
          'We provide career counseling, CV and portfolio development, interview preparation, and freelancing guidance.',
      'icon': Icons.group,
    },
    {
      'id': 18,
      'question': 'Are classes available online and on-campus?',
      'answer':
          'Yes, we offer both online and physical classroom training for flexibility.',
      'icon': Icons.group,
    },
    {
      'id': 19,
      'question': 'How long are the training programs?',
      'answer':
          'Course duration typically ranges from 2 to 6 months depending on the specialization and learning track.',
      'icon': Icons.group,
    },
    {
      'id': 20,
      'question': 'How can I enroll in a course?',
      'answer':
          'You can enroll by contacting our admissions team through our website, phone, or by visiting our campus for consultation and registration.',
      'icon': Icons.group,
    },
  ];

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Could not open link')));
    }
  }

  // ✅ Show contact form dialog — sends via backend API (same as terms_screen.dart)
  void _showContactFormDialog() {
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
                  Icon(Icons.email, color: Color(0xFF3D1A6E)),
                  SizedBox(width: 10),
                  Text(
                    'Contact Us',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3D1A6E),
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
                              color: Color(0xFF3D1A6E), size: 18),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                                color: Color(0xFF3D1A6E), width: 2),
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
                                color: Color(0xFF3D1A6E), size: 18),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                                color: Color(0xFF3D1A6E), width: 2),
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
                  onPressed:
                      isSending ? null : () => Navigator.pop(dialogContext),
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
                                    'program': 'FAQ Inquiry',
                                    'subject':
                                        'FAQ Inquiry from ${nameController.text.trim()}',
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
                    backgroundColor: const Color(0xFF3D1A6E),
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
                  color: Color(0xFF2D1B4E),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Your message has been sent to itechskill6@gmail.com. Our team will get back to you shortly.',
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
                  backgroundColor: const Color(0xFF3D1A6E),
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

  // ✅ Navigate based on resource route
  void _handleResourceTap(Map<String, dynamic> resource) {
    final route = resource['route'] as String;
    switch (route) {
      case '/HelpCenter':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const HelpCenterScreen()),
        );
        break;
      case '/contact':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ContactScreen()),
        );
        break;
      default:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Navigating to ${resource['title']}')),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D1B4E),
        title: const Text('FAQs', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeroSection(),
            _buildFaqAccordionSection(),
            _buildContactSupportSection(),
            _buildAdditionalResourcesSection(),
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2D1B4E), Color(0xFF3D1A6E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.help_outline,
              color: Colors.white,
              size: 40,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Frequently Asked Questions',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Get fast answers to your questions about courses, enrollment, certificates and more.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70, fontSize: 13),
          ),
          const SizedBox(height: 8),
          const Text(
            "Looking for something you can't find? We are always stand by to assist you.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white60, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildFaqAccordionSection() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          const Text(
            'All Frequently Asked Questions',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2D1B4E),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Click on a question to see the answer.',
            style: TextStyle(fontSize: 13, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          ...faqs.asMap().entries.map((entry) {
            final index = entry.key;
            final faq = entry.value;
            final isActive = _activeIndex == index;
            return _buildFaqItem(faq, index, isActive);
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildFaqItem(Map<String, dynamic> faq, int index, bool isActive) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isActive ? const Color(0xFF3D1A6E) : Colors.grey.shade200,
          width: isActive ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () => _toggleFAQ(index),
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF3D1A6E).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      faq['icon'] as IconData,
                      color: const Color(0xFF3D1A6E),
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      faq['question'],
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: isActive
                            ? const Color(0xFF3D1A6E)
                            : const Color(0xFF1A1A1A),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    isActive ? Icons.keyboard_arrow_down : Icons.arrow_forward,
                    color: const Color(0xFF3D1A6E),
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
          if (isActive)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
              decoration: BoxDecoration(
                color: const Color(0xFF3D1A6E).withOpacity(0.03),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(12),
                  bottomRight: Radius.circular(12),
                ),
              ),
              child: Text(
                faq['answer'],
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black87,
                  height: 1.6,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildContactSupportSection() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2D1B4E), Color(0xFF3D1A6E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          const Icon(Icons.help_outline, color: Colors.white, size: 32),
          const SizedBox(height: 10),
          const Text(
            'Still Have Questions?',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Our customer service is happy to assist you with any questions or issues that you have.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),
          const SizedBox(height: 16),
          // ✅ Email card now opens contact form dialog with backend API
          _buildContactCard(
            icon: Icons.email,
            title: 'Email Support',
            subtitle: 'For detailed inquiries and documentation',
            linkText: 'itechskill6@gmail.com',
            onTap: _showContactFormDialog,
            iconColor: const Color(0xFF4A90D9),
          ),
          const SizedBox(height: 10),
          _buildContactCard(
            icon: Icons.chat,
            title: 'WhatsApp Support',
            subtitle: 'Quick answers and instant assistance',
            linkText: '+92 330 9998880',
            onTap: () => _launchUrl('https://wa.me/923309998880'),
            iconColor: const Color(0xFF25D366),
          ),
        ],
      ),
    );
  }

  Widget _buildContactCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String linkText,
    required VoidCallback onTap,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white24),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 20),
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
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white60, fontSize: 11),
                ),
                const SizedBox(height: 4),
                GestureDetector(
                  onTap: onTap,
                  child: Text(
                    linkText,
                    style: const TextStyle(
                      color: Color(0xFF90CAF9),
                      fontSize: 11,
                      decoration: TextDecoration.underline,
                      decorationColor: Color(0xFF90CAF9),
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

  Widget _buildAdditionalResourcesSection() {
    final resources = [
      {
        'icon': Icons.headset_mic,
        'title': 'Help Center',
        'subtitle': 'Detailed guides and troubleshooting articles',
        'link': 'Explore Help Center',
        'route': '/HelpCenter',
      },
      {
        'icon': Icons.school,
        'title': 'Course Catalog',
        'subtitle': 'View all programs and courses that are available',
        'link': 'View Courses',
        'route': '/courses',
      },
      {
        'icon': Icons.card_membership,
        'title': 'Certifications',
        'subtitle': 'Learn about our certification programs',
        'link': 'View Certifications',
        'route': '/certification',
      },
      {
        'icon': Icons.email,
        'title': 'Contact Form',
        'subtitle':
            'If you have any in-depth questions, send them to our staff',
        'link': 'Contact Us',
        'route': '/contact',
      },
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Additional Resources',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2D1B4E),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(child: _buildResourceCard(resources[0])),
              const SizedBox(width: 12),
              Expanded(child: _buildResourceCard(resources[1])),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _buildResourceCard(resources[2])),
              const SizedBox(width: 12),
              Expanded(child: _buildResourceCard(resources[3])),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildResourceCard(Map<String, dynamic> resource) {
    return GestureDetector(
      onTap: () => _handleResourceTap(resource),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF3D1A6E).withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                resource['icon'] as IconData,
                color: const Color(0xFF3D1A6E),
                size: 22,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              resource['title'] as String,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
                color: Color(0xFF1A1A1A),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              resource['subtitle'] as String,
              style: TextStyle(fontSize: 11, color: Colors.grey[600]),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Flexible(
                  child: Text(
                    resource['link'] as String,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF3D1A6E),
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(
                  Icons.arrow_forward,
                  size: 11,
                  color: Color(0xFF3D1A6E),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      color: const Color(0xFF2D1B4E),
      child: Column(
        children: [
          const Text(
            'iTechSkill',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Empowering learners with industry-ready skills.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white60, fontSize: 13),
          ),
          const SizedBox(height: 16),
          const Divider(color: Colors.white24),
          const SizedBox(height: 12),
          const Text(
            '© 2026 iTechSkill. All rights reserved.',
            style: TextStyle(color: Colors.white38, fontSize: 12),
          ),
        ],
      ),
    );
  }
}