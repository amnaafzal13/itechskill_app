import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../screens/courses_screen.dart';  // ← ADD THIS IMPORT

class AboutUsScreen extends StatefulWidget {
  const AboutUsScreen({super.key});

  @override
  State<AboutUsScreen> createState() => _AboutUsScreenState();
}

class _AboutUsScreenState extends State<AboutUsScreen> {
  final List<Map<String, dynamic>> courses = [
    {
      "id": 1,
      "title": "Data Science",
      "description": "Master Python, machine learning, and data visualization to analyze complex data effectively, particularly useful in banking, finance, and e-commerce sectors.",
      "icon": Icons.show_chart,
    },
    {
      "id": 2,
      "title": "Data Analytics",
      "description": "Learn SQL, Excel, and Tableau skills to transform raw data into actionable insights, ideal for industries like telecom, startups, and enterprises.",
      "icon": Icons.analytics,
    },
    {
      "id": 3,
      "title": "Artificial Intelligence (AI)",
      "description": "Develop Neural Networks, Chatbots, and advanced AI solutions to future-proof your career in automation and innovation.",
      "icon": Icons.smart_toy,
    },
    {
      "id": 4,
      "title": "WordPress Development",
      "description": "Create professional websites, portfolios, and e-commerce platforms without the need for coding skills.",
      "icon": Icons.web,
    },
    {
      "id": 5,
      "title": "Digital Marketing",
      "description": "Receive comprehensive training in digital marketing, covering Google Ads, social media strategies, email campaigns, and analytics.",
      "icon": Icons.campaign,
    },
    {
      "id": 6,
      "title": "Advanced SEO",
      "description": "Explore techniques to improve website ranking on Google through keyword research, on-page optimization, technical SEO, and effective link building practices.",
      "icon": Icons.search,
    },
    {
      "id": 7,
      "title": "Graphic Designing",
      "description": "Master Adobe Photoshop, Illustrator, and Figma tools for creating logos, UI/UX designs, and branding projects.",
      "icon": Icons.brush,
    },
  ];

  final List<Map<String, dynamic>> testimonials = [
    {
      "id": 1,
      "text": "iTechSkill empowered me to transition into Digital Marketing. The focus on practical projects and mentor support truly made a difference.",
      "name": "Ayesha K.",
      "location": "Karachi"
    },
    {
      "id": 2,
      "text": "The Artificial Intelligence course provided by iTechSkill is practical and easy to grasp. It lays a strong foundation in imparting real-world skills to beginners.",
      "name": "Ahmed R.",
      "location": "Lahore"
    }
  ];

  final List<Map<String, dynamic>> differences = [
    {
      "id": 1,
      "title": "Hands-On Learning Approach",
      "description": "Each course incorporates live projects, real case studies, and practical assignments mirroring actual workplace scenarios.",
      "icon": Icons.computer,
    },
    {
      "id": 2,
      "title": "Expert Guidance",
      "description": "Learn from industry professionals well-versed in AI, Data Science, SEO, Digital Marketing, and Web Development.",
      "icon": Icons.people,
    },
    {
      "id": 3,
      "title": "Flexible Online Learning",
      "description": "Study at your own pace through video recordings and unlimited access to updated course materials.",
      "icon": Icons.public,
    },
    {
      "id": 4,
      "title": "Round-the-Clock Student Support",
      "description": "A dedicated team is available to assist with technical issues, offer learning guidance, and provide career advice.",
      "icon": Icons.handshake,
    },
    {
      "id": 5,
      "title": "Career-Oriented Certifications",
      "description": "Earn certifications that enhance your CV and LinkedIn profile, beneficial for job applications and freelance opportunities.",
      "icon": Icons.verified,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D1B4E),
        title: const Text(
          'About iTechSkill',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Section
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF2a043b), Color(0xFF868528)],
                ),
              ),
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
              child: Column(
                children: [
                  const Text(
                    'About iTechSkill',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Learn Skills That Transform Careers',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'At iTechSkill, we believe education should go beyond teaching concepts or issuing certificates. Education should unlock opportunities, boost self-assurance, and change lives. Everything we do is guided by this principle.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.95),
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            // Intro Section
            Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFFf8e9f2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    'We have a clear yet powerful mission to equip beginners, students, freelancers, and professionals with practical, job-ready tech skills that pave the way for real careers, sustainable income, and long-term growth. Whether you aim to delve into Data Science online, explore cutting-edge AI technologies, craft professional websites using WordPress, or gain certification in Digital Marketing, iTechSkill supports you in accomplishing these goals step by step.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[800],
                      height: 1.6,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Whether you want to study Data Science online, explore the latest AI technologies, create professional websites with WordPress, or get certified in Digital Marketing, iTechSkill helps you achieve it - step by step.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[800],
                      height: 1.6,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            // Mission Section
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    'Our Mission',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF22013a),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'In today\'s rapidly evolving tech landscape, conventional education often falls short. iTechSkill acts as a bridge between theoretical knowledge and industry requirements, offering:',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  // Mission Features
                  _buildMissionFeature(Icons.check_circle, 'Hands-on training through real-world projects'),
                  _buildMissionFeature(Icons.check_circle, 'Practical assignments to nurture confidence'),
                  _buildMissionFeature(Icons.check_circle, 'Expert guidance from industry professionals'),
                  const SizedBox(height: 24),
                  // Focus Section
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF22013a).withOpacity(0.05),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'Our Core Focus Includes:',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF22013a),
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildFocusPoint('Practical, industry-relevant skills sought by employers'),
                        _buildFocusPoint('Cost-effective, flexible learning options for students and working professionals'),
                        _buildFocusPoint('Emphasis on tangible career outcomes over theoretical knowledge'),
                        _buildFocusPoint('Tailored international opportunities for Pakistan\'s job market'),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Our Story Section
            Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [const Color(0xFFf8f9ff), const Color(0xFFf0f2ff)],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const Text(
                    'Our Story',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF22013a),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'iTechSkill was established to make top-tier technology education accessible, practical, and affordable for students in Pakistan and beyond. Recognizing the growing demand for skilled professionals in areas like Data Analytics, Artificial Intelligence, Digital Marketing, SEO, and Web Development, we noticed a gap in structured education focusing on practical competencies rather than outdated theory.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[800],
                      height: 1.6,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Consequently, iTechSkill was founded to address this need by providing an educational platform understanding the modern requirements of employers, startups, and clients.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[800],
                      height: 1.6,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'We prioritize action, creation, analysis, and problem-solving to equip individuals for today\'s dynamic world.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[800],
                      height: 1.6,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  // Who We Support
                  const Text(
                    'Who We Support:',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF22013a),
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildSupportCard(Icons.school, 'Novices in Tech', 'Starting their tech journey'),
                  const SizedBox(height: 12),
                  _buildSupportCard(Icons.people, 'Freelancers', 'Building independent careers'),
                  const SizedBox(height: 12),
                  _buildSupportCard(Icons.verified, 'Professionals', 'Enhancing their skill set'),
                  const SizedBox(height: 12),
                  _buildSupportCard(Icons.computer, 'Career Switchers', 'Transitioning into the Tech Industry with iTechSkill'),
                ],
              ),
            ),

            // What Makes Us Different
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                children: [
                  const Text(
                    'Key Features of iTechSkill',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF22013a),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  ...differences.map((diff) => _buildDifferenceCard(diff)),
                ],
              ),
            ),

            // Flagship Courses
            Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFFf8f9ff),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const Text(
                    'Acquire Job-Ready Skills',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF22013a),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'iTechSkill offers meticulously designed programs that prepare learners for career opportunities in Pakistan and beyond.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  ...courses.map((course) => _buildCourseCard(course)),
                ],
              ),
            ),

            // Testimonials
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                children: [
                  const Text(
                    'What Our Students Say',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF22013a),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  ...testimonials.map((testimonial) => _buildTestimonialCard(testimonial)),
                ],
              ),
            ),

            // Vision for the Future
            Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF2a043b), Color(0xFF868528)],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const Text(
                    'Our Future Vision',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Our goal is to become a leading global edtech platform, equipping thousands of learners with essential digital skills for the future.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.95),
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'We are continuously growing by:',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFf9f493),
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildVisionListItem('Implementing advanced AI programs'),
                        _buildVisionListItem('Offering enterprise and corporate training'),
                        _buildVisionListItem('Providing international certifications'),
                        _buildVisionListItem('Strengthening industry partnerships'),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // CTA Section
            Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: const Color(0xFFf8f9ff),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const Text(
                    'Begin Your Educational Journey Today',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF22013a),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'When you are prepared to acquire valuable skills and long-lasting opportunities, iTechSkill is here to assist you in obtaining top-tier education.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // Navigate to Courses Screen
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CoursesScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFf9f493),
                        foregroundColor: const Color(0xFF22013a),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'Explore Our Courses',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildMissionFeature(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFFf9f493), size: 18),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFocusPoint(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '●',
            style: TextStyle(
              color: Color(0xFF8e5203),
              fontSize: 16,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[700],
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSupportCard(IconData icon, String title, String description) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, size: 40, color: const Color(0xFF22013a)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF22013a),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDifferenceCard(Map<String, dynamic> diff) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: Colors.transparent),
      ),
      child: Row(
        children: [
          Icon(diff["icon"] as IconData, size: 32, color: const Color(0xFF22013a)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  diff["title"] as String,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF22013a),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  diff["description"] as String,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[600],
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCourseCard(Map<String, dynamic> course) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(course["icon"] as IconData, size: 32, color: const Color(0xFF22013a)),
          const SizedBox(height: 12),
          Text(
            course["title"] as String,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF22013a),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            course["description"] as String,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey[600],
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTestimonialCard(Map<String, dynamic> testimonial) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border(left: BorderSide(color: const Color(0xFF22013a), width: 5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '"${testimonial["text"]}"',
            style: TextStyle(
              fontSize: 14,
              fontStyle: FontStyle.italic,
              color: Colors.grey[800],
              height: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '- ${testimonial["name"]}, ${testimonial["location"]}',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Color(0xFF22013a),
            ),
            textAlign: TextAlign.right,
          ),
        ],
      ),
    );
  }

  Widget _buildVisionListItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 13,
            color: Colors.white,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}