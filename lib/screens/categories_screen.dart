// lib/screens/categories_screen.dart

import 'package:flutter/material.dart';
import 'package:itechskill_app/screens/browser_screen.dart';

// ══════════════════════════════════════════════════════════════════════════════
// THEME CONSTANTS (matching guest_screen.dart)
// ══════════════════════════════════════════════════════════════════════════════

const _cPurple = Color(0xFF22013A);
const _cDarkPurple = Color(0xFF2D1B4E);
const _cGold = Color(0xFF8E5203);
const _cYellow = Color(0xFFF9F493);
const _cGrey = Color(0xFF6A6F73);
const _cWhite = Colors.white;

// ══════════════════════════════════════════════════════════════════════════════
// DATA MODELS
// ══════════════════════════════════════════════════════════════════════════════

class _PathItem {
  final String title, description, tag;
  final IconData icon;
  final Color color;
  const _PathItem({
    required this.title,
    required this.description,
    required this.tag,
    required this.icon,
    required this.color,
  });
}

const _pathItems = [
  _PathItem(
    title: 'Beginner',
    description: 'Begin from the basics with no experience needed',
    tag: 'Foundational courses with step-by-step guidance',
    icon: Icons.rocket_launch_outlined,
    color: _cPurple,
  ),
  _PathItem(
    title: 'Career Changer',
    description: 'Career transition from another industry to tech',
    tag: 'Bootcamps for rapid career changes',
    icon: Icons.people_outline,
    color: _cGold,
  ),
  _PathItem(
    title: 'Professional',
    description: 'Advance your existing tech career',
    tag: 'Advanced specializations and certifications',
    icon: Icons.work_outline,
    color: _cPurple,
  ),
  _PathItem(
    title: 'Entrepreneur',
    description: 'Become a solopreneur or freelancer',
    tag: 'Business + tech combo programs',
    icon: Icons.trending_up,
    color: _cGold,
  ),
];

class _CategoryItem {
  final String title, courseCount, description;
  final IconData icon;
  final Color color;
  final List<_SubItem> includes;
  const _CategoryItem({
    required this.title,
    required this.courseCount,
    required this.description,
    required this.icon,
    required this.color,
    required this.includes,
  });
}

class _SubItem {
  final String name, sub;
  const _SubItem(this.name, this.sub);
}

const _categoryItems = [
  _CategoryItem(
    title: 'Technology & Data',
    courseCount: '15+ courses',
    description:
        'Learn how to Manipulate data, Predict future, Perform Sentimental analysis and give readers the best data-driven decisions.',
    icon: Icons.computer_outlined,
    color: _cPurple,
    includes: [
      _SubItem('Data Science', 'Advanced analytics, machine learning, and AI applications'),
      _SubItem('Data Analytics', 'Business intelligence, reporting, and decision-making tools'),
      _SubItem('Database Management', 'SQL, NoSQL, and data architecture'),
      _SubItem('Business Intelligence', 'Power BI, Tableau, and data visualization'),
    ],
  ),
  _CategoryItem(
    title: 'Artificial Intelligence',
    courseCount: '8+ courses',
    description:
        'Learn AI, develop intelligent systems, and create a powerful AI tool to change the world.',
    icon: Icons.smart_toy_outlined,
    color: _cGold,
    includes: [
      _SubItem('AI & Machine Learning', 'Neural networks, deep learning, and AI models'),
      _SubItem('Generative AI', 'ChatGPT, DALL-E, and creative AI applications'),
      _SubItem('Computer Vision', 'Image recognition and processing'),
      _SubItem('Natural Language Processing', 'Chatbots and language models'),
    ],
  ),
  _CategoryItem(
    title: 'Web & Development',
    courseCount: '12+ courses',
    description:
        'Create, design and manage websites and mobile applications with or without coding experience.',
    icon: Icons.code_outlined,
    color: _cPurple,
    includes: [
      _SubItem('WordPress Development', 'No-code website building and management'),
      _SubItem('Full Stack Development', 'Frontend and backend web development'),
      _SubItem('Mobile App Development', 'iOS and Android app creation'),
      _SubItem('Cloud Computing', 'AWS, Azure, and Google Cloud'),
    ],
  ),
  _CategoryItem(
    title: 'Digital Marketing',
    courseCount: '9+ courses',
    description:
        'Master the art of online marketing, SEO, social media and paid advertising to grow any business.',
    icon: Icons.campaign_outlined,
    color: _cGold,
    includes: [
      _SubItem('SEO Optimization', 'On-page, off-page, and technical SEO'),
      _SubItem('Social Media Marketing', 'Facebook, Instagram, LinkedIn strategies'),
      _SubItem('Google Ads', 'PPC campaigns and ad management'),
      _SubItem('Email Marketing', 'Automation and conversion strategies'),
    ],
  ),
  _CategoryItem(
    title: 'Design & Creativity',
    courseCount: '7+ courses',
    description:
        'Develop your visual eye and design skills — from graphic design to UI/UX and video editing.',
    icon: Icons.brush_outlined,
    color: _cPurple,
    includes: [
      _SubItem('Graphic Design', 'Photoshop, Illustrator, and Canva'),
      _SubItem('UI/UX Design', 'Figma and user experience principles'),
      _SubItem('Video Editing', 'Premiere Pro and After Effects'),
      _SubItem('3D & Animation', 'Blender and motion graphics'),
    ],
  ),
  _CategoryItem(
    title: 'IT Certifications',
    courseCount: '8+ certifications',
    description:
        'Get globally recognized certifications in cloud, networking, cybersecurity, and project management.',
    icon: Icons.card_membership_outlined,
    color: _cGold,
    includes: [
      _SubItem('Microsoft Azure', 'Cloud, Networking, Cybersecurity'),
      _SubItem('Amazon AWS', 'Cloud, AI, Coding, Networking'),
      _SubItem('PMI / PMP', 'Project & Program Management'),
      _SubItem('Cisco CCNA', 'Networking and infrastructure'),
    ],
  ),
];

// ══════════════════════════════════════════════════════════════════════════════
// CATEGORIES SCREEN
// ══════════════════════════════════════════════════════════════════════════════

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _cWhite,
      appBar: AppBar(
        backgroundColor: _cDarkPurple,
        title: const Text(
          'Categories',
          style: TextStyle(color: _cWhite, fontWeight: FontWeight.w700),
        ),
        iconTheme: const IconThemeData(color: _cWhite),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: const [
            _HeroBanner(),
            _FindYourPathSection(),
            _BrowseAllSection(),
            SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// HERO BANNER
// ══════════════════════════════════════════════════════════════════════════════

class _HeroBanner extends StatelessWidget {
  const _HeroBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 32, 20, 32),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2A043B), Color(0xFF4A0870), Color(0xFF868528)],
          stops: [0.0, 0.5, 1.0],
        ),
      ),
      child: Column(
        children: [
          const Text(
            'Explore Course Categories',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w800,
              color: _cWhite,
              fontStyle: FontStyle.italic,
              height: 1.25,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Choose Your Path to Success',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: _cYellow,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "Not sure where to start? Easily discover the right skill for any role you're interested based on your career goals.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: _cWhite.withOpacity(0.85),
              height: 1.55,
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// FIND YOUR PERFECT CATEGORY
// ══════════════════════════════════════════════════════════════════════════════

class _FindYourPathSection extends StatelessWidget {
  const _FindYourPathSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 22, 14, 8),
      child: Column(
        children: [
          const Text(
            'Find Your Perfect Category',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1C1D1F),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Whatever your background, there\'s a way to learn more and learning faster. Explore categories and enroll today.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: _cGrey, height: 1.5),
          ),
          const SizedBox(height: 14),
          // Row 1: Beginner + Career Changer
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _PathCard(item: _pathItems[0])),
                const SizedBox(width: 10),
                Expanded(child: _PathCard(item: _pathItems[1])),
              ],
            ),
          ),
          const SizedBox(height: 10),
          // Row 2: Professional + Entrepreneur
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _PathCard(item: _pathItems[2])),
                const SizedBox(width: 10),
                Expanded(child: _PathCard(item: _pathItems[3])),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// PATH CARD
// ══════════════════════════════════════════════════════════════════════════════

class _PathCard extends StatelessWidget {
  final _PathItem item;
  const _PathCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _cWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE8E8E8)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: item.color,
              child: Icon(item.icon, color: _cWhite, size: 22),
            ),
            const SizedBox(height: 8),
            Text(
              item.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 13,
                color: Color(0xFF1C1D1F),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              item.description,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 10.5,
                color: _cGrey,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              item.tag,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: item.color,
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// BROWSE ALL CATEGORIES
// ══════════════════════════════════════════════════════════════════════════════

class _BrowseAllSection extends StatelessWidget {
  const _BrowseAllSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 22, 14, 8),
      child: Column(
        children: [
          const Text(
            'Browse All Categories',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1C1D1F),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'All things are based on practical knowledge and creation of an employment opportunity.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: _cGrey, height: 1.5),
          ),
          const SizedBox(height: 14),
          ...List.generate(
            _categoryItems.length,
            (i) => _CategoryCard(item: _categoryItems[i]),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// CATEGORY CARD
// ══════════════════════════════════════════════════════════════════════════════

class _CategoryCard extends StatelessWidget {
  final _CategoryItem item;
  const _CategoryCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: _cWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E2E2)),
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
          // ── Header ──
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: item.color,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(12)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(item.icon, color: _cWhite, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: _cWhite,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        item.courseCount,
                        style: TextStyle(
                          color: _cWhite.withOpacity(0.8),
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // ── Body ──
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.description,
                  style: const TextStyle(
                      fontSize: 12, color: _cGrey, height: 1.55),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Includes:',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1C1D1F),
                  ),
                ),
                const SizedBox(height: 8),
                ...item.includes.map(
                  (s) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 5,
                          height: 5,
                          margin: const EdgeInsets.only(top: 5, right: 8),
                          decoration: BoxDecoration(
                            color: item.color,
                            shape: BoxShape.circle,
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                s.name,
                                softWrap: true,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF1C1D1F),
                                ),
                              ),
                              Text(
                                s.sub,
                                softWrap: true,
                                style: const TextStyle(
                                    fontSize: 10,
                                    color: _cGrey,
                                    height: 1.4),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            BrowseScreen(initialCategory: item.title),
                      ),
                    );
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 8),
                    decoration: BoxDecoration(
                      color: item.color,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '→  View ${item.title} Courses',
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: const TextStyle(
                        color: _cWhite,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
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
}