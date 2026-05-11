import 'package:flutter/material.dart';

class AiEraSection extends StatelessWidget {
  const AiEraSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: const Color(0xFF22013A),
        borderRadius: BorderRadius.circular(24),
      ),
      child: isMobile
          ? _buildMobileLayout(context)
          : _buildDesktopLayout(context),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(child: _buildContent()),
        const SizedBox(width: 40),
        _buildImage(),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      children: [
        _buildContent(),
        const SizedBox(height: 24),
        _buildImage(),
      ],
    );
  }

  Widget _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Reward your industry with a Self-paced AI Master from iTechSkill",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: Colors.white,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 14),
        const Text(
          "From iTechSkill very personal Pro Plan — you can take exclusive content, created by AI's industry leaders!",
          style: TextStyle(
            fontSize: 14,
            color: Colors.white70,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 20),

        // Feature list
        ...[
          "Master Cutting-Edge AI Technologies",
          "Pass the Qualifying Tests of IT Industry",
          "Target AI Mentors with a Brain",
          "Accelerate Your Career Climbs in Technology",
        ].map((feature) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  const Icon(Icons.check,
                      color: Color(0xFFF9F493), size: 16),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      feature,
                      style: const TextStyle(
                          color: Colors.white, fontSize: 14),
                    ),
                  ),
                ],
              ),
            )),

        const SizedBox(height: 20),

        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFF9F493),
            foregroundColor: const Color(0xFF22013A),
            padding:
                const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
            elevation: 0,
          ),
          child: const Text(
            "Start Your Journey",
            style:
                TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
          ),
        ),

        const SizedBox(height: 14),
        RichText(
          text: const TextSpan(
            text: "Starting at ",
            style: TextStyle(color: Colors.white70, fontSize: 14),
            children: [
              TextSpan(
                text: "\$9.00",
                style: TextStyle(
                  color: Color(0xFFF9F493),
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              TextSpan(text: "/month"),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildImage() {
    return Container(
      width: 280,
      height: 240,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
        border:
            Border.all(color: Colors.white.withOpacity(0.2), width: 2),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Image.asset(
          'assets/images/aii.webp',
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => const Center(
            child: Text(
              "iTechSkill AI",
              style: TextStyle(color: Colors.white60, fontSize: 16),
            ),
          ),
        ),
      ),
    );
  }
}
