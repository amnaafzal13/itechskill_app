// lib/screens/diplomas_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:itechskill_app/services/api_service.dart';
import 'package:itechskill_app/screens/enrollment_screen.dart'; // adjust path as needed

// ─── DIPLOMA MODEL ─────────────────────────────────────────────────────────

class Diploma {
  final String id;
  final String title;
  final String shortTitle;
  final String category;
  final String description;
  final String duration;
  final String level;
  final double price;
  final List<String> learningOutcomes;
  final String slug;

  Diploma({
    required this.id,
    required this.title,
    required this.shortTitle,
    required this.category,
    required this.description,
    required this.duration,
    required this.level,
    required this.price,
    required this.learningOutcomes,
    required this.slug,
  });

  bool get isFree => price == 0;

  factory Diploma.fromJson(Map<String, dynamic> j) {
    final outcomes = <String>[];
    if (j['learningOutcomes'] is List) {
      for (final o in j['learningOutcomes'] as List) {
        outcomes.add(o.toString());
      }
    }
    return Diploma(
      id: (j['_id'] ?? j['id'] ?? '').toString(),
      title: (j['title'] ?? '').toString(),
      shortTitle: (j['shortTitle'] ?? j['category'] ?? 'Diploma').toString(),
      category: (j['category'] ?? '').toString(),
      description: j['description']?.toString() ?? '',
      duration: (j['duration'] ?? '12 Months').toString(),
      level: (j['level'] ?? 'All Levels').toString(),
      price: double.tryParse(j['price']?.toString() ?? '0') ?? 0,
      learningOutcomes: outcomes,
      slug: (j['slug'] ?? '').toString(),
    );
  }
}

// ─── BENEFITS DATA ─────────────────────────────────────────────────────────

const List<Map<String, String>> _benefits = [
  {'icon': '📚', 'title': 'Learning Management System', 'desc': 'Access your full course content, recorded sessions, assignments, and progress tracking anytime through our advanced LMS platform.'},
  {'icon': '🎥', 'title': 'Live & Recorded Sessions', 'desc': 'Attend live instructor-led classes or watch recorded sessions at your own pace. Never miss a lesson with lifetime access to recordings.'},
  {'icon': '💼', 'title': 'Internship Opportunity', 'desc': 'Get guaranteed real-world internship placement after completing the program to build your professional portfolio and hands-on experience.'},
  {'icon': '🤝', 'title': 'Job Cell Support', 'desc': 'Our dedicated Job Cell team actively connects graduates with top companies and helps you land your first or next role in the industry.'},
  {'icon': '👨‍🏫', 'title': 'Instructor Support', 'desc': '24/7 direct access to industry expert instructors. Get your questions answered, code reviewed, and projects guided throughout the program.'},
  {'icon': '🌐', 'title': 'NEXT Community Access', 'desc': 'Join our exclusive alumni and student community network. Connect with peers, industry professionals, and graduates from around the world.'},
  {'icon': '🎓', 'title': 'Recognized Certificate', 'desc': 'Receive an industry-recognized diploma certificate upon completion that is valued by employers across Pakistan and internationally.'},
  {'icon': '🎤', 'title': 'Free Seminar Access', 'desc': 'Get free access to premium tech seminars, workshops, and bootcamps hosted by ITechSkill and industry partners throughout the year.'},
];

// ─── FAQS DATA ─────────────────────────────────────────────────────────────

const List<Map<String, String>> _faqs = [
  {'q': 'Do I need prior experience to enroll?', 'a': 'No prior experience is required. This program is designed to take you from beginner to professional, starting from the absolute basics.'},
  {'q': 'Are classes online or on-campus?', 'a': 'We offer both options — you can attend on-campus at any of our branches, or join live online sessions from anywhere in Pakistan.'},
  {'q': 'What happens if I miss a class?', 'a': 'Every class is recorded and uploaded to the LMS within 24 hours. You can watch missed sessions anytime at your convenience.'},
  {'q': 'Will I get a certificate after completion?', 'a': 'Yes. Upon successfully completing the program and assessments, you will receive an industry-recognized diploma certificate.'},
  {'q': 'Is there any installment plan available?', 'a': 'Yes, we offer flexible installment plans. Please contact our admissions team or visit your nearest branch for details.'},
  {'q': 'How does the Job Cell help me find a job?', 'a': 'Our Job Cell team actively works with partner companies, shares CVs, arranges interviews, and provides career counseling to help you get hired.'},
];

// ─── DETAIL SCREEN ─────────────────────────────────────────────────────────

class DiplomaDetailScreen extends StatefulWidget {
  final String slug;
  const DiplomaDetailScreen({super.key, required this.slug});

  @override
  State<DiplomaDetailScreen> createState() => _DiplomaDetailScreenState();
}

class _DiplomaDetailScreenState extends State<DiplomaDetailScreen> {
  Diploma? _diploma;
  bool _loading = true;
  String? _error;
  int? _openFaqIndex;

  @override
  void initState() {
    super.initState();
    _fetch();
  }

  Future<void> _fetch() async {
    setState(() { _loading = true; _error = null; });
    try {
      final data = await ApiService.getDiplomaBySlug(widget.slug);
      if (data == null) throw Exception('Diploma not found');
      setState(() { _diploma = Diploma.fromJson(data); _loading = false; });
    } catch (e) {
      setState(() { _error = 'Failed to load this diploma. Please try again.'; _loading = false; });
    }
  }

  // ── Opens the EnrollmentModal dialog ──────────────────────────────────────
  void _showEnroll() {
    if (_diploma == null) return;
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) => EnrollmentModal(
        course: {
          'title': _diploma!.title,
          'duration': _diploma!.duration,
          'category': 'diploma',
          if (!_diploma!.isFree)
            'installmentFee': 'PKR ${_diploma!.price.toStringAsFixed(0)}',
        },
        onClose: () => Navigator.of(context, rootNavigator: true).pop(),
        user: null, // pass logged-in user map here if available
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return Scaffold(
        backgroundColor: const Color(0xFFF5F4F0),
        body: const Center(child: Column(mainAxisSize: MainAxisSize.min, children: [CircularProgressIndicator(color: Color(0xFF22013A)), SizedBox(height: 14), Text('Loading program...')])),
      );
    }
    if (_error != null || _diploma == null) {
      return Scaffold(
        backgroundColor: const Color(0xFFF5F4F0),
        body: Center(child: Container(margin: const EdgeInsets.all(24), padding: const EdgeInsets.all(24), decoration: BoxDecoration(color: const Color(0xFFFFF0F0), border: Border.all(color: const Color(0xFFFECACA)), borderRadius: BorderRadius.circular(14)), child: Text(_error ?? 'Diploma not found'))),
      );
    }

    final d = _diploma!;
    return Scaffold(
      backgroundColor: const Color(0xFFF5F4F0),
      body: CustomScrollView(
        slivers: [
          // ── FIX 1: removed title from FlexibleSpaceBar to stop overlap ──
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            backgroundColor: const Color(0xFF22013A),
            foregroundColor: Colors.white,
            // Only show title in collapsed (pinned) state
            title: Text(
              d.shortTitle.isNotEmpty ? d.shortTitle : d.title,
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
            ),
            flexibleSpace: FlexibleSpaceBar(
              // No title here — avoids the overlap
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF22013A), Color(0xFF8E5203), Color(0xFFF9F493)],
                    stops: [0.2, 0.5, 1.0],
                  ),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Text(
                        d.shortTitle.isNotEmpty ? d.shortTitle : d.title.split(' ').first,
                        style: const TextStyle(fontSize: 64, fontWeight: FontWeight.w900, color: Colors.white24, letterSpacing: -2),
                      ),
                    ),
                    Positioned(
                      bottom: 20, left: 20,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFCD34D).withOpacity(0.15),
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(color: const Color(0xFFFCD34D).withOpacity(0.3)),
                        ),
                        child: Text(
                          d.category.toUpperCase(),
                          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Color(0xFFFCD34D), letterSpacing: 1.5),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(d.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xFF0F0524), height: 1.2)),
                  const SizedBox(height: 12),

                  // ── FIX 2: replaced Row with Wrap to prevent horizontal overflow ──
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _statPill(d.duration, 'Program Duration'),
                      _statPill('${d.learningOutcomes.length}+', 'Learning Outcomes'),
                      _statPill('100%', 'Job Cell Support'),
                      _statPill('3 Months', 'Internship Included', isHighlight: true),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Program Overview
                  _sectionTitle('Program Overview'),
                  const SizedBox(height: 12),
                  Text(
                    'This ${d.duration} diploma program in ${d.category} is built for anyone ready to turn ambition into a professional career. You\'ll follow a structured, industry-aligned curriculum that blends foundational concepts with hands-on, real-world application.',
                    style: const TextStyle(fontSize: 14, color: Color(0xFF4B5563), height: 1.6),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'From day one, you\'ll work alongside industry experts, build projects that belong in your portfolio, and gain the kind of practical experience that employers actually look for.',
                    style: const TextStyle(fontSize: 14, color: Color(0xFF4B5563), height: 1.6),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Graduates receive a recognized diploma certificate and gain full access to our Job Cell — a dedicated team that actively connects you with top hiring companies in ${d.category} across Pakistan and beyond.',
                    style: const TextStyle(fontSize: 14, color: Color(0xFF4B5563), height: 1.6),
                  ),
                  const SizedBox(height: 28),

                  // About This Program
                  if (d.description.trim().isNotEmpty) ...[
                    _sectionTitle('About This Program'),
                    const SizedBox(height: 8),
                    HtmlWidget(
                      d.description,
                      textStyle: const TextStyle(fontSize: 14, color: Color(0xFF4B5563), height: 1.7),
                    ),
                    const SizedBox(height: 28),
                  ],

                  // What You'll Learn
                  if (d.learningOutcomes.isNotEmpty) ...[
                    _sectionTitle('What You\'ll Learn'),
                    const SizedBox(height: 12),
                    // ── FIX 3: replaced GridView with Column to avoid height overflow ──
                    Column(
                      children: d.learningOutcomes.map((outcome) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Container(
                            width: 18, height: 18,
                            margin: const EdgeInsets.only(top: 1),
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(colors: [Color(0xFF22013A), Color(0xFF8E5203)]),
                              shape: BoxShape.circle,
                            ),
                            child: const Center(child: Icon(Icons.check, size: 10, color: Color(0xFFFCD34D))),
                          ),
                          const SizedBox(width: 10),
                          Expanded(child: Text(outcome, style: const TextStyle(fontSize: 13, color: Color(0xFF374151)))),
                        ]),
                      )).toList(),
                    ),
                    const SizedBox(height: 28),
                  ],

                  // What You'll Get (Benefits)
                  _sectionTitle('What You\'ll Get with This Program'),
                  const SizedBox(height: 12),
                  // ── FIX 4: replaced GridView with Column of rows to avoid vertical overflow ──
                  Column(
                    children: _benefits.map((b) => Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFAF9FF),
                        borderRadius: BorderRadius.circular(11),
                        border: Border.all(color: const Color(0xFFEDE8F8)),
                      ),
                      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(b['icon']!, style: const TextStyle(fontSize: 24)),
                        const SizedBox(width: 12),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(b['title']!, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF22013A))),
                          const SizedBox(height: 4),
                          Text(b['desc']!, style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280), height: 1.4)),
                        ])),
                      ]),
                    )).toList(),
                  ),
                  const SizedBox(height: 28),

                  // Who Is This Program For?
                  _sectionTitle('Who Is This Program For?'),
                  const SizedBox(height: 12),
                  ..._buildWhoForList(d.category),
                  const SizedBox(height: 28),

                  // FAQs
                  _sectionTitle('Frequently Asked Questions'),
                  const SizedBox(height: 12),
                  ...List.generate(
                    _faqs.length,
                    (i) => _FaqItem(
                      index: i,
                      question: _faqs[i]['q']!,
                      answer: _faqs[i]['a']!,
                      isOpen: _openFaqIndex == i,
                      onToggle: () => setState(() => _openFaqIndex = _openFaqIndex == i ? null : i),
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Bottom CTA Banner
                  // ── FIX 5: replaced Row with Column for narrow screens ──
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [Color(0xFF22013A), Color(0xFF2A043B), Color(0xFF5C3600)]),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(
                        'Ready to enroll in ${d.title}?',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${d.isFree ? 'Free Enrollment' : 'PKR ${d.price.toStringAsFixed(0)}'}  •  ${d.duration}  •  Certificate + Internship',
                        style: const TextStyle(fontSize: 11, color: Colors.white70),
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _showEnroll,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFCD34D),
                            foregroundColor: const Color(0xFF22013A),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: const Text('Enroll Now', style: TextStyle(fontWeight: FontWeight.w800)),
                        ),
                      ),
                    ]),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) => Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF22013A)),
      );

  Widget _statPill(String value, String label, {bool isHighlight = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      decoration: BoxDecoration(
        color: isHighlight ? const Color(0xFFFDF6E3) : const Color(0xFFFAF5FF),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: isHighlight ? const Color(0xFFF59E0B) : const Color(0xFFEDE8F8)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: isHighlight ? const Color(0xFFB45309) : const Color(0xFF22013A))),
          Text(label, style: const TextStyle(fontSize: 10, color: Color(0xFF9B8DB0), fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  List<Widget> _buildWhoForList(String category) => [
        _bulletItem('Students who want to build a career in $category from scratch'),
        _bulletItem('Fresh graduates looking for job-ready technical skills'),
        _bulletItem('Working professionals who want to upskill or switch their career path'),
        _bulletItem('Anyone passionate about $category and modern technology'),
        _bulletItem('Entrepreneurs who want to understand and apply digital skills in their business'),
        _bulletItem('Freelancers looking to expand their service offerings and income potential'),
      ];

  Widget _bulletItem(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(width: 6, height: 6, margin: const EdgeInsets.only(top: 7), decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF868528))),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 13, color: Color(0xFF4B5563)))),
        ]),
      );
}

// ─── FAQ ITEM (expandable) ─────────────────────────────────────────────────

class _FaqItem extends StatelessWidget {
  final int index;
  final String question;
  final String answer;
  final bool isOpen;
  final VoidCallback onToggle;

  const _FaqItem({required this.index, required this.question, required this.answer, required this.isOpen, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFF0EBF9))),
      child: Column(children: [
        ListTile(
          onTap: onToggle,
          leading: Container(
            width: 28, height: 28,
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Color(0xFF22013A), Color(0xFF8E5203)]),
              borderRadius: BorderRadius.all(Radius.circular(6)),
            ),
            child: Center(child: Text('Q${index + 1}', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFFFCD34D)))),
          ),
          title: Text(question, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF22013A))),
          trailing: Icon(isOpen ? Icons.remove : Icons.add, color: const Color(0xFF9B8DB0)),
        ),
        if (isOpen)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(answer, style: const TextStyle(fontSize: 13, color: Color(0xFF6B7280), height: 1.5)),
          ),
      ]),
    );
  }
}