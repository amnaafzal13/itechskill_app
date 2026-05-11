import 'package:flutter/material.dart';

// ─── DATA MODEL ──────────────────────────────────────────────────────────────

class _ReviewData {
  final int id;
  final String quote;
  final String initials;
  final String name;
  final String role;
  final String? company;

  const _ReviewData({
    required this.id,
    required this.quote,
    required this.initials,
    required this.name,
    required this.role,
    this.company,
  });
}

const List<_ReviewData> _reviews = [
  _ReviewData(
    id: 1,
    quote:
        "iTechSkill was rated in our 2025 graduate survey as one of the most comprehensive and practical online learning platforms for mastering AI, Data Science, and emerging technologies in general.",
    initials: "IA",
    name: "iTechSkill Alumni",
    role: "45,320 responses collected",
    company: null,
  ),
  _ReviewData(
    id: 2,
    quote:
        "iTechSkill has revolutionized my career path completely. After finishing the AI Mastery course, I got a machine learning job with a 60% raise. The projects were the game-changers for me!",
    initials: "SZ",
    name: "Sarah Zulfiqar",
    role: "Senior ML Engineer at",
    company: "Microsoft",
  ),
  _ReviewData(
    id: 3,
    quote:
        "The practical learning and updated syllabus at iTechSkill have prepared me ideally for my current position. The trainers are practical experts, not mere lecturers. The best return on investment in education that I have ever had.",
    initials: "JA",
    name: "Jamshaid Ali",
    role: "Cloud Solutions Architect at",
    company: "Amazon Web Services",
  ),
  _ReviewData(
    id: 4,
    quote:
        "Through iTechSkill, we were able to fill the gap between innovative technology and necessary soft skills. The tool has played a pivotal role in speeding up our digital transformation journey.",
    initials: "BW",
    name: "Bakhtawar Waraich",
    role: "Head of Learning & Development,",
    company: "North America at Deloitte Digital",
  ),
];

// ─── REVIEW SECTION WIDGET ───────────────────────────────────────────────────

class ReviewSection extends StatelessWidget {
  const ReviewSection({super.key});

  // Responsive column count — mirrors CSS grid breakpoints
  int _columnCount(double width) {
    if (width >= 1200) return 4;
    if (width >= 900) return 3;
    if (width >= 600) return 2;
    return 1;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final cols = _columnCount(constraints.maxWidth);
      final isMobile = constraints.maxWidth < 600;

      return Container(
        constraints: const BoxConstraints(maxWidth: 1400),
        margin: const EdgeInsets.fromLTRB(0, 60, 0, 0),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        color: Colors.transparent,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Section title ──────────────────────────────────────────────
            Text(
              "Sign up today, and begin transforming your life with others",
              style: TextStyle(
                fontSize: isMobile ? 22 : 28,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1C1D1F),
                height: 1.3,
              ),
            ),
            const SizedBox(height: 32),

            // ── Grid of review cards ───────────────────────────────────────
            _ReviewGrid(reviews: _reviews, columns: cols),

            const SizedBox(height: 16),

            // ── "View all" link (uncomment to enable) ─────────────────────
            // GestureDetector(
            //   onTap: () {},
            //   child: const Text(
            //     "View all stories →",
            //     style: TextStyle(
            //       fontSize: 15,
            //       fontWeight: FontWeight.w700,
            //       color: Color(0xFF2A043B),
            //     ),
            //   ),
            // ),

            const SizedBox(height: 40),
          ],
        ),
      );
    });
  }
}

// ─── REVIEW GRID ─────────────────────────────────────────────────────────────

class _ReviewGrid extends StatelessWidget {
  final List<_ReviewData> reviews;
  final int columns;

  const _ReviewGrid({required this.reviews, required this.columns});

  @override
  Widget build(BuildContext context) {
    // Split reviews into rows
    final rows = <List<_ReviewData>>[];
    for (var i = 0; i < reviews.length; i += columns) {
      rows.add(reviews.sublist(
          i, (i + columns).clamp(0, reviews.length)));
    }

    return Column(
      children: rows
          .map(
            (rowItems) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: rowItems.asMap().entries.map((entry) {
                  final idx = entry.key;
                  final review = entry.value;
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                          left: idx == 0 ? 0 : 8,
                          right: idx == rowItems.length - 1 ? 0 : 8),
                      child: _ReviewCard(review: review),
                    ),
                  );
                }).toList(),
              ),
            ),
          )
          .toList(),
    );
  }
}

// ─── REVIEW CARD ─────────────────────────────────────────────────────────────

class _ReviewCard extends StatefulWidget {
  final _ReviewData review;
  const _ReviewCard({required this.review});

  @override
  State<_ReviewCard> createState() => _ReviewCardState();
}

class _ReviewCardState extends State<_ReviewCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        constraints: const BoxConstraints(minHeight: 280),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFD1D7DC), width: 1),
          boxShadow: _hovered
              ? [
                  const BoxShadow(
                    color: Color(0x14000000),
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                  const BoxShadow(
                    color: Color(0x14000000),
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ]
              : [],
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Opening quote mark ─────────────────────────────────────────
            const SizedBox(
              width: double.infinity,
              child: Text(
                "\u201C", // "
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 56,
                  color: Color(0xFF1C1D1F),
                  fontFamily: 'Georgia',
                  height: 0.9,
                ),
              ),
            ),
            const SizedBox(height: 4),

            // ── Quote text ─────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                widget.review.quote,
                style: const TextStyle(
                  fontSize: 13.5,
                  color: Color(0xFF1C1D1F),
                  height: 1.45,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),

            const Spacer(),
            const SizedBox(height: 12),

            // ── Footer divider ─────────────────────────────────────────────
            const Divider(color: Color(0xFFD1D7DC), height: 1, thickness: 1),
            const SizedBox(height: 10),

            // ── Reviewer info row ──────────────────────────────────────────
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Avatar circle with initials
                Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(
                    color: Color(0xFF2A043B),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      widget.review.initials,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),

                // Name + role + company
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.review.name,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1C1D1F),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        widget.review.role,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF6A6F73),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      if (widget.review.company != null)
                        Text(
                          widget.review.company!,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFF6A6F73),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ─── HOW TO USE ───────────────────────────────────────────────────────────────
//
// Place this file at:  lib/widgets/review_section.dart
//
// Then add it inside your HomeScreen Column:
//
//   import '../widgets/review_section.dart';
//
//   // Inside your Column:
//   const ReviewSection(),