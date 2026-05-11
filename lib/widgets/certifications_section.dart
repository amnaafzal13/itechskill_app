import 'package:flutter/material.dart';

class _CertItem {
  final String title;
  final String categories;
  final IconData icon;
  final Color brandColor;
  const _CertItem({
    required this.title,
    required this.categories,
    required this.icon,
    required this.brandColor,
  });
}

const List<_CertItem> _certs = [
  _CertItem(
    title: 'Microsoft',
    categories: 'Cloud, Networking, Cybersecurity',
    icon: Icons.window_rounded,
    brandColor: Color(0xFF00A4EF),
  ),
  _CertItem(
    title: 'AWS',
    categories: 'Cloud, AI, Coding, Networking',
    icon: Icons.cloud_rounded,
    brandColor: Color(0xFFFF9900),
  ),
  _CertItem(
    title: 'PMI',
    categories: 'Project & Program Management',
    icon: Icons.assignment_turned_in_rounded,
    brandColor: Color(0xFF003087),
  ),
];

class CertificationsSection extends StatelessWidget {
  const CertificationsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2A043B), Color(0xFF868528)],
          stops: [0.2, 1.0],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: isMobile ? _mobile(context) : _desktop(context),
    );
  }

  Widget _desktop(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(child: _textBlock(context)),
        const SizedBox(width: 40),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: _certs
              .map((c) => Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: SizedBox(width: 160, child: _CertCard(item: c)),
                  ))
              .toList(),
        ),
      ],
    );
  }

  Widget _mobile(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _textBlock(context),
        const SizedBox(height: 24),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: _certs
              .map((c) => SizedBox(width: 150, child: _CertCard(item: c)))
              .toList(),
        ),
      ],
    );
  }

  Widget _textBlock(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Get certified and advance your career',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: Colors.white,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 14),
        const Text(
          'Perform well in certifications with expert training, '
          'in-depth practice tests, and special deals on vouchers.',
          style: TextStyle(fontSize: 14, color: Colors.white70, height: 1.6),
        ),
        const SizedBox(height: 16),
        GestureDetector(
          onTap: () => Navigator.pushNamed(context, '/courses'),
          child: const Text(
            'Explore all certifications →',
            style: TextStyle(
              color: Color(0xFFF9F493),
              fontWeight: FontWeight.w700,
              fontSize: 14,
              decoration: TextDecoration.underline,
              decorationColor: Color(0xFFF9F493),
            ),
          ),
        ),
      ],
    );
  }
}

class _CertCard extends StatelessWidget {
  final _CertItem item;
  const _CertCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 72,
            width: double.infinity,
            decoration: BoxDecoration(
              color: item.brandColor.withOpacity(0.08),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: item.brandColor.withOpacity(0.2)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item.icon, color: item.brandColor, size: 30),
                const SizedBox(height: 4),
                Text(
                  item.title,
                  style: TextStyle(
                    color: item.brandColor,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            item.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: Color(0xFF2D2F31),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            item.categories,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF6A6F73),
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/courses'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2D2F31),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4)),
                elevation: 0,
              ),
              child: const Text(
                'Explore',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}