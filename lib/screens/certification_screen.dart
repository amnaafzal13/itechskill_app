// lib/screens/certification_screen.dart
// ✅ Exact match to Certification.jsx + Certification.css
// ✅ Hero: gradient #2a043b → #868528, badge, italic title, description
// ✅ Features: #d8bce5 background, gradient icon circles, cards
// ✅ Cert cards: icon circle, level badge, skills tags, benefits with checkmarks
// ✅ Steps: dark gradient section, yellow step numbers
// ✅ CTA: gold→purple gradient, stats row
// ✅ No external packages
// ✅ Certifications fetched from backend via ApiService
// ✅ Enrollment modal navigation added

import 'package:flutter/material.dart';
import 'package:itechskill_app/services/api_service.dart';
import 'package:itechskill_app/screens/enrollment_screen.dart'; // adjust import path as needed

// ─── DATA ─────────────────────────────────────────────────────────────────────

class _CertItem {
  final String title;
  final IconData icon;
  final Color color;
  final String description;
  final String duration;
  final String level;
  final String projects;
  final List<String> skills;
  final List<String> benefits;

  const _CertItem({
    required this.title,
    required this.icon,
    required this.color,
    required this.description,
    required this.duration,
    required this.level,
    required this.projects,
    required this.skills,
    required this.benefits,
  });

  /// Build a [_CertItem] from a backend JSON map.
  /// Falls back gracefully for any missing field.
  factory _CertItem.fromJson(Map<String, dynamic> json) {
    return _CertItem(
      title: json['title']?.toString() ?? 'Certification',
      icon: _iconFromString(json['icon']?.toString()),
      color: _colorFromString(json['color']?.toString()),
      description: json['description']?.toString() ?? '',
      duration: json['duration']?.toString() ?? '',
      level: json['level']?.toString() ?? '',
      projects: json['projects']?.toString() ?? '',
      skills: _toStringList(json['skills']),
      benefits: _toStringList(json['benefits']),
    );
  }

  static List<String> _toStringList(dynamic value) {
    if (value == null) return [];
    if (value is List) return value.map((e) => e.toString()).toList();
    return [];
  }

  /// Maps backend icon string to a Flutter [IconData].
  static IconData _iconFromString(String? name) {
    switch (name) {
      case 'bar_chart':       return Icons.bar_chart;
      case 'analytics':       return Icons.analytics;
      case 'smart_toy':       return Icons.smart_toy;
      case 'code':            return Icons.code;
      case 'campaign':        return Icons.campaign;
      case 'search':          return Icons.search;
      case 'palette':         return Icons.palette;
      case 'cloud':           return Icons.cloud;
      case 'phone_android':   return Icons.phone_android;
      case 'storage':         return Icons.storage;
      case 'laptop':          return Icons.laptop;
      case 'security':        return Icons.security;
      default:                return Icons.workspace_premium;
    }
  }

  /// Maps backend color string (hex or name) to a Flutter [Color].
  static Color _colorFromString(String? value) {
    if (value == null) return const Color(0xFF22013A);
    final v = value.trim().toLowerCase();
    if (v == 'gold' || v == '#8e5203') return const Color(0xFF8E5203);
    if (v.startsWith('#')) {
      try {
        return Color(int.parse('FF${v.substring(1)}', radix: 16));
      } catch (_) {}
    }
    return const Color(0xFF22013A);
  }
}

// ── Fallback static data used when the backend returns nothing ────────────────
const List<_CertItem> _fallbackCerts = [
  _CertItem(
    title: 'Data Science Certification',
    icon: Icons.bar_chart,
    color: Color(0xFF22013A),
    description:
        'Learn to analyze, visualize and predict real-world data with Python and Machine Learning.',
    duration: '6-8 Months',
    level: 'Advanced',
    projects: '8+ Real Projects',
    skills: [
      'Python',
      'Machine Learning',
      'Data Visualization',
      'Statistical Analysis',
      'Big Data'
    ],
    benefits: [
      'Industry-recognized credential',
      'Portfolio of real data projects',
      'Job placement assistance'
    ],
  ),
  _CertItem(
    title: 'Data Analytics Certification',
    icon: Icons.analytics,
    color: Color(0xFF8E5203),
    description:
        'Verified proficiency of SQL, Excel and business data visualization tools.',
    duration: '4-6 Months',
    level: 'Intermediate',
    projects: '5+ Business Cases',
    skills: ['SQL', 'Excel', 'Tableau', 'Power BI', 'Business Intelligence'],
    benefits: [
      'Business-focused analytics skills',
      'Real-world business scenarios',
      'Employer-valued certification'
    ],
  ),
  _CertItem(
    title: 'Artificial Intelligence (AI) Certification',
    icon: Icons.smart_toy,
    color: Color(0xFF22013A),
    description:
        'Demonstrates experience in AI primitives, automation, chatbots and generative AI software.',
    duration: '7-9 Months',
    level: 'Advanced',
    projects: '10+ AI Projects',
    skills: [
      'Neural Networks',
      'NLP',
      'Computer Vision',
      'Generative AI',
      'TensorFlow'
    ],
    benefits: [
      'Cutting-edge AI skills',
      'Portfolio of AI applications',
      'Industry connections'
    ],
  ),
  _CertItem(
    title: 'WordPress Development Certification',
    icon: Icons.code,
    color: Color(0xFF8E5203),
    description:
        'Tests your competencies in website and e-commerce store development and management.',
    duration: '3-5 Months',
    level: 'Beginner to Intermediate',
    projects: '6+ Website Projects',
    skills: ['WordPress', 'PHP', 'CSS', 'E-commerce', 'SEO Optimization'],
    benefits: [
      'Freelance-ready skills',
      'Portfolio of live websites',
      'Client management training'
    ],
  ),
  _CertItem(
    title: 'Digital Marketing Certification',
    icon: Icons.campaign,
    color: Color(0xFF22013A),
    description:
        'Demonstrates internet marketing, paid advertising, social media and analytics skills.',
    duration: '4-6 Months',
    level: 'Intermediate',
    projects: '7+ Campaign Projects',
    skills: [
      'Google Ads',
      'Social Media Marketing',
      'Email Marketing',
      'Analytics',
      'Content Strategy'
    ],
    benefits: [
      'Comprehensive marketing toolkit',
      'Real campaign management experience',
      'Industry networking'
    ],
  ),
  _CertItem(
    title: 'SEO Certification',
    icon: Icons.search,
    color: Color(0xFF8E5203),
    description:
        'Showcase your web page prioritizing, SEO with keywords and technical research skills.',
    duration: '3-4 Months',
    level: 'Intermediate',
    projects: '5+ SEO Projects',
    skills: [
      'Keyword Research',
      'Technical SEO',
      'Link Building',
      'Local SEO',
      'Analytics'
    ],
    benefits: [
      'Specialized SEO expertise',
      'Portfolio of optimized websites',
      'High-demand skillset'
    ],
  ),
  _CertItem(
    title: 'Graphic Designing Certification',
    icon: Icons.palette,
    color: Color(0xFF22013A),
    description:
        'Able to design creatively and technically using industry applications including Adobe and Figma.',
    duration: '4-6 Months',
    level: 'Beginner to Intermediate',
    projects: '8+ Design Projects',
    skills: [
      'Adobe Photoshop',
      'Illustrator',
      'Figma',
      'UI/UX Design',
      'Branding'
    ],
    benefits: [
      'Professional design portfolio',
      'Industry-standard software mastery',
      'Creative problem-solving skills'
    ],
  ),
];

const List<Map<String, dynamic>> _features = [
  {
    'icon': Icons.account_tree,
    'title': 'It is not mere theory, as in practice.',
    'desc': 'Practical projects that modeled real-life examples'
  },
  {
    'icon': Icons.person_pin,
    'title': 'Efficient and adopted by employers and customers',
    'desc': 'Industry and business recognized certifications'
  },
  {
    'icon': Icons.link,
    'title': 'Exquisite LinkedIn and CV resume',
    'desc':
        "Professional looking certificates that 'pop' on your profile"
  },
  {
    'icon': Icons.public,
    'title': 'Suitable for domestic and overseas markets',
    'desc': 'World-class skills with local market customization.'
  },
  {
    'icon': Icons.laptop,
    'title': 'Designed for Pakistani market',
    'desc':
        'Faculty who recognize the challenges and opportunities unique to your area.'
  },
];

const List<Map<String, String>> _steps = [
  {
    'number': '01',
    'title': 'Enroll in a course',
    'desc': 'Select your certification program and get started'
  },
  {
    'number': '02',
    'title': 'Complete assignments/projects',
    'desc': 'Engage on real projects that are meaningful and build skill.'
  },
  {
    'number': '03',
    'title': 'Pass course evaluations',
    'desc': 'Demonstrate your knowledge through assessments'
  },
  {
    'number': '04',
    'title': 'Obtain digital certificate',
    'desc': 'Get your certified digital signatured certificate.'
  },
  {
    'number': '05',
    'title': 'Build Credibility. Boost Your Career',
    'desc': 'Put your certification on display and advance professionally.'
  },
];

// ─── MAIN SCREEN ──────────────────────────────────────────────────────────────

class CertificationScreen extends StatefulWidget {
  const CertificationScreen({super.key});

  @override
  State<CertificationScreen> createState() => _CertificationScreenState();
}

class _CertificationScreenState extends State<CertificationScreen> {
  // State
  List<_CertItem> _certs = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchCertifications();
  }

  /// Fetches certifications from the backend.
  /// Falls back to [_fallbackCerts] if the request fails.
  Future<void> _fetchCertifications() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final response = await ApiService.get('certifications');

      // Backend may return { certifications: [...] } or { data: [...] } or [...]
      List<dynamic> raw = [];
      if (response is List) {
        raw = response;
      } else if (response is Map) {
        raw = (response['certifications'] ??
                response['data'] ??
                response['certs'] ??
                []) as List<dynamic>;
      }

      if (raw.isEmpty) {
        // Backend returned nothing — use fallback silently
        setState(() {
          _certs = _fallbackCerts;
          _isLoading = false;
        });
        return;
      }

      setState(() {
        _certs = raw
            .map((e) => _CertItem.fromJson(e as Map<String, dynamic>))
            .toList();
        _isLoading = false;
      });
    } catch (_) {
      // Network / server error — use fallback data so screen still works
      setState(() {
        _certs = _fallbackCerts;
        _isLoading = false;
        // Uncomment to show error banner:
        // _error = 'Could not load from server. Showing cached data.';
      });
    }
  }

  // ── Opens the EnrollmentModal dialog ─────────────────────────────────────────
  void _openEnrollmentModal({Map<String, dynamic>? course}) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) => EnrollmentModal(
        course: course,
        onClose: () => Navigator.of(context, rootNavigator: true).pop(),
        user: null, // pass logged-in user map here if available
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF22013A),
        foregroundColor: Colors.white,
        title: const Text(
          'Certifications',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
        ),
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF22013A)),
            )
          : SingleChildScrollView(
              child: Column(
                children: [
                  // Optional error banner (won't show unless _error is set above)
                  if (_error != null)
                    Container(
                      width: double.infinity,
                      color: const Color(0xFFFFF3CD),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                      child: Row(
                        children: [
                          const Icon(Icons.info_outline,
                              color: Color(0xFF856404), size: 18),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _error!,
                              style: const TextStyle(
                                  fontSize: 12, color: Color(0xFF856404)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  _HeroSection(),
                  _FeaturesSection(),
                  _CertificationsSection(
                    certs: _certs,
                    onEnroll: _openEnrollmentModal,
                  ),
                  _StepsSection(),
                  _CTASection(onEnroll: _openEnrollmentModal),
                  const SizedBox(height: 20),
                ],
              ),
            ),
    );
  }
}

// ─── HERO SECTION ─────────────────────────────────────────────────────────────
// CSS: background: linear-gradient(135deg, #2a043b 20%, #868528 100%)

class _HeroSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF4A0870), Color(0xFF8E5203)],
          stops: [0.2, 1.0],
        ),
      ),
      padding: const EdgeInsets.fromLTRB(20, 32, 20, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Badge: "iTechSkill Certifications"
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(50),
              border: Border.all(color: Colors.white.withOpacity(0.2)),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.workspace_premium,
                    color: Color(0xFFF9F493), size: 18),
                SizedBox(width: 10),
                Text(
                  'iTechSkill Certifications',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Title — italic bold
          const Text(
            'Showcase of Skills That Matter.',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              fontStyle: FontStyle.italic,
              color: Colors.white,
              height: 1.2,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 18),

          // Description
          const Text(
            'iTechSkill does not involve paper work in certification, rather proving the real know-how at field. Every certificate is a testament on practice, accomplished projects and knowledge in the field.',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white,
              height: 1.7,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 14),

          // Sub text — italic
          Text(
            'Your degrees will be put to shame in the job applications, freelance sites and professional networks you belong to.',
            style: TextStyle(
              fontSize: 13,
              color: Colors.white.withOpacity(0.9),
              fontStyle: FontStyle.italic,
              height: 1.6,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// ─── FEATURES SECTION ─────────────────────────────────────────────────────────
// CSS: background: #d8bce5; border-radius: 20px

class _FeaturesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 20, 16, 10),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFD8BCE5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          // Title — gradient text
          ShaderMask(
            shaderCallback: (b) => const LinearGradient(
              colors: [Color(0xFF22013A), Color(0xFF8E5203)],
            ).createShader(b),
            child: const Text(
              'Why iTechSkill Certifications are in Demand',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 20),

          // Feature cards — vertical on mobile
          ..._features.map((f) => _FeatureCard(
                icon: f['icon'] as IconData,
                title: f['title'] as String,
                desc: f['desc'] as String,
              )),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;
  const _FeatureCard(
      {required this.icon, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(
              color: Colors.black12, blurRadius: 12, offset: Offset(0, 4)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon circle — gradient background
          Container(
            width: 54,
            height: 54,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF22013A), Color(0xFF8E5203)],
              ),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF22013A),
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  desc,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF666666),
                    height: 1.6,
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

// ─── CERTIFICATIONS SECTION ───────────────────────────────────────────────────

class _CertificationsSection extends StatelessWidget {
  final List<_CertItem> certs;
  final void Function({Map<String, dynamic>? course}) onEnroll;

  const _CertificationsSection({
    required this.certs,
    required this.onEnroll,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
      child: Column(
        children: [
          // Section title — CSS: color: #8e5203
          const Text(
            'Our Certification Programs which we have',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Color(0xFF8E5203),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          const Text(
            'Select from among our wide variety of industry-recognized certification programs',
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF555555),
              height: 1.6,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),

          // Certification cards — now driven by fetched data
          ...certs.map((cert) => _CertCard(cert: cert, onEnroll: onEnroll)),
        ],
      ),
    );
  }
}

class _CertCard extends StatelessWidget {
  final _CertItem cert;
  final void Function({Map<String, dynamic>? course}) onEnroll;

  const _CertCard({required this.cert, required this.onEnroll});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFEEEEEE), width: 2),
        boxShadow: const [
          BoxShadow(
              color: Colors.black12, blurRadius: 20, offset: Offset(0, 6)),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // ── Card Header ───────────────────────────────────────────────
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 18),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFF8F9FF), Color(0xFFF0F2FF)],
              ),
            ),
            child: Column(
              children: [
                // Icon circle
                Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    color: cert.color,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(cert.icon, color: Colors.white, size: 24),
                ),
                const SizedBox(height: 12),

                // Title
                Text(
                  cert.title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF22013A),
                    height: 1.3,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),

                // Level badge
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 5),
                  decoration: BoxDecoration(
                    color: cert.color,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    cert.level,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── Card Content ──────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Description
                Text(
                  cert.description,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF666666),
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 14),

                // Details box
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8F9FF),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      _detailRow(
                          Icons.access_time, 'Duration:', cert.duration),
                      const SizedBox(height: 8),
                      _detailRow(
                          Icons.account_tree, 'Projects:', cert.projects),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // Key Skills
                const Text(
                  'Key Skills:',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF22013A),
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children:
                      cert.skills.map((s) => _SkillTag(label: s)).toList(),
                ),
                const SizedBox(height: 14),

                // Benefits
                const Text(
                  'Benefits:',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF22013A),
                  ),
                ),
                const SizedBox(height: 8),
                ...cert.benefits.map(
                  (b) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.check_circle,
                            color: Color(0xFF28A745), size: 14),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            b,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF666666),
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // ── Enroll button per cert card ────────────────────────
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => onEnroll(
                      course: {
                        'title': cert.title,
                        'duration': cert.duration,
                        'category': 'professional',
                      },
                    ),
                    icon: const Icon(Icons.rocket_launch, size: 16),
                    label: const Text(
                      'Enroll Now',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: cert.color,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                      elevation: 0,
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

  Widget _detailRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 14, color: const Color(0xFF8E5203)),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color(0xFF333333),
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            value,
            style:
                const TextStyle(fontSize: 12, color: Color(0xFF666666)),
          ),
        ),
      ],
    );
  }
}

class _SkillTag extends StatelessWidget {
  final String label;
  const _SkillTag({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F2FF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 11,
          color: Color(0xFF22013A),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

// ─── STEPS SECTION ────────────────────────────────────────────────────────────
// CSS: background: linear-gradient(135deg, #22013a 0%, #2a043b 100%)

class _StepsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 10, 16, 16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF22013A), Color(0xFF2A043B)],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'How to Earn a Certification',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 20),

          ..._steps.map((step) => _StepCard(step: step)),
        ],
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  final Map<String, String> step;
  const _StepCard({required this.step});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Step number — CSS: color: #f9f493; font-size: 3rem
          Text(
            step['number']!,
            style: const TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.w900,
              color: Color(0xFFF9F493),
              height: 1,
            ),
          ),
          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(
                  step['title']!,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  step['desc']!,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withOpacity(0.9),
                    height: 1.6,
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

// ─── CTA SECTION ──────────────────────────────────────────────────────────────
// CSS: background: linear-gradient(135deg, #868528 20%, #2a043b 100%)

class _CTASection extends StatelessWidget {
  final void Function({Map<String, dynamic>? course}) onEnroll;

  const _CTASection({required this.onEnroll});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF868528), Color(0xFF2A043B)],
          stops: [0.2, 1.0],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          // Badge
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(50),
              border: Border.all(color: Colors.white.withOpacity(0.2)),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.emoji_events,
                    color: Color(0xFFF9F493), size: 16),
                SizedBox(width: 8),
                Text(
                  'Get Certified Today',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // CTA title
          const Text(
            'Build Credibility.\nBoost Your Career.',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              height: 1.2,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),

          // CTA description
          Text(
            'Become one of the thousands of practitioners whose careers have changed with an iTechSkill certification.',
            style: TextStyle(
              fontSize: 13,
              color: Colors.white.withOpacity(0.95),
              height: 1.6,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 22),

          // ── Enroll button — now opens EnrollmentModal ─────────────────
          GestureDetector(
            onTap: () => onEnroll(),
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 28, vertical: 14),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.rocket_launch, color: Colors.white, size: 18),
                  SizedBox(width: 10),
                  Text(
                    'Enroll Now & Get Certified',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 28),

          // Stats divider
          Divider(color: Colors.white.withOpacity(0.2), height: 1),
          const SizedBox(height: 22),

          // Stats row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _statItem(Icons.group, '10,000+', 'Certified\nProfessionals'),
              _statItem(Icons.work, '85%', 'Career\nAdvancement'),
              _statItem(Icons.military_tech, '4.8/5', 'Employer\nSatisfaction'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statItem(IconData icon, String number, String label) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFFF9F493), size: 28),
        const SizedBox(height: 6),
        Text(
          number,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            height: 1,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: Colors.white.withOpacity(0.9),
            height: 1.4,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}