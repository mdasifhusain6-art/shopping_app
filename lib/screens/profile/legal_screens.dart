import 'package:flutter/material.dart';

/// A combined file containing all static legal screens (Terms, Privacy, Refund)
/// utilizing a shared reusable layout builder.
// Ye ek single file hai jisme Terms, Privacy aur Refund policy pages ek common reusable layout template (_LegalScreenLayout) se banaye gaye hain
// ─── Terms & Conditions ──────────────────────────────────────────────────────
class TermsConditionsScreen extends StatelessWidget {
  const TermsConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _LegalScreenLayout(
      title: 'Terms & Conditions',
      contentSections: [
        {
          'header': '1. Introduction',
          'body': 'Welcome to ShopLux. By accessing our app, you agree to be bound by these terms. These terms govern your use of our premium tech e-commerce platform.'
        },
        {
          'header': '2. Intellectual Property Rights',
          'body': 'Under these terms, ShopLux and/or its licensors own all the intellectual property rights and materials contained in this App. You are granted a limited license only for purposes of viewing the material.'
        },
        {
          'header': '3. User Restrictions',
          'body': 'You are specifically restricted from publishing any app material in any other media, selling, sublicensing, and/or otherwise commercializing any app material.'
        },
        {
          'header': '4. Variation of Terms',
          'body': 'ShopLux is permitted to revise these terms at any time as it sees fit, and by using this app you are expected to review these terms on a regular basis.'
        },
      ],
    );
  }
}

// ─── Privacy Policy ─────────────────────────────────────────────────────────
class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _LegalScreenLayout(
      title: 'Privacy Policy',
      contentSections: [
        {
          'header': '1. Data Collection',
          'body': 'We collect information you provide directly to us when you create an account, make a purchase, or contact customer support. This includes your name, email, and shipping address.'
        },
        {
          'header': '2. Data Usage',
          'body': 'We use the information we collect to provide, maintain, and improve our services, process transactions, send related information including confirmations and invoices.'
        },
        {
          'header': '3. Information Sharing',
          'body': 'We do not sell your personal information. We may share information with third-party vendors, consultants, and service providers who need access to such information to carry out work on our behalf.'
        },
      ],
    );
  }
}

// ─── Refund Policy ──────────────────────────────────────────────────────────
class RefundPolicyScreen extends StatelessWidget {
  const RefundPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _LegalScreenLayout(
      title: 'Refund Policy',
      contentSections: [
        {
          'header': '1. Return Window',
          'body': 'You have 30 calendar days to return an item from the date you received it. To be eligible for a return, your item must be unused and in the same condition that you received it.'
        },
        {
          'header': '2. Refunds Process',
          'body': 'Once we receive your item, we will inspect it and notify you. If your return is approved, we will initiate a refund to your credit card (or original method of payment).'
        },
        {
          'header': '3. Shipping Costs',
          'body': 'You will be responsible for paying for your own shipping costs for returning your item. Shipping costs are non-refundable. If you receive a refund, the cost of return shipping will be deducted.'
        },
      ],
    );
  }
}

// ─── Shared Layout Widget ───────────────────────────────────────────────────

// Ye shared Private Layout Widget in teeno legal screens ko ek consistent padding, appbar, aur structural text style me bind karta hai
class _LegalScreenLayout extends StatelessWidget {
  final String title;
  final List<Map<String, String>> contentSections;

  const _LegalScreenLayout({
    required this.title,
    required this.contentSections,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF13171E),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: contentSections.map((section) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    section['header']!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    section['body']!,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                      height: 1.6, // Readable line spacing per instructions
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
