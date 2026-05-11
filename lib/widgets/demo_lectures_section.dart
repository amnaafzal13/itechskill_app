// lib/widgets/demo_lectures_section.dart
// ✅ No import from app_data.dart
// ✅ No import from navigation_helper.dart
// ✅ Data defined inline
// ✅ url_launcher used correctly
// ✅ PageView instead of AnimatedSlide (works on mobile)

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/services.dart';
// ─── DATA ─────────────────────────────────────────────────────────────────────

class _Lecture {
  final String title;
  final String description;
  final String link;
  final String thumbnail;

  const _Lecture({
    required this.title,
    required this.description,
    required this.link,
    required this.thumbnail,
  });
}

const List<_Lecture> _lectures = [
  _Lecture(
    title: "AI Artificial Intelligence",
    description: "Get the fundamentals of AI and how this field is being transformed.",
    link: "https://youtu.be/oTnR5x2KME0",
    thumbnail: "https://i.ytimg.com/vi/oTnR5x2KME0/hqdefault.jpg",
  ),
  _Lecture(
    title: "Data Science and Engineering",
    description: "Start out on a data scientist's journey with this full introductory course.",
    link: "https://youtu.be/e3LZNYqsJ_Q",
    thumbnail: "https://i.ytimg.com/vi/e3LZNYqsJ_Q/hqdefault.jpg",
  ),
  _Lecture(
    title: "Web Development",
    description: "Build responsive websites from scratch using modern technology.",
    link: "https://youtu.be/nSRCJGvRJ-o",
    thumbnail: "https://i.ytimg.com/vi/nSRCJGvRJ-o/hqdefault.jpg",
  ),
  _Lecture(
    title: "Graphic Designing",
    description: "The principles of graphic design and tools to make exquisite creations.",
    link: "https://youtu.be/h7CTU2NxJ6A",
    thumbnail: "https://i.ytimg.com/vi/h7CTU2NxJ6A/hqdefault.jpg",
  ),
  _Lecture(
    title: "Digital Marketing",
    description: "Learn online marketing strategies that you don't want to miss out on.",
    link: "https://youtu.be/QGdYlqEc0s8",
    thumbnail: "https://i.ytimg.com/vi/QGdYlqEc0s8/hqdefault.jpg",
  ),
  _Lecture(
    title: "Search Engine Optimization",
    description: "Use SEO techniques to raise your website's search engine rankings.",
    link: "https://youtu.be/vTJXbtQ9odY",
    thumbnail: "https://i.ytimg.com/vi/vTJXbtQ9odY/hqdefault.jpg",
  ),
];

// ─── URL LAUNCHER ─────────────────────────────────────────────────────────────

Future<void> _open(BuildContext context, String url) async {
  try {
    final uri = Uri.parse(url);
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not open: $url'),
          backgroundColor: Colors.red.shade700,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  } catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: Colors.red.shade700,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}

// ─── MAIN WIDGET ──────────────────────────────────────────────────────────────

class DemoLecturesSection extends StatefulWidget {
  const DemoLecturesSection({super.key});

  @override
  State<DemoLecturesSection> createState() => _DemoLecturesSectionState();
}

class _DemoLecturesSectionState extends State<DemoLecturesSection> {
  final PageController _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  int get _perPage {
    final w = MediaQuery.of(context).size.width;
    if (w <= 480) return 1;
    if (w <= 768) return 2;
    return 3;
  }

  int get _totalPages => (_lectures.length / _perPage).ceil();

  void _prev() {
    if (_page > 0) {
      _controller.previousPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }

  void _next() {
    if (_page < _totalPages - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        children: [
          // ── Header ──────────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                // Title row
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.play_circle_fill,
                        color: Color(0xFFFF0000), size: 28),
                    SizedBox(width: 10),
                    Text(
                      "Free Demo Classes",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1C1D1F),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Text(
                  "No obligations — see for yourself what our courses are like!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF6A6F73),
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 16),

                // YouTube channel button
                GestureDetector(
                  onTap: () => _open(context,
                      "https://www.youtube.com/@ArteAnalytics/playlists"),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF0000),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.play_circle_fill,
                            color: Colors.white, size: 18),
                        SizedBox(width: 8),
                        Text(
                          "See All Free Classes on YouTube",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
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

          const SizedBox(height: 20),

          // ── PageView carousel ────────────────────────────────────────────
          SizedBox(
            height: 295,
            child: PageView.builder(
              controller: _controller,
              itemCount: _totalPages,
              onPageChanged: (i) => setState(() => _page = i),
              itemBuilder: (context, pageIndex) {
                final start = pageIndex * _perPage;
                final end = (start + _perPage).clamp(0, _lectures.length);
                final pageLectures = _lectures.sublist(start, end);

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: pageLectures.map((lecture) {
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: _LectureCard(
                            title: lecture.title,
                            description: lecture.description,
                            thumbnail: lecture.thumbnail,
                            onTap: () => _open(context, lecture.link),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 16),

          // ── Dots + arrows ────────────────────────────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Left arrow
              _ArrowBtn(
                icon: Icons.chevron_left,
                enabled: _page > 0,
                onTap: _prev,
              ),
              const SizedBox(width: 12),

              // Dots
              Row(
                children: List.generate(_totalPages, (i) {
                  final active = i == _page;
                  return GestureDetector(
                    onTap: () => _controller.animateToPage(
                      i,
                      duration: const Duration(milliseconds: 350),
                      curve: Curves.easeInOut,
                    ),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: active ? 20 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: active
                            ? const Color(0xFF22013A)
                            : const Color(0xFFD1D7DC),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  );
                }),
              ),

              const SizedBox(width: 12),

              // Right arrow
              _ArrowBtn(
                icon: Icons.chevron_right,
                enabled: _page < _totalPages - 1,
                onTap: _next,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── ARROW BUTTON ─────────────────────────────────────────────────────────────

class _ArrowBtn extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  const _ArrowBtn({
    required this.icon,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          border: Border.all(color: const Color(0xFFD1D7DC)),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 6),
          ],
        ),
        child: Icon(
          icon,
          size: 22,
          color: enabled
              ? const Color(0xFF1C1D1F)
              : const Color(0xFF1C1D1F).withOpacity(0.3),
        ),
      ),
    );
  }
}

// ─── LECTURE CARD ─────────────────────────────────────────────────────────────
// NOTE: uses plain strings — no DemoLecture class needed

class _LectureCard extends StatelessWidget {
  final String title;
  final String description;
  final String thumbnail;
  final VoidCallback onTap;

  const _LectureCard({
    required this.title,
    required this.description,
    required this.thumbnail,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFD1D7DC)),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Thumbnail ─────────────────────────────────────────────────
            Stack(
              children: [
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Image.network(
                    thumbnail,
                    fit: BoxFit.cover,
                    loadingBuilder: (_, child, progress) {
                      if (progress == null) return child;
                      return Container(
                        color: const Color(0xFF22013A),
                        child: const Center(
                          child: CircularProgressIndicator(
                            color: Colors.white54,
                            strokeWidth: 2,
                          ),
                        ),
                      );
                    },
                    errorBuilder: (_, __, ___) => Container(
                      color: const Color(0xFF22013A),
                      child: const Center(
                        child: Icon(
                          Icons.play_circle_outline,
                          color: Colors.white54,
                          size: 40,
                        ),
                      ),
                    ),
                  ),
                ),
                // Play icon overlay — always visible
                Positioned.fill(
                  child: Container(
                    color: Colors.black.withOpacity(0.18),
                    child: const Center(
                      child: Icon(
                        Icons.play_circle_filled,
                        color: Colors.white,
                        size: 40,
                        shadows: [
                          Shadow(color: Colors.black38, blurRadius: 8),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // ── Content ───────────────────────────────────────────────────
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1C1D1F),
                        height: 1.4,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Expanded(
                      child: Text(
                        description,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF6A6F73),
                          height: 1.4,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Watch Now button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: onTap,
                        icon: const Icon(
                          Icons.play_arrow,
                          size: 16,
                          color: Colors.white,
                        ),
                        label: const Text(
                          "Watch Now",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                            color: Colors.white,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF22013A),
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                          elevation: 0,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}