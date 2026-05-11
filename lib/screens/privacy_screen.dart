import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class PrivacyScreen extends StatefulWidget {
  const PrivacyScreen({super.key});

  @override
  State<PrivacyScreen> createState() => _PrivacyScreenState();
}

class _PrivacyScreenState extends State<PrivacyScreen> {
  final List<Map<String, dynamic>> sections = [
    {
      "id": 1,
      "title": "Information We Collect",
      "icon": Icons.security,
      "items": [
        "Name and contact details",
        "Email and phone number",
        "Course enrollment data",
        "Payment-related information",
        "Learning progress and achievements",
        "Technical data (IP address, browser type)",
        "Communication preferences",
      ],
      "color": const Color(0xFF22013a),
    },
    {
      "id": 2,
      "title": "How We Use Your Information",
      "icon": Icons.show_chart,
      "items": [
        "Enable access to content, courses and learning resources",
        "Issue certificates, and keep them updated on their progress.",
        "Enhance our services and experience on the platform.",
        "Oversee communication and customer support",
        "Process payments and transactions",
        "Distribute critical change notices and announcements",
        "Personalize learning recommendations",
      ],
      "color": const Color(0xFF8e5203),
    },
    {
      "id": 3,
      "title": "Data Protection",
      "icon": Icons.shield,
      "items": [
        "We take reasonable security measures to safeguard your information",
        "Data is stored and transmitted using several levels of encryption.",
        "Regular security checks and updates",
        "Restricted access to personal data",
        "Without visitor consent we never disclose personal information to third parties.",
        "Data retention in accordance with legal obligations",
        "Access and control Over your data",
      ],
      "color": const Color(0xFF22013a),
    },
    {
      "id": 4,
      "title": "Cookies",
      "icon": Icons.cookie,
      "items": [
        "Cookies are used to improve user experience and analyze website traffic.",
        "Strictly necessary as they let you get around the website and use its features.",
        "Performance cookies for analytics",
        "Preference cookies for personalization",
        "You may be able to set your browser to block or delete cookies if you wish.",
        "Third party cookies for embedded content",
        "Public announcement of updates to the Cookie policy",
      ],
      "color": const Color(0xFF8e5203),
    },
    {
      "id": 5,
      "title": "Third-Party Services",
      "icon": Icons.handshake,
      "items": [
        "Payment gateways (Stripe, PayPal)",
        "Analytics services (Google Analytics)",
        "Email marketing platforms",
        "Learning management systems",
        "Customer support tools",
        "Cloud storage providers",
        "There is a different rules for each services",
      ],
      "color": const Color(0xFF22013a),
    },
    {
      "id": 6,
      "title": "Your Rights",
      "icon": Icons.check_circle,
      "items": [
        "Right to access personal data about you",
        "The right to correct inaccurate information",
        "Right to erasure of data",
        "Right to data portability",
        "Right to withdraw consent",
        "Right to lodge complaints",
        "You have the right to opt-out of marketing",
      ],
      "color": const Color(0xFF8e5203),
    },
  ];

  final List<Map<String, dynamic>> privacyPrinciples = [
    {
      "icon": Icons.lock,
      "title": "Transparency",
      "description":
          "We are transparent about how we receive and use your data",
      "color": const Color(0xFF22013a),
    },
    {
      "icon": Icons.security,
      "title": "Security",
      "description": "Enhanced security features to protect information",
      "color": const Color(0xFF8e5203),
    },
    {
      "icon": Icons.email,
      "title": "Consent",
      "description": "We obtain consent before collecting sensitive data",
      "color": const Color(0xFF22013a),
    },
    {
      "icon": Icons.credit_card,
      "title": "Minimal Data",
      "description":
          "We only gather data that is required to provide our services",
      "color": const Color(0xFF8e5203),
    },
  ];

  // ── Opens privacy policy on your website instead of broken local PDF ──────
  Future<void> _openPrivacyOnWeb() async {
    final Uri url = Uri.parse('https://itechskill.com/privacy-policy');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not open the privacy policy page.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _launchEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'itechskill6@gmail.com',
      queryParameters: {'subject': 'Privacy Policy Inquiry'},
    );
    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not launch email app'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D1B4E),
        title: const Text(
          'Privacy Policy',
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
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
              child: Column(
                children: [
                  const Icon(
                    Icons.privacy_tip,
                    size: 48,
                    color: Color(0xFFf9f493),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Privacy Policy',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'At iTechSkill, we care about your privacy. This Privacy Policy describes how we collect, use and store your personal information while providing you with the best learning experience.',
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

            // Introduction Section
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    'Our Commitment to Your Privacy',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2a043b),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'We are dedicated to safeguarding your personal information and being transparent about what information we collect. This policy describes how we process your data when you sign up to our platform, create courses or interact with our services.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Your trust and confidence are very important to us, and we ensure that any personal data is treated with respect and in accordance with all applicable laws.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            // Privacy Principles Section
            Container(
              color: const Color(0xFFf8f9ff),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 40),
              child: Column(
                children: [
                  const Text(
                    'Our Privacy Principles',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2a043b),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: privacyPrinciples.length,
                    itemBuilder: (context, index) {
                      final principle = privacyPrinciples[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.all(20),
                        child: Row(
                          children: [
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                color: principle["color"] as Color,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                principle["icon"] as IconData,
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    principle["title"] as String,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF22013a),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    principle["description"] as String,
                                    style: TextStyle(
                                      fontSize: 12,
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
                    },
                  ),
                ],
              ),
            ),

            // Main Content Sections
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: sections.map((section) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 24),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 12,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: section["color"] as Color,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(12),
                              topRight: Radius.circular(12),
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                section["icon"] as IconData,
                                color: Colors.white,
                                size: 24,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  section["title"] as String,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(12),
                              bottomRight: Radius.circular(12),
                            ),
                          ),
                          child: Column(
                            children: (section["items"] as List<String>).map((
                              item,
                            ) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 6,
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Icon(
                                      Icons.check_circle,
                                      color: Color(0xFF28a745),
                                      size: 16,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        item,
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
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),

            // Consent Section
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF2a043b), Color(0xFF868528)],
                ),
              ),
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Text(
                    'Your Consent',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFf8f9ff),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.95),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: const BoxDecoration(
                            color: Color(0xFF22013a),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.handshake,
                            color: Colors.white,
                            size: 32,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'By using the iTechSkills Platform, enrolling in a class, or otherwise engaging with any of our Services you agree and consent to the practices described in this Privacy Policy.',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[800],
                            height: 1.5,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: const BoxDecoration(
                            border: Border(
                              left: BorderSide(
                                color: Color(0xFF22013a),
                                width: 3,
                              ),
                            ),
                          ),
                          child: Text(
                            'If you have any questions or comments about this privacy policy, please contact our Privacy Team.',
                            style: TextStyle(
                              fontSize: 13,
                              fontStyle: FontStyle.italic,
                              color: Colors.grey[600],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Contact Section
            Container(
              color: const Color(0xFFf8f9ff),
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Text(
                    'Contact Our Privacy Team',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF22013a),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'If you have any questions about this Privacy Policy, or the practices of our Site, or your dealings with us please contact us at:',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16),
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
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.email,
                          color: Color(0xFF22013a),
                          size: 20,
                        ),
                        const SizedBox(width: 12),
                        GestureDetector(
                          onTap: _launchEmail,
                          child: const Text(
                            'itechskill6@gmail.com',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF22013a),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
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
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.notifications,
                          color: Color(0xFF22013a),
                          size: 20,
                        ),
                        SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Support Hours',
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                            ),
                            Text(
                              '24/7 - Always Available',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF22013a),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/contact');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF22013a),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            'Contact Support',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton(
                          // ── FIXED: opens website instead of broken local PDF ──
                          onPressed: _openPrivacyOnWeb,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFF22013a),
                            side: const BorderSide(
                              color: Color(0xFF22013a),
                              width: 1.5,
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            'View Online',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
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
}

