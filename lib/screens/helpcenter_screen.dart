import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({Key? key}) : super(key: key);

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2A043B),
        title: const Text('Help Center', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeroSection(),
            _buildCategoriesSection(context),
            _buildContactSupportSection(context),
            _buildFaqSection(),
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  // ─── Hero Section ───────────────────────────────
  Widget _buildHeroSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2A043B), Color(0xFF868528)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.headset_mic, color: Color(0xFFF9F493), size: 48),
          const SizedBox(height: 16),
          const Text(
            'Help Center',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Warehouse of Accelerated Learning and Knowledge',
            style: TextStyle(
              color: Color(0xFFF9F493),
              fontSize: 14,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Having trouble enrolling, paying or accessing courses? Get answers to common questions in our Help Center. Can\'t find what you need? Reach out to our support team for custom guidance.',
            style: TextStyle(
              color: Colors.white,
              fontSize: 13,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  // ─── Categories Section ──────────────────────────
  Widget _buildCategoriesSection(BuildContext context) {
    final categories = [
      {
        'title': 'Get Started',
        'icon': Icons.school,
        'items': [
          {
            'question': 'Registration Process',
            'answer':
                'Choose any one course listed, click on "add to cart" and pay by bank transfer or EasyPaisa/JazzCash. Your dashboard will be available to you immediately once payment is confirmed.',
            'icon': Icons.add_shopping_cart,
          },
          {
            'question': 'Free Trials',
            'answer':
                'No credit card required. Enroll in the 1st module of all the courses for free to glimpse through our teaching fashion.',
            'icon': Icons.access_time,
          },
          {
            'question': 'Account Registration',
            'answer':
                'Sign up with your email and password. Authenticate using the confirmation link sent to your email.',
            'icon': Icons.person_add,
          },
        ],
      },
      {
        'title': 'Course Access & Learning',
        'icon': Icons.menu_book,
        'items': [
          {
            'question': 'Dashboard Login',
            'answer':
                'Access your dashboard at itechskill.com/login. Forgot password? Click on the "Reset Password" link in login page.',
            'icon': Icons.lock,
          },
          {
            'question': 'Payment Options',
            'answer':
                'Select from 3 to 6 months EMI based on the offer amount and product being offered. Contact itechskill6@gmail.com for installment arrangements.',
            'icon': Icons.credit_card,
          },
          {
            'question': 'Receipts & Invoices',
            'answer':
                'Access payment receipts and course invoices straight from the profile tab on your dashboard.',
            'icon': Icons.receipt_long,
          },
        ],
      },
      {
        'title': 'Technical Support',
        'icon': Icons.settings,
        'items': [
          {
            'question': 'Enrollment Issues',
            'answer':
                'If you are having problems enrolling in the course please clear your browser\'s cache or try a different browser. Contact support if problems persist.',
            'icon': Icons.desktop_windows,
          },
          {
            'question': 'Contact Support',
            'answer':
                'Get immediate assistance from our technical support team.',
            'icon': Icons.headset_mic,
            'contactInfo': {
              'phone': '+92 330 8889990',
              'email': 'itechskill6@gmail.com',
              'phoneLink': 'tel:+923308889990',
              'emailLink': 'mailto:itechskill6@gmail.com',
            },
          },
          {
            'question': 'Platform Troubleshooting',
            'answer':
                'If it is a technical problem, please check your stable network connection, update your browser, and disable conflicting extensions.',
            'icon': Icons.desktop_windows,
          },
        ],
      },
    ];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          const Text(
            'Browse Help Topics',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Color(0xFF22013A),
            ),
          ),
          const SizedBox(height: 16),
          ...categories.map((cat) => _buildCategoryCard(cat, context)).toList(),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(
      Map<String, dynamic> category, BuildContext context) {
    final items = category['items'] as List<Map<String, dynamic>>;
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Card Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF22013A),
                  Color(0xFF8E5203),
                  Color(0xFFF9F493),
                ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(14),
                topRight: Radius.circular(14),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    category['icon'] as IconData,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    category['title'] as String,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Card Content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: items.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                return Column(
                  children: [
                    _buildFaqItem(item, context),
                    if (index < items.length - 1)
                      const Divider(height: 24, color: Color(0xFFF0F0F0)),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFaqItem(
      Map<String, dynamic> item, BuildContext context) {
    final contactInfo =
        item['contactInfo'] as Map<String, dynamic>?;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFF22013A).withOpacity(0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                item['icon'] as IconData,
                color: const Color(0xFF22013A),
                size: 18,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                item['question'] as String,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF22013A),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.only(left: 48),
          child: Text(
            item['answer'] as String,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey[600],
              height: 1.6,
            ),
          ),
        ),
        // Contact info links
        if (contactInfo != null) ...[
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 48),
            child: Wrap(
              spacing: 10,
              runSpacing: 8,
              children: [
                _buildContactInfoChip(
                  icon: Icons.phone,
                  label: contactInfo['phone'] as String,
                  url: contactInfo['phoneLink'] as String,
                ),
                _buildContactInfoChip(
                  icon: Icons.email,
                  label: contactInfo['email'] as String,
                  url: contactInfo['emailLink'] as String,
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildContactInfoChip({
    required IconData icon,
    required String label,
    required String url,
  }) {
    return GestureDetector(
      onTap: () => _launchUrl(url),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFFF8F9FF),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: const Color(0xFFE0E7FF)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: const Color(0xFF22013A)),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF22013A),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Contact Support Section ─────────────────────
  Widget _buildContactSupportSection(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Still Stuck? Contact Support',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Color(0xFF22013A),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Our customer service team is at your service 24/7 for any questions you may have or issues you want to resolve.',
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey[600],
              height: 1.6,
            ),
          ),
          const SizedBox(height: 20),
          // WhatsApp Card
          _buildContactCard(
            icon: Icons.chat,
            iconColor: const Color(0xFF25D366),
            title: 'WhatsApp Support',
            description: 'Instant messaging support available',
            details: '+92 330 8889990',
            detailsUrl: 'https://wa.me/923308889990',
            actionLabel: 'Chat Now',
            actionUrl: 'https://wa.me/923308889990',
          ),
          const SizedBox(height: 14),
          // Email Card
          _buildContactCard(
            icon: Icons.email,
            iconColor: const Color(0xFF22013A),
            title: 'Email Support',
            description: 'Detailed inquiries and document submissions',
            details: 'itechskill6@gmail.com',
            detailsUrl: 'mailto:itechskill6@gmail.com',
            actionLabel: 'Send Email',
            actionUrl: 'mailto:itechskill6@gmail.com',
          ),
        ],
      ),
    );
  }

  Widget _buildContactCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String description,
    required String details,
    required String detailsUrl,
    required String actionLabel,
    required String actionUrl,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: iconColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF22013A),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () => _launchUrl(detailsUrl),
            child: Text(
              details,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF22013A),
                decoration: TextDecoration.underline,
                decorationColor: Color(0xFF22013A),
              ),
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () => _launchUrl(actionUrl),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF22013A),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    actionLabel,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.arrow_forward,
                      color: Colors.white, size: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── FAQ Section ─────────────────────────────────
  Widget _buildFaqSection() {
    final faqItems = [
      {
        'question': 'How do I reset my password?',
        'answer':
            'On the login page it says "Forgot Password". Please type your registered email to reset your password.',
      },
      {
        'question': 'Are courses accessible on mobile?',
        'answer':
            'Yes, all our courses are completely responsive and will work on your smart phone, tablet or desktop.',
      },
      {
        'question': 'What payment methods are accepted?',
        'answer':
            'We take bank transfer, JazzCash, EasyPaisa and all major credit/debit cards.',
      },
      {
        'question': 'How long will I have access to the course?',
        'answer':
            'You receive all enrolled courses from now until the end of time as well as future updates and content.',
      },
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Frequently Asked Questions',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Color(0xFF22013A),
            ),
          ),
          const SizedBox(height: 14),
          ...faqItems.map((item) => _buildFaqCard(item)).toList(),
        ],
      ),
    );
  }

  Widget _buildFaqCard(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item['question'] as String,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF22013A),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            item['answer'] as String,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey[600],
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  // ─── Footer ──────────────────────────────────────
  Widget _buildFooter() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      color: const Color(0xFF22013A),
      child: Column(
        children: [
          const Text(
            'iTechSkill',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Empowering learners with industry-ready skills.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white60, fontSize: 13),
          ),
          const SizedBox(height: 16),
          const Divider(color: Colors.white24),
          const SizedBox(height: 12),
          const Text(
            '© 2026 iTechSkill. All rights reserved.',
            style: TextStyle(color: Colors.white38, fontSize: 12),
          ),
        ],
      ),
    );
  }
}