import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

// ─── SEGMENT DATA ────────────────────────────────────────────────────────────

class _Segment {
  final String label;
  final Color color;
  const _Segment(this.label, this.color);
}

const List<_Segment> _segments = [
  _Segment("10%", Color(0xFFF4A261)),
  _Segment("15%", Color(0xFFA8D5A2)),
  _Segment("20%", Color(0xFF57CC99)),
  _Segment("30%", Color(0xFF80ED99)),
  _Segment("50%", Color(0xFFC77DFF)),
  _Segment("40%", Color(0xFFA2D2FF)),
  _Segment("60%", Color(0xFFC9B1FF)),
  _Segment("70%", Color(0xFFF28482)),
];

const int _winnerIndex = 2; // "20%" segment
const double _segmentAngle = 360.0 / 8; // 45°

// ─── WHEEL PAINTER ───────────────────────────────────────────────────────────

class _WheelPainter extends CustomPainter {
  final double rotation; // degrees

  const _WheelPainter(this.rotation);

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final radius = cx - 10;
    final paint = Paint();

    // Outer shadow ring
    paint
      ..color = Colors.black.withOpacity(0.12)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(cx, cy), radius + 6, paint);

    // Segments
    for (int i = 0; i < _segments.length; i++) {
      final seg = _segments[i];
      final startAngle =
          (i * _segmentAngle - 90 + rotation) * pi / 180;
      final sweepAngle = _segmentAngle * pi / 180;

      // Fill
      paint
        ..color = seg.color
        ..style = PaintingStyle.fill;
      final path = Path()
        ..moveTo(cx, cy)
        ..arcTo(
          Rect.fromCircle(center: Offset(cx, cy), radius: radius),
          startAngle,
          sweepAngle,
          false,
        )
        ..close();
      canvas.drawPath(path, paint);

      // Stroke
      paint
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2;
      canvas.drawPath(path, paint);

      // Label text
      canvas.save();
      canvas.translate(cx, cy);
      canvas.rotate(startAngle + sweepAngle / 2);

      final tp = TextPainter(
        text: TextSpan(
          text: seg.label,
          style: const TextStyle(
            color: Color(0xFF1A1A2E),
            fontSize: 14,
            fontWeight: FontWeight.w800,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      tp.paint(canvas, Offset(radius - 40 - tp.width, -tp.height / 2));
      canvas.restore();
    }

    // Center circle
    paint
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(cx, cy), 52,
        paint..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4));
    paint.maskFilter = null;
    canvas.drawCircle(Offset(cx, cy), 52, paint..color = Colors.white);

    // Center "Spin" text
    final spinTp = TextPainter(
      text: const TextSpan(
        text: "Spin",
        style: TextStyle(
          color: Color(0xFF13032E),
          fontSize: 16,
          fontWeight: FontWeight.w800,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    spinTp.paint(
      canvas,
      Offset(cx - spinTp.width / 2, cy - spinTp.height / 2),
    );
  }

  @override
  bool shouldRepaint(_WheelPainter old) => old.rotation != rotation;
}

// ─── SPINNER POPUP ───────────────────────────────────────────────────────────

class SpinnerPopup extends StatefulWidget {
  final VoidCallback onClose;

  /// Optional: pass your own list of diploma/course titles.
  /// If null, a demo list is used.
  final List<String>? diplomas;

  const SpinnerPopup({
    super.key,
    required this.onClose,
    this.diplomas,
  });

  @override
  State<SpinnerPopup> createState() => _SpinnerPopupState();
}

enum _Phase { wheel, result }

class _SpinnerPopupState extends State<SpinnerPopup>
    with SingleTickerProviderStateMixin {
  _Phase _phase = _Phase.wheel;
  bool _spinning = false;
  double _rotation = 0; // degrees
  double _startRotation = 0;

  // Result phase
  final TextEditingController _searchCtrl = TextEditingController();
  String? _selectedDiploma;
  String _searchQuery = "";

  late AnimationController _pulseCtrl;
  late Animation<double> _pulseAnim;

  // Demo diplomas (replace with API data)
  late List<String> _allDiplomas;

  @override
  void initState() {
    super.initState();
    _allDiplomas = widget.diplomas ??
        [
          "Diploma in Data Science & Machine Learning",
          "Diploma in AI Engineering",
          "Diploma in Full Stack Web Development",
          "Diploma in Cloud Computing (AWS)",
          "Diploma in Digital Marketing",
          "Diploma in Graphic Design & UX",
          "Diploma in Cybersecurity",
          "Diploma in Project Management (PMP)",
          "Diploma in Mobile App Development",
          "Diploma in SEO & Content Marketing",
        ];

    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);

    _pulseAnim = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut),
    );

    _searchCtrl.addListener(() {
      setState(() => _searchQuery = _searchCtrl.text);
    });
  }

  @override
  void dispose() {
    _pulseCtrl.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  List<String> get _filtered => _allDiplomas
      .where((d) => d.toLowerCase().contains(_searchQuery.toLowerCase()))
      .toList();

  // ── Spin logic ──────────────────────────────────────────────────────────────
  void _handleSpin() {
    if (_spinning) return;
    setState(() => _spinning = true);

    final winnerCenter =
        _winnerIndex * _segmentAngle + _segmentAngle / 2;
    final extraSpins = 5 + Random().nextInt(3); // 5–7 full rotations
    final targetAngle =
        extraSpins * 360.0 + (360 - winnerCenter);

    final startRot = _startRotation;
    final endRot = startRot + targetAngle;
    const duration = Duration(milliseconds: 3500);
    final startTime = DateTime.now();

    Timer.periodic(const Duration(milliseconds: 16), (timer) {
      final elapsed = DateTime.now().difference(startTime);
      final progress =
          (elapsed.inMilliseconds / duration.inMilliseconds).clamp(0.0, 1.0);
      // Ease out cubic
      final eased = 1 - pow(1 - progress, 3).toDouble();
      final currentRot = startRot + (endRot - startRot) * eased;

      setState(() => _rotation = currentRot % 360);

      if (progress >= 1.0) {
        timer.cancel();
        _startRotation = endRot % 360;
        setState(() {
          _rotation = _startRotation;
          _spinning = false;
        });
        Future.delayed(const Duration(milliseconds: 400), () {
          if (mounted) setState(() => _phase = _Phase.result);
        });
      }
    });
  }

  // ── Apply discount ──────────────────────────────────────────────────────────
  void _handleApply() {
    if (_selectedDiploma == null) return;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text("🎉 Discount Applied!",
            style: TextStyle(fontWeight: FontWeight.w800)),
        content: Text(
          '20% discount applied to:\n"$_selectedDiploma"\n\nOur team will contact you shortly!',
          style: const TextStyle(fontSize: 14, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              widget.onClose();
            },
            child: const Text("OK",
                style: TextStyle(
                    color: Color(0xFF7C3AED), fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  // ─── BUILD ──────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onClose, // tap overlay to dismiss
      child: AnimatedOpacity(
        opacity: 1,
        duration: const Duration(milliseconds: 300),
        child: Container(
          color: Colors.black.withOpacity(0.65),
          alignment: Alignment.center,
          padding: const EdgeInsets.all(16),
          child: GestureDetector(
            onTap: () {}, // prevent dismiss when tapping modal
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 350),
              constraints: const BoxConstraints(maxWidth: 480),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 64,
                    offset: Offset(0, 24),
                  )
                ],
              ),
              child: Stack(
                children: [
                  // Scrollable content
                  SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                    child: _phase == _Phase.wheel
                        ? _buildWheelPhase()
                        : _buildResultPhase(),
                  ),

                  // Close button
                  Positioned(
                    top: 12,
                    right: 12,
                    child: _CloseButton(onTap: widget.onClose),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ── WHEEL PHASE ─────────────────────────────────────────────────────────────
  Widget _buildWheelPhase() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Header
        const Text("🎯", style: TextStyle(fontSize: 32)),
        const SizedBox(height: 8),
        const Text(
          "Try Your Luck — Spin the Wheel & Grab Your Discount!",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: Color(0xFF13032E),
            height: 1.3,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          "Tap the center of the wheel to spin",
          style: TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
        ),
        const SizedBox(height: 16),

        // Pointer + Wheel
        Column(
          children: [
            const Text(
              "▼",
              style: TextStyle(
                fontSize: 28,
                color: Color(0xFF13032E),
                shadows: [Shadow(color: Colors.black38, blurRadius: 4)],
              ),
            ),
            const SizedBox(height: 4),
            GestureDetector(
              onTapDown: (details) {
                // Only spin if tap is near center circle (radius ~52)
                final wheelSize = 300.0;
                final center = Offset(wheelSize / 2, wheelSize / 2);
                final tapPos = details.localPosition;
                final dist = (tapPos - center).distance;
                if (dist <= 56) _handleSpin();
              },
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.18),
                      blurRadius: 32,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: CustomPaint(
                  size: const Size(300, 300),
                  painter: _WheelPainter(_rotation),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),

        // Hint text
        _spinning
            ? FadeTransition(
                opacity: _pulseAnim,
                child: const Text(
                  "🌀 Spinning... good luck!",
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF7C3AED),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              )
            : RichText(
                textAlign: TextAlign.center,
                text: const TextSpan(
                  style: TextStyle(
                      fontSize: 13, color: Color(0xFF6B7280)),
                  children: [
                    TextSpan(text: "👆 Tap "),
                    TextSpan(
                      text: "Spin",
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),
                    TextSpan(text: " in the center to try your luck!"),
                  ],
                ),
              ),
        const SizedBox(height: 8),
      ],
    );
  }

  // ── RESULT PHASE ────────────────────────────────────────────────────────────
  Widget _buildResultPhase() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Congrats header
        const Text("🎉", style: TextStyle(fontSize: 40)),
        const SizedBox(height: 6),
        const Text(
          "Congratulations!",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: Color(0xFF111827),
          ),
        ),
        const SizedBox(height: 4),
        RichText(
          textAlign: TextAlign.center,
          text: const TextSpan(
            style: TextStyle(fontSize: 14, color: Color(0xFF4B5563)),
            children: [
              TextSpan(text: "You unlocked a "),
              TextSpan(
                text: "20%",
                style: TextStyle(
                  color: Color(0xFF7C3AED),
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                ),
              ),
              TextSpan(text: " discount. Pick a course."),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Search input
        TextField(
          controller: _searchCtrl,
          autofocus: true,
          style: const TextStyle(fontSize: 14, color: Color(0xFF111827)),
          decoration: InputDecoration(
            hintText: "Search courses...",
            hintStyle: const TextStyle(color: Color(0xFF9CA3AF)),
            prefixIcon:
                const Icon(Icons.search, color: Color(0xFF9CA3AF), size: 20),
            filled: true,
            fillColor: const Color(0xFFF9FAFB),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide:
                  const BorderSide(color: Color(0xFFE5E7EB), width: 1.5),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide:
                  const BorderSide(color: Color(0xFFE5E7EB), width: 1.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide:
                  const BorderSide(color: Color(0xFF7C3AED), width: 1.5),
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Diploma list
        SizedBox(
          height: 280,
          child: _filtered.isEmpty
              ? const Center(
                  child: Text(
                    "No courses found.",
                    style: TextStyle(
                        fontSize: 13, color: Color(0xFF9CA3AF)),
                  ),
                )
              : ListView.separated(
                  itemCount: _filtered.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, i) {
                    final diploma = _filtered[i];
                    final selected = _selectedDiploma == diploma;
                    return GestureDetector(
                      onTap: () =>
                          setState(() => _selectedDiploma = diploma),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 12),
                        decoration: BoxDecoration(
                          color: selected
                              ? const Color(0xFFF5F3FF)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: selected
                                ? const Color(0xFF7C3AED)
                                : const Color(0xFFE5E7EB),
                            width: selected ? 1.5 : 1.5,
                          ),
                          boxShadow: selected
                              ? [
                                  BoxShadow(
                                    color: const Color(0xFF7C3AED)
                                        .withOpacity(0.15),
                                    blurRadius: 8,
                                  )
                                ]
                              : [],
                        ),
                        child: Row(
                          children: [
                            // Radio circle
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              width: 18,
                              height: 18,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: selected
                                      ? const Color(0xFF7C3AED)
                                      : const Color(0xFFD1D5DB),
                                  width: 2,
                                ),
                                color: selected
                                    ? const Color(0xFF7C3AED)
                                    : Colors.white,
                              ),
                              child: selected
                                  ? const Center(
                                      child: Icon(Icons.check,
                                          color: Colors.white, size: 11),
                                    )
                                  : null,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                diploma,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF374151),
                                  fontWeight: FontWeight.w500,
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
        const SizedBox(height: 14),

        // Footer buttons
        const Divider(color: Color(0xFFF3F4F6), height: 1),
        const SizedBox(height: 14),
        Row(
          children: [
            // Not now
            Expanded(
              flex: 1,
              child: OutlinedButton(
                onPressed: widget.onClose,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: const BorderSide(
                      color: Color(0xFFE5E7EB), width: 1.5),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  foregroundColor: const Color(0xFF6B7280),
                ),
                child: const Text(
                  "Not now",
                  style: TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ),
            ),
            const SizedBox(width: 10),
            // Apply button
            Expanded(
              flex: 2,
              child: AnimatedOpacity(
                opacity: _selectedDiploma != null ? 1.0 : 0.5,
                duration: const Duration(milliseconds: 200),
                child: GestureDetector(
                  onTap: _selectedDiploma != null ? _handleApply : null,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      gradient: _selectedDiploma != null
                          ? const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Color(0xFF13032E),
                                Color(0xFF7C3AED),
                              ],
                            )
                          : null,
                      color: _selectedDiploma == null
                          ? const Color(0xFFD1D5DB)
                          : null,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: _selectedDiploma != null
                          ? [
                              BoxShadow(
                                color: const Color(0xFF7C3AED)
                                    .withOpacity(0.35),
                                blurRadius: 14,
                                offset: const Offset(0, 4),
                              )
                            ]
                          : [],
                    ),
                    child: const Center(
                      child: Text(
                        "Apply 20% to selected",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
      ],
    );
  }
}

// ─── CLOSE BUTTON ────────────────────────────────────────────────────────────

class _CloseButton extends StatefulWidget {
  final VoidCallback onTap;
  const _CloseButton({required this.onTap});

  @override
  State<_CloseButton> createState() => _CloseButtonState();
}

class _CloseButtonState extends State<_CloseButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _hovered
                ? const Color(0xFFE5E7EB)
                : const Color(0xFFF3F4F6),
          ),
          child: Center(
            child: Text(
              "✕",
              style: TextStyle(
                fontSize: 14,
                color: _hovered
                    ? const Color(0xFF111111)
                    : const Color(0xFF6B7280),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─── HOW TO USE ───────────────────────────────────────────────────────────────
//
// 1. Place this file at:  lib/widgets/spinner_popup.dart
//
// 2. Show the popup from any screen:
//
//    bool _showSpinner = true;
//
//    @override
//    Widget build(BuildContext context) {
//      return Scaffold(
//        body: Stack(
//          children: [
//            YourMainContent(),
//            if (_showSpinner)
//              SpinnerPopup(
//                onClose: () => setState(() => _showSpinner = false),
//                diplomas: myDiplomasFromApi, // optional
//              ),
//          ],
//        ),
//      );
//    }
//
// 3. To load diplomas from your API, fetch them and pass via `diplomas:` param.