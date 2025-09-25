import 'package:flutter/material.dart';
import 'package:waterdeliveryapp/constants/constants.dart';
import 'package:waterdeliveryapp/widgets/headings/app_heading.dart';

class PrivacyPolicyView extends StatelessWidget {
  const PrivacyPolicyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
          children: [
            const AppHeading(text: "Privacy Policy"),
            const SizedBox(height: 10),
            Text("Last updated: August 13, 2025"),
            const SizedBox(height: 20),

            _buildSection(
              title: "1. Introduction",
              content:
                  "Welcome to Delivo. We are committed to protecting your privacy and ensuring that your personal information is handled securely and responsibly. This Privacy Policy explains how we collect, use, share, and protect your data when you use our water delivery app or website.",
            ),
            _buildSection(
              title: "2. Information We Collect",
              content:
                  "We collect the following types of information:\n\n"
                  "• Personal Information: Name, email address, phone number, and delivery address provided during registration or order placement.\n"
                  "• Order Information: Details of your orders, including product IDs, quantities, and total price.\n"
                  "• Device Information: Device token for push notifications and usage data (e.g., app interactions).\n"
                  "• Payment Information: We do not store payment details; these are handled by third-party payment processors.",
            ),
            _buildSection(
              title: "3. How We Use Your Information",
              content:
                  "We use your information to:\n\n"
                  "• Process and fulfill your water delivery orders.\n"
                  "• Send order confirmations and delivery updates via email or push notifications.\n"
                  "• Improve our app and services through analytics.\n"
                  "• Respond to customer inquiries and provide support.",
            ),
            _buildSection(
              title: "4. How We Share Your Information",
              content:
                  "We do not sell or rent your personal information. We may share your data with:\n\n"
                  "• Service Providers: Third-party services (e.g., payment processors, delivery partners) to fulfill orders.\n"
                  "• Legal Requirements: If required by law or to protect our rights.",
            ),
            _buildSection(
              title: "5. Data Security",
              content:
                  "We implement industry-standard security measures, including encryption and secure servers, to protect your data. However, no method of transmission over the internet is 100% secure.",
            ),
            _buildSection(
              title: "6. Your Rights",
              content:
                  "You have the right to:\n\n"
                  "• Access, update, or delete your personal information.\n"
                  "• Opt out of non-essential communications (e.g., marketing emails).\n"
                  "• Contact us at delivosupply@gmail.com to exercise these rights.",
            ),
            _buildSection(
              title: "7. Updates to This Policy",
              content:
                  "We may update this Privacy Policy from time to time. Changes will be posted in the app with an updated 'Last updated' date.",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required String content}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [Text(title), const SizedBox(height: 8), Text(content)],
      ),
    );
  }
}
