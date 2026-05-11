// import 'package:flutter/material.dart';
// import 'package:itechskill_app/screens/course_detail_screen.dart';

// const _popularSkillsData = [
//   {
//     'title': 'AI',
//     'skills': [
//       {'name': 'ChatGPT', 'learners': '5,462,840 learners', 'slug': 'chatgpt-mastery-course'},
//       {'name': 'Prompt Engineering', 'learners': '3,210,500 learners', 'slug': 'prompt-engineering-essentials'},
//       {'name': 'AI Agents', 'learners': '1,890,320 learners', 'slug': 'ai-agents-development'},
//     ],
//   },
//   {
//     'title': 'Data Science',
//     'skills': [
//       {'name': 'Python', 'learners': '50,176,801 learners', 'slug': 'python-programming'},
//       {'name': 'Machine Learning', 'learners': '12,340,210 learners', 'slug': 'machine-learning-deep-learning'},
//       {'name': 'Data Analysis', 'learners': '7,654,320 learners', 'slug': 'data-analysis-with-python'},
//     ],
//   },
//   {
//     'title': 'Development',
//     'skills': [
//       {'name': 'Web Development', 'learners': '14,475,692 learners', 'slug': 'full-stack-web-development'},
//       {'name': 'Mobile App Dev', 'learners': '8,338,020 learners', 'slug': 'mobile-app-development'},
//       {'name': 'Software Dev', 'learners': '50,176,801 learners', 'slug': 'software-development-bootcamp'},
//     ],
//   },
//   {
//     'title': 'Design',
//     'skills': [
//       {'name': 'Graphic Design', 'learners': '4,687,243 learners', 'slug': 'graphic-design-masterclass'},
//       {'name': 'UX Design', 'learners': '2,150,373 learners', 'slug': 'ux-design-fundamentals'},
//       {'name': 'Video & Audio Editing', 'learners': '3,108,331 learners', 'slug': 'video-audio-editing'},
//     ],
//   },
// ];

// class PopularSkillsSection extends StatelessWidget {
//   const PopularSkillsSection({super.key});

//   void _navigateToCourseDetail(BuildContext context, String slug) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => CourseDetailScreen(slug: slug),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: Colors.white,
//       padding: const EdgeInsets.fromLTRB(20, 28, 20, 28),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Header (unchanged)
//           const Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text('Popular Skills', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1A1035))),
//                     SizedBox(height: 2),
//                     Text('ChatGPT is a top skill', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF1A1035))),
//                     SizedBox(height: 1),
//                     Text('5,462,840 learners', style: TextStyle(fontSize: 11, color: Colors.grey)),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 18),

//           // Categories
//           ..._popularSkillsData.map((category) {
//             final catTitle = category['title'] as String;
//             final skills = category['skills'] as List<dynamic>;

//             return Padding(
//               padding: const EdgeInsets.only(bottom: 20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(catTitle, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF1A1035))),
//                   const SizedBox(height: 6),
//                   ...skills.map((s) {
//                     final skill = s as Map<String, dynamic>;
//                     final name = skill['name'] as String;
//                     final learners = skill['learners'] as String;
//                     final slug = skill['slug'] as String;

//                     return InkWell(
//                       onTap: () => _navigateToCourseDetail(context, slug),
//                       borderRadius: BorderRadius.circular(8),
//                       child: Padding(
//                         padding: const EdgeInsets.symmetric(vertical: 7),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Flexible(
//                               child: Text(
//                                 name,
//                                 style: const TextStyle(
//                                   fontSize: 13,
//                                   fontWeight: FontWeight.w500,
//                                   color: Color(0xFF3D1A6E),
//                                   decoration: TextDecoration.underline,
//                                   decorationColor: Color(0xFF3D1A6E),
//                                 ),
//                                 overflow: TextOverflow.ellipsis,
//                               ),
//                             ),
//                             const SizedBox(width: 8),
//                             Text(learners, style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
//                           ],
//                         ),
//                       ),
//                     );
//                   }),
//                   const Divider(height: 1, color: Color(0xFFEEEEEE)),
//                 ],
//               ),
//             );
//           }),

//           const SizedBox(height: 4),
//           GestureDetector(
//             onTap: () => Navigator.pushNamed(context, '/trainings'),
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//               decoration: BoxDecoration(color: const Color(0xFF1A1035), borderRadius: BorderRadius.circular(8)),
//               child: const Text('Show all trending skills ⤴', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:itechskill_app/screens/course_detail_screen.dart';

// 🔁 Replace these slugs with the actual slugs from your API
const _popularSkillsData = [
  {
    'title': 'AI',
    'skills': [
      {'name': 'ChatGPT', 'learners': '5,462,840 learners', 'slug': 'chatgpt-mastery-course'},
      {'name': 'Prompt Engineering', 'learners': '3,210,500 learners', 'slug': 'prompt-engineering-essentials'},
      {'name': 'AI Agents', 'learners': '1,890,320 learners', 'slug': 'ai-agents-development'},
    ],
  },
  {
    'title': 'Data Science',
    'skills': [
      {'name': 'Python', 'learners': '50,176,801 learners', 'slug': 'python-programming'},
      {'name': 'Machine Learning', 'learners': '12,340,210 learners', 'slug': 'machine-learning-deep-learning'},
      {'name': 'Data Analysis', 'learners': '7,654,320 learners', 'slug': 'data-analysis-with-python'},
    ],
  },
  {
    'title': 'Development',
    'skills': [
      {'name': 'Web Development', 'learners': '14,475,692 learners', 'slug': 'full-stack-web-development'},
      {'name': 'Mobile App Dev', 'learners': '8,338,020 learners', 'slug': 'mobile-app-development'},
      {'name': 'Software Dev', 'learners': '50,176,801 learners', 'slug': 'software-development-bootcamp'},
    ],
  },
  {
    'title': 'Design',
    'skills': [
      {'name': 'Graphic Design', 'learners': '4,687,243 learners', 'slug': 'graphic-design-masterclass'},
      {'name': 'UX Design', 'learners': '2,150,373 learners', 'slug': 'ux-design-fundamentals'},
      // ⚠️ CHANGE THIS SLUG TO A VALID ONE FROM YOUR API
      {'name': 'Video & Audio Editing', 'learners': '3,108,331 learners', 'slug': 'video-audio-editing'},
    ],
  },
];

class PopularSkillsSection extends StatelessWidget {
  const PopularSkillsSection({super.key});

  void _navigateToCourseDetail(BuildContext context, String slug) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => CourseDetailScreen(slug: slug)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Popular Skills', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1A1035))),
                    SizedBox(height: 2),
                    Text('ChatGPT is a top skill', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF1A1035))),
                    SizedBox(height: 1),
                    Text('5,462,840 learners', style: TextStyle(fontSize: 11, color: Colors.grey)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ..._popularSkillsData.map((category) {
            final catTitle = category['title'] as String;
            final skills = category['skills'] as List<dynamic>;
            return Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(catTitle, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF1A1035))),
                  const SizedBox(height: 6),
                  ...skills.map((s) {
                    final skill = s as Map<String, dynamic>;
                    final name = skill['name'] as String;
                    final learners = skill['learners'] as String;
                    final slug = skill['slug'] as String;
                    return InkWell(
                      onTap: () => _navigateToCourseDetail(context, slug),
                      borderRadius: BorderRadius.circular(8),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 7),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Text(
                                name,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF3D1A6E),
                                  decoration: TextDecoration.underline,
                                  decorationColor: Color(0xFF3D1A6E),
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(learners, style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
                          ],
                        ),
                      ),
                    );
                  }),
                  const Divider(height: 1, color: Color(0xFFEEEEEE)),
                ],
              ),
            );
          }),
          const SizedBox(height: 4),
          GestureDetector(
            onTap: () => Navigator.pushNamed(context, '/trainings'),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(color: const Color(0xFF1A1035), borderRadius: BorderRadius.circular(8)),
              child: const Text('Show all trending skills ⤴', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}