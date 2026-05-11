// lib/screens/careers.dart
// ✅ Full Flutter conversion of Careers.js
// ✅ ALL overflow issues fixed — no GridView with fixed childAspectRatio
// ✅ IntrinsicHeight rows replace GridView for benefit cards
// ✅ Mobile-first, SingleChildScrollView on every scrollable section
// ✅ Job Application Modal with validation + API submit

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// ─── THEME CONSTANTS ──────────────────────────────────────────────────────────
const _kPurpleDark  = Color(0xFF22013A);
const _kPurpleMid   = Color(0xFF7C1ABD);
const _kPurpleSoft  = Color(0xFFEDE9F8);
const _kGold        = Color(0xFF8E5203);
const _kGreen       = Color(0xFF25D366);
const _kRed         = Color(0xFFE11D48);
const _kGrey        = Color(0xFF6B7280);
const _kBg          = Color(0xFFF8F7FC);
const _kWhite       = Colors.white;
const _kCardBorder  = Color(0xFFE5E7EB);
const String _apiBase = 'https://itechskill.com/api';

// ─── DATA MODELS ──────────────────────────────────────────────────────────────
class _Job {
  final int id;
  final String title, department, type, location, description;
  final List<String> requirements;
  const _Job({
    required this.id, required this.title, required this.department,
    required this.type, required this.location, required this.description,
    required this.requirements,
  });
}

class _Benefit {
  final String title, description;
  final IconData icon;
  const _Benefit({required this.title, required this.description, required this.icon});
}

class _Value {
  final String title, description;
  final IconData icon;
  const _Value({required this.title, required this.description, required this.icon});
}

class _Testimonial {
  final String text, name, role, tenure;
  const _Testimonial({required this.text, required this.name, required this.role, required this.tenure});
}

// ─── STATIC DATA ──────────────────────────────────────────────────────────────
const List<_Job> _jobOpenings = [
  _Job(id: 1, title: 'Tech Instructor (AI & Data Science)', department: 'Education',
      type: 'Full-time', location: 'Remote',
      description: 'Instruct students across the globe in AI and Data Science on the most innovative courses.',
      requirements: ['2+ years industry experience', 'Strong Python skills', 'Teaching experience preferred']),
  _Job(id: 2, title: 'Full Stack Developer', department: 'Engineering',
      type: 'Full-time', location: 'Remote',
      description: 'Develop and maintain our educational platform and tools.',
      requirements: ['React/Node.js expertise', '3+ years experience', 'AWS/Cloud knowledge']),
  _Job(id: 3, title: 'Digital Marketing Specialist', department: 'Marketing',
      type: 'Full-time', location: 'Remote',
      description: 'Drive new student acquisition and brand growth through digital channels.',
      requirements: ['SEO/SEM expertise', 'Content creation skills', 'Analytics proficiency']),
  _Job(id: 4, title: 'Student Success Manager', department: 'Operations',
      type: 'Full-time', location: 'Remote',
      description: 'Support students all through their learning process.',
      requirements: ['Excellent communication', 'Customer service experience', 'Education background']),
  _Job(id: 5, title: 'Curriculum Developer', department: 'Content',
      type: 'Contract/Full-time', location: 'Remote',
      description: 'Design engaging, industry-relevant course content.',
      requirements: ['Subject matter expertise', 'Instructional design experience', 'Tech-savvy']),
  _Job(id: 6, title: 'Sales Executive', department: 'Business Development',
      type: 'Full-time', location: 'Remote',
      description: 'Expand our corporate training partnerships.',
      requirements: ['Sales experience', 'B2B background', 'Strong networking skills']),
];

const List<_Benefit> _benefits = [
  _Benefit(title: 'Competitive Salary',   description: 'Industry-competitive compensation with performance bonuses', icon: Icons.trending_up),
  _Benefit(title: 'Remote First',         description: 'Work from anywhere with flexible hours',                    icon: Icons.public),
  _Benefit(title: 'Learning Budget',      description: 'Annual budget to improve your skills',                     icon: Icons.school_outlined),
  _Benefit(title: 'Health & Wellness',    description: 'Holistic health and wellness coverage',                    icon: Icons.favorite_border),
  _Benefit(title: 'Tech Equipment',       description: 'Newest laptop and equipment for max productivity',         icon: Icons.laptop_outlined),
  _Benefit(title: 'Growth Opportunities', description: 'Transparent career progression and leadership development', icon: Icons.rocket_launch_outlined),
];

const List<_Value> _values = [
  _Value(title: 'Student Success First', description: 'Every decision begins with students at the forefront.',     icon: Icons.group_outlined),
  _Value(title: 'Innovate Constantly',   description: 'Adopting teaching tools and styles enabled by technology.', icon: Icons.lightbulb_outline),
  _Value(title: 'Collaborate Openly',    description: 'Transparent communication and teamwork.',                   icon: Icons.handshake_outlined),
  _Value(title: 'Own & Execute',         description: 'Be proactive and drive excellent results.',                 icon: Icons.balance_outlined),
  _Value(title: 'Celebrate Wins',        description: 'Celebrate accomplishments and have fun in the process.',    icon: Icons.sentiment_very_satisfied_outlined),
];

const List<_Testimonial> _testimonials = [
  _Testimonial(
    text: 'Working at iTechSkill gives me the opportunity to impact hundreds of students with the latest AI technology. The best of both worlds!',
    name: 'Dr. Sarah Ahmed', role: 'AI Instructor', tenure: '2 years',
  ),
  _Testimonial(
    text: 'I have an amazing work-life balance in this remote-first culture while working on meaningful projects revolutionizing education in Pakistan.',
    name: 'Hamza Malik', role: 'Full Stack Developer', tenure: '1.5 years',
  ),
];

const List<List<String>> _hiringSteps = [
  ['1', 'Application Review',   'We review your resume within 3–5 business days'],
  ['2', 'Initial Interview',    '30-min video call with our HR team'],
  ['3', 'Technical Assessment', 'Role-specific task or case study'],
  ['4', 'Final Interview',      'Meet the team and department head'],
  ['5', 'Offer & Onboarding',   'Welcome to the iTechSkill family!'],
];

const List<List<String>> _culturePoints = [
  ['Innovative & Student-Centered', 'Learners are at the heart of everything we do.'],
  ['Flexible & Remote-First',       'Work from anywhere and set your own schedule.'],
  ['Continuous Learning',           'We invest in your development with regular training.'],
  ['Weekend-Only Courses',          'Ideal for working professionals with busy weekdays.'],
  ['One Month Intensive Programs',  'Accelerated learning with our intensive courses.'],
  ['Collaborative Team Spirit',     'Empower and be supported by passionate professionals.'],
  ['Impact-Driven Mission',         'Every role helps change education in Pakistan.'],
];

// ═══════════════════════════════════════════════════════════════════════════════
// CAREERS SCREEN
// ═══════════════════════════════════════════════════════════════════════════════
class CareersScreen extends StatefulWidget {
  const CareersScreen({super.key});

  @override
  State<CareersScreen> createState() => _CareersScreenState();
}

class _CareersScreenState extends State<CareersScreen> {
  final _jobsKey         = GlobalKey();
  final _scrollController = ScrollController();

  void _scrollToJobs() {
    final ctx = _jobsKey.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  void _openApplyModal(_Job? job) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.72),
      builder: (_) => _JobApplicationModal(job: job),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _HeroSection(onViewJobs: _scrollToJobs),
            _StatsSection(),
            _WhyJoinSection(),
            _CultureSection(),
            _JobsSection(key: _jobsKey, onApply: _openApplyModal),
            _ValuesSection(),
            _TestimonialsSection(),
            _HiringProcessSection(),
            _CTASection(onApply: () => _openApplyModal(null)),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

// ─── HERO SECTION ─────────────────────────────────────────────────────────────
class _HeroSection extends StatelessWidget {
  final VoidCallback onViewJobs;
  const _HeroSection({required this.onViewJobs});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_kPurpleDark, _kPurpleMid, _kGold],
          stops: [0.0, 0.55, 1.0],
        ),
      ),
      padding: const EdgeInsets.fromLTRB(20, 60, 20, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'Build Your Career at iTechSkill',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24, fontWeight: FontWeight.w800,
              fontStyle: FontStyle.italic,
              color: _kWhite, height: 1.25,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Move Ahead with Pakistan's No. 1 EdTech Innovator",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15, fontStyle: FontStyle.italic,
              color: Color(0xFFD8C4F0), height: 1.4,
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'Help us shape the future of education. Join a team that is developing tech education products that truly make a difference!',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: Color(0xFFCCB8E8), height: 1.6),
          ),
          const SizedBox(height: 24),
          GestureDetector(
            onTap: onViewJobs,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
              decoration: BoxDecoration(
                color: _kWhite,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Text(
                'View Open Positions',
                style: TextStyle(
                  color: _kPurpleDark,
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── STATS SECTION ────────────────────────────────────────────────────────────
class _StatsSection extends StatelessWidget {
  const _StatsSection();

  @override
  Widget build(BuildContext context) {
    final stats = [
      ['50+',     'Team Members'],
      ['10,000+', 'Students Impacted'],
      ['15+',     'Countries Reached'],
      ['4.8/5',   'Employee Satisfaction'],
    ];

    // ✅ FIX: Use Column of IntrinsicHeight rows — no fixed childAspectRatio
    return Container(
      color: _kPurpleDark,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          IntrinsicHeight(
            child: Row(
              children: [
                Expanded(child: _StatCard(value: stats[0][0], label: stats[0][1])),
                const SizedBox(width: 10),
                Expanded(child: _StatCard(value: stats[1][0], label: stats[1][1])),
              ],
            ),
          ),
          const SizedBox(height: 10),
          IntrinsicHeight(
            child: Row(
              children: [
                Expanded(child: _StatCard(value: stats[2][0], label: stats[2][1])),
                const SizedBox(width: 10),
                Expanded(child: _StatCard(value: stats[3][0], label: stats[3][1])),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value, label;
  const _StatCard({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white.withOpacity(0.15)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(value,
              style: const TextStyle(
                  fontSize: 20, fontWeight: FontWeight.w900, color: _kWhite)),
          const SizedBox(height: 4),
          Text(label,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 10, color: Colors.white.withOpacity(0.75), height: 1.3)),
        ],
      ),
    );
  }
}

// ─── WHY JOIN US ──────────────────────────────────────────────────────────────
class _WhyJoinSection extends StatelessWidget {
  const _WhyJoinSection();

  @override
  Widget build(BuildContext context) {
    return _Section(
      title: 'Why Join iTechSkill?',
      subtitle: "We aren't just creating courses — we're creating careers and communities.",
      // ✅ FIX: IntrinsicHeight rows — cards grow to fit content, never overflow
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (int i = 0; i < _benefits.length; i += 2)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: _BenefitCard(_benefits[i])),
                    const SizedBox(width: 12),
                    Expanded(
                      child: i + 1 < _benefits.length
                          ? _BenefitCard(_benefits[i + 1])
                          : const SizedBox(),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ✅ Standalone card widget — mainAxisSize.min so it never forces a fixed height
class _BenefitCard extends StatelessWidget {
  final _Benefit benefit;
  const _BenefitCard(this.benefit);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _kWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _kCardBorder),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // ✅ key: never forces expand
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _kPurpleSoft,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(benefit.icon, color: _kPurpleMid, size: 18),
          ),
          const SizedBox(height: 8),
          Text(benefit.title,
              style: const TextStyle(
                  fontSize: 12, fontWeight: FontWeight.w700, color: _kPurpleDark)),
          const SizedBox(height: 4),
          Text(benefit.description,
              style: const TextStyle(fontSize: 10, color: _kGrey, height: 1.4)),
        ],
      ),
    );
  }
}

// ─── CULTURE SECTION ──────────────────────────────────────────────────────────
class _CultureSection extends StatelessWidget {
  const _CultureSection();

  @override
  Widget build(BuildContext context) {
    return _Section(
      title: 'Our Work Culture',
      bgColor: const Color(0xFFF3F0FA),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: _culturePoints.map((cp) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.only(top: 4),
                width: 8, height: 8,
                decoration: const BoxDecoration(
                    color: _kPurpleMid, shape: BoxShape.circle),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(cp[0],
                        style: const TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w700, color: _kPurpleDark)),
                    const SizedBox(height: 2),
                    Text(cp[1],
                        style: const TextStyle(fontSize: 11, color: _kGrey, height: 1.4)),
                  ],
                ),
              ),
            ],
          ),
        )).toList(),
      ),
    );
  }
}

// ─── JOBS SECTION ─────────────────────────────────────────────────────────────
class _JobsSection extends StatelessWidget {
  final void Function(_Job job) onApply;
  const _JobsSection({super.key, required this.onApply});

  @override
  Widget build(BuildContext context) {
    return _Section(
      title: 'Current Openings',
      subtitle: "We're hiring across multiple departments. Find your perfect role below.",
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: _jobOpenings.map((job) => Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: _JobCard(job: job, onApply: () => onApply(job)),
        )).toList(),
      ),
    );
  }
}

class _JobCard extends StatefulWidget {
  final _Job job;
  final VoidCallback onApply;
  const _JobCard({required this.job, required this.onApply});

  @override
  State<_JobCard> createState() => _JobCardState();
}

class _JobCardState extends State<_JobCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final job = widget.job;
    return Container(
      decoration: BoxDecoration(
        color: _kWhite,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _kCardBorder),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header ──
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(job.title,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w700, color: _kPurpleDark)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6, runSpacing: 6,
                  children: [
                    _Tag(job.department, color: _kPurpleSoft,                      textColor: _kPurpleMid),
                    _Tag(job.type,       color: const Color(0xFFECFDF5),            textColor: Color(0xFF15803D)),
                    _Tag(job.location,   color: const Color(0xFFFFF7ED),            textColor: _kGold),
                  ],
                ),
                const SizedBox(height: 8),
                Text(job.description,
                    style: const TextStyle(fontSize: 12, color: _kGrey, height: 1.5)),
              ],
            ),
          ),

          // ── Expandable Requirements ──
          GestureDetector(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Row(
                children: [
                  const Text('Requirements',
                      style: TextStyle(
                          fontSize: 12, fontWeight: FontWeight.w600, color: _kPurpleDark)),
                  const Spacer(),
                  Icon(
                    _expanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                    size: 18, color: _kPurpleMid,
                  ),
                ],
              ),
            ),
          ),

          if (_expanded)
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: job.requirements.map((r) => Padding(
                  padding: const EdgeInsets.only(bottom: 5),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.check_circle_outline,
                          size: 13, color: _kGreen),
                      const SizedBox(width: 7),
                      Expanded(
                        child: Text(r,
                            style: const TextStyle(
                                fontSize: 11, color: _kGrey, height: 1.4)),
                      ),
                    ],
                  ),
                )).toList(),
              ),
            ),

          const Divider(height: 1, color: _kCardBorder),

          // ── Apply Button ──
          Padding(
            padding: const EdgeInsets.all(14),
            child: GestureDetector(
              onTap: widget.onApply,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [_kPurpleDark, _kPurpleMid],
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Apply Now',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: _kWhite, fontWeight: FontWeight.w700, fontSize: 13),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── VALUES SECTION ───────────────────────────────────────────────────────────
class _ValuesSection extends StatelessWidget {
  const _ValuesSection();

  @override
  Widget build(BuildContext context) {
    return _Section(
      title: 'Our Core Values',
      bgColor: const Color(0xFFF3F0FA),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: _values.map((v) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: _kWhite,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _kCardBorder),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: _kPurpleSoft,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(v.icon, color: _kPurpleMid, size: 20),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(v.title,
                          style: const TextStyle(
                              fontSize: 13, fontWeight: FontWeight.w700, color: _kPurpleDark)),
                      const SizedBox(height: 3),
                      Text(v.description,
                          style: const TextStyle(
                              fontSize: 11, color: _kGrey, height: 1.4)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        )).toList(),
      ),
    );
  }
}

// ─── TESTIMONIALS SECTION ─────────────────────────────────────────────────────
class _TestimonialsSection extends StatelessWidget {
  const _TestimonialsSection();

  @override
  Widget build(BuildContext context) {
    return _Section(
      title: 'Hear From Our Team',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: _testimonials.map((t) => Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _kWhite,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: _kCardBorder),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('\u201c',
                    style: TextStyle(fontSize: 36, color: _kPurpleMid, height: 0.8)),
                const SizedBox(height: 6),
                Text(t.text,
                    style: const TextStyle(
                        fontSize: 12, color: _kGrey, height: 1.6,
                        fontStyle: FontStyle.italic)),
                const SizedBox(height: 12),
                const Divider(color: _kCardBorder),
                const SizedBox(height: 8),
                Text(t.name,
                    style: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w700, color: _kPurpleDark)),
                Text('${t.role} • ${t.tenure} at iTechSkill',
                    style: const TextStyle(fontSize: 11, color: _kGrey)),
              ],
            ),
          ),
        )).toList(),
      ),
    );
  }
}

// ─── HIRING PROCESS SECTION ───────────────────────────────────────────────────
class _HiringProcessSection extends StatelessWidget {
  const _HiringProcessSection();

  @override
  Widget build(BuildContext context) {
    return _Section(
      title: 'Our Hiring Process',
      bgColor: _kPurpleDark,
      titleColor: _kWhite,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: _hiringSteps.asMap().entries.map((entry) {
          final i      = entry.key;
          final step   = entry.value;
          final isLast = i == _hiringSteps.length - 1;
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 36, height: 36,
                    decoration: BoxDecoration(
                      color: _kPurpleMid,
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: Colors.white.withOpacity(0.3), width: 2),
                    ),
                    child: Center(
                      child: Text(step[0],
                          style: const TextStyle(
                              color: _kWhite,
                              fontWeight: FontWeight.w800,
                              fontSize: 14)),
                    ),
                  ),
                  if (!isLast)
                    Container(width: 2, height: 40,
                        color: Colors.white.withOpacity(0.2)),
                ],
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 24, top: 6),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(step[1],
                          style: const TextStyle(
                              fontSize: 13, fontWeight: FontWeight.w700,
                              color: _kWhite)),
                      const SizedBox(height: 3),
                      Text(step[2],
                          style: TextStyle(
                              fontSize: 11,
                              color: Colors.white.withOpacity(0.7),
                              height: 1.4)),
                    ],
                  ),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}

// ─── CTA SECTION ──────────────────────────────────────────────────────────────
class _CTASection extends StatelessWidget {
  final VoidCallback onApply;
  const _CTASection({required this.onApply});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_kPurpleDark, _kPurpleMid],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "Don't See Your Perfect Role?",
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.w800, color: _kWhite),
          ),
          const SizedBox(height: 10),
          Text(
            "We're always hiring great people. Submit a general application and tell us how you can help!",
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 12, color: Colors.white.withOpacity(0.8), height: 1.5),
          ),
          const SizedBox(height: 20),
          GestureDetector(
            onTap: onApply,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: _kWhite,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'Submit General Application',
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: _kPurpleDark,
                    fontWeight: FontWeight.w800,
                    fontSize: 13),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text.rich(
            TextSpan(
              text: 'Or email us at: ',
              style: TextStyle(
                  fontSize: 11, color: Colors.white.withOpacity(0.7)),
              children: const [
                TextSpan(
                  text: 'itechskill6@gmail.com',
                  style: TextStyle(
                    color: _kWhite,
                    decoration: TextDecoration.underline,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// JOB APPLICATION MODAL
// ═══════════════════════════════════════════════════════════════════════════════
class _JobApplicationModal extends StatefulWidget {
  final _Job? job;
  const _JobApplicationModal({this.job});

  @override
  State<_JobApplicationModal> createState() => _JobApplicationModalState();
}

class _JobApplicationModalState extends State<_JobApplicationModal> {
  final _nameCtrl  = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _coverCtrl = TextEditingController();
  final _cvCtrl    = TextEditingController();

  String              _experience = '';
  Map<String, String> _errors     = {};
  bool                _loading    = false;
  bool                _submitted  = false;
  String              _error      = '';

  @override
  void dispose() {
    _nameCtrl.dispose(); _emailCtrl.dispose(); _phoneCtrl.dispose();
    _coverCtrl.dispose(); _cvCtrl.dispose();
    super.dispose();
  }

  Map<String, String> _validate() {
    final e = <String, String>{};
    if (_nameCtrl.text.trim().isEmpty)  e['name']        = 'Name is required';
    if (_emailCtrl.text.trim().isEmpty) e['email']       = 'Email is required';
    else if (!RegExp(r'\S+@\S+\.\S+').hasMatch(_emailCtrl.text))
                                        e['email']       = 'Enter a valid email';
    if (_phoneCtrl.text.trim().isEmpty) e['phone']       = 'Phone is required';
    if (_experience.isEmpty)            e['experience']  = 'Please select experience';
    if (_coverCtrl.text.trim().isEmpty) e['coverLetter'] = 'Please write a brief cover letter';
    return e;
  }

  Future<void> _submit() async {
    final errs = _validate();
    if (errs.isNotEmpty) { setState(() => _errors = errs); return; }
    setState(() { _loading = true; _error = ''; });
    try {
      final res = await http.post(
        Uri.parse('$_apiBase/careers'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name':        _nameCtrl.text,
          'email':       _emailCtrl.text,
          'phone':       _phoneCtrl.text,
          'position':    widget.job?.title ?? 'General Application',
          'experience':  _experience,
          'coverLetter': _coverCtrl.text,
          'cvLink':      _cvCtrl.text,
        }),
      );
      final data = jsonDecode(res.body);
      if (data['success'] == true) {
        setState(() => _submitted = true);
      } else {
        setState(() => _error = 'Failed to submit. Please try again.');
      }
    } catch (_) {
      setState(() => _error = 'Server error. Please email us directly.');
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── Modal Header ──
            Container(
              padding: const EdgeInsets.fromLTRB(20, 20, 14, 16),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [_kPurpleDark, _kPurpleMid, _kGold],
                  stops: [0.0, 0.55, 1.0],
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.job != null
                              ? 'Apply — ${widget.job!.title}'
                              : 'General Application',
                          style: const TextStyle(
                              color: _kWhite, fontSize: 14, fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 3),
                        const Text('ITechSkill Careers',
                            style: TextStyle(
                                color: Color(0xBBFFFFFF), fontSize: 11)),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 32, height: 32,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.close, color: _kWhite, size: 16),
                    ),
                  ),
                ],
              ),
            ),

            // ── Modal Body ──
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: _submitted ? _buildSuccess() : _buildForm(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildForm() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Name + Phone
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _Field(
                  label: 'Full Name', required: true,
                  controller: _nameCtrl, hint: 'e.g. Ali Hassan',
                  error: _errors['name'],
                  onChanged: (_) => setState(() => _errors.remove('name')),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _Field(
                  label: 'Phone', required: true,
                  controller: _phoneCtrl, hint: '0330-9998880',
                  keyboardType: TextInputType.phone,
                  error: _errors['phone'],
                  onChanged: (_) => setState(() => _errors.remove('phone')),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        _Field(
          label: 'Email', required: true,
          controller: _emailCtrl, hint: 'e.g. ali@gmail.com',
          keyboardType: TextInputType.emailAddress,
          error: _errors['email'],
          onChanged: (_) => setState(() => _errors.remove('email')),
        ),
        const SizedBox(height: 12),

        // Position (readonly when job is specified)
        const _LabelText(label: 'Position'),
        const SizedBox(height: 5),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: widget.job != null ? const Color(0xFFF7F5FF) : _kWhite,
            borderRadius: BorderRadius.circular(9),
            border: Border.all(color: const Color(0xFFDDD5F0), width: 1.5),
          ),
          child: Text(
            widget.job?.title ?? 'General Application',
            style: TextStyle(
              fontSize: 13,
              color: widget.job != null ? _kPurpleMid : const Color(0xFF1A1228),
              fontWeight: widget.job != null ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Experience dropdown
        const _LabelText(label: 'Years of Experience', required: true),
        const SizedBox(height: 5),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9),
            border: Border.all(
              color: _errors['experience'] != null ? _kRed : _kCardBorder,
              width: 1.5,
            ),
          ),
          child: DropdownButtonFormField<String>(
            value: _experience.isEmpty ? null : _experience,
            hint: const Text('Select experience level',
                style: TextStyle(fontSize: 13, color: _kGrey)),
            decoration: const InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            ),
            items: const [
              DropdownMenuItem(value: '0-1 years', child: Text('0–1 years (Fresh Graduate)')),
              DropdownMenuItem(value: '1-2 years', child: Text('1–2 years')),
              DropdownMenuItem(value: '2-4 years', child: Text('2–4 years')),
              DropdownMenuItem(value: '4-6 years', child: Text('4–6 years')),
              DropdownMenuItem(value: '6+ years',  child: Text('6+ years')),
            ],
            onChanged: (v) => setState(() {
              _experience = v ?? '';
              _errors.remove('experience');
            }),
          ),
        ),
        if (_errors['experience'] != null) _ErrorText(_errors['experience']!),
        const SizedBox(height: 12),

        _Field(
          label: 'CV / Portfolio Link', optional: true,
          controller: _cvCtrl,
          hint: 'linkedin.com/in/yourname or drive link',
        ),
        const SizedBox(height: 12),

        _Field(
          label: 'Cover Letter', required: true,
          controller: _coverCtrl,
          hint: "Tell us why you're a great fit for this role...",
          maxLines: 4,
          error: _errors['coverLetter'],
          onChanged: (_) => setState(() => _errors.remove('coverLetter')),
        ),
        const SizedBox(height: 14),

        if (_error.isNotEmpty)
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF1F2),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFFCA5A5)),
            ),
            child: Text('⚠ $_error',
                style: const TextStyle(color: _kRed, fontSize: 12)),
          ),

        // Submit button
        GestureDetector(
          onTap: _loading ? null : _submit,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: _loading
                    ? [const Color(0xFF9B8DB0), const Color(0xFF9B8DB0)]
                    : const [_kPurpleDark, _kPurpleMid, _kGold],
                stops: _loading ? null : const [0.0, 0.55, 1.0],
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              _loading ? '⏳  Submitting...' : '🚀  Submit Application',
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: _kWhite, fontWeight: FontWeight.w800, fontSize: 14),
            ),
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          '🔒 Your information is only used for recruitment purposes.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 11, color: _kGrey),
        ),
      ],
    );
  }

  Widget _buildSuccess() {
    final name     = _nameCtrl.text;
    final position = widget.job?.title ?? 'General Application';

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('🎉', style: TextStyle(fontSize: 48)),
        const SizedBox(height: 12),
        const Text('Application Submitted!',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.w800, color: _kPurpleDark)),
        const SizedBox(height: 10),
        Text(
          'Thank you $name! We received your application for $position. '
          'Our HR team will review it and contact you within 3–5 business days.',
          textAlign: TextAlign.center,
          style: const TextStyle(
              fontSize: 12, color: Color(0xFF4B3F6B), height: 1.6),
        ),
        const SizedBox(height: 16),
        // WhatsApp follow-up button
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: _kGreen,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.chat, color: _kWhite, size: 16),
              SizedBox(width: 8),
              Text('Follow Up on WhatsApp',
                  style: TextStyle(
                      color: _kWhite, fontWeight: FontWeight.w700, fontSize: 13)),
            ],
          ),
        ),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFFAF5FF),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFEDE9F8)),
            ),
            child: const Text('Close',
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: _kPurpleMid, fontWeight: FontWeight.w700, fontSize: 13)),
          ),
        ),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// SHARED HELPER WIDGETS
// ═══════════════════════════════════════════════════════════════════════════════

// Generic section wrapper
class _Section extends StatelessWidget {
  final String  title;
  final String? subtitle;
  final Widget  child;
  final Color?  bgColor;
  final Color?  titleColor;

  const _Section({
    required this.title,
    this.subtitle,
    required this.child,
    this.bgColor,
    this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: bgColor ?? _kBg,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.w800,
                color: titleColor ?? _kPurpleDark,
              )),
          if (subtitle != null) ...[
            const SizedBox(height: 6),
            Text(subtitle!,
                style: TextStyle(
                  fontSize: 12,
                  color: titleColor != null
                      ? Colors.white.withOpacity(0.7)
                      : _kGrey,
                  height: 1.5,
                )),
          ],
          const SizedBox(height: 18),
          child,
        ],
      ),
    );
  }
}

// Colored pill tag
class _Tag extends StatelessWidget {
  final String label;
  final Color  color;
  final Color  textColor;
  const _Tag(this.label, {required this.color, required this.textColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
          color: color, borderRadius: BorderRadius.circular(20)),
      child: Text(label,
          style: TextStyle(
              fontSize: 10, fontWeight: FontWeight.w600, color: textColor)),
    );
  }
}

// Form label row with optional asterisk
class _LabelText extends StatelessWidget {
  final String label;
  final bool   required;
  const _LabelText({required this.label, this.required = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 12, fontWeight: FontWeight.w700, color: _kPurpleDark)),
        if (required)
          const Text(' *', style: TextStyle(color: _kRed, fontSize: 12)),
      ],
    );
  }
}

// Inline red error text
class _ErrorText extends StatelessWidget {
  final String message;
  const _ErrorText(this.message);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Text('⚠ $message',
          style: const TextStyle(fontSize: 11, color: _kRed)),
    );
  }
}

// Reusable text field with label + validation
class _Field extends StatelessWidget {
  final String               label;
  final bool                 required;
  final bool                 optional;
  final TextEditingController controller;
  final String               hint;
  final String?              error;
  final int                  maxLines;
  final TextInputType?       keyboardType;
  final void Function(String)? onChanged;

  const _Field({
    required this.label,
    this.required    = false,
    this.optional    = false,
    required this.controller,
    this.hint        = '',
    this.error,
    this.maxLines    = 1,
    this.keyboardType,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label,
                style: const TextStyle(
                    fontSize: 12, fontWeight: FontWeight.w700, color: _kPurpleDark)),
            if (required)
              const Text(' *', style: TextStyle(color: _kRed, fontSize: 12)),
            if (optional)
              const Text(' (optional)',
                  style: TextStyle(color: _kGrey, fontSize: 10)),
          ],
        ),
        const SizedBox(height: 5),
        TextField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          onChanged: onChanged,
          style: const TextStyle(fontSize: 13, color: Color(0xFF1A1228)),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(fontSize: 12, color: _kGrey),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(9),
              borderSide: BorderSide(
                  color: error != null ? _kRed : _kCardBorder, width: 1.5),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(9),
              borderSide: BorderSide(
                  color: error != null ? _kRed : _kCardBorder, width: 1.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(9),
              borderSide: BorderSide(
                  color: error != null ? _kRed : _kPurpleMid, width: 1.5),
            ),
            filled: true,
            fillColor: _kWhite,
          ),
        ),
        if (error != null) _ErrorText(error!),
      ],
    );
  }
}
