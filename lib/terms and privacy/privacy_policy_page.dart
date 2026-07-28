import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            height: 1.5,
          ),
          children: [
            const TextSpan(
              text: "PRIVACY POLICY — PIP NEX AI\n\n",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const TextSpan(
              text: "Last Updated: December 2025\n\n",
            ),
            const TextSpan(
              text: "1. Introduction\n",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(
              text:
                  "Pip Nex Ai (“the App”) values your privacy. This Privacy Policy explains how we collect, use, and protect your information when you use the App.\n\n",
            ),
            const TextSpan(
              text: "2. Information We Collect\n",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(
              text:
                  "We collect minimal personal data necessary to provide and improve the App, including:\n• Account and registration information\n• User progress, routines, and settings\n• Usage data for app performance and feature improvement\n\n",
            ),
            const TextSpan(
              text: "3. Use of Information\n",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(
              text:
                  "Your information is used to:\n• Provide and maintain App features\n• Personalize your experience\n• Improve App performance and functionality\n• Communicate updates and relevant support information\n\n",
            ),
            const TextSpan(
              text: "4. Data Sharing\n",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(
              text:
                  "We do not share your personal information with third parties without your consent, except as required by law or to comply with legal obligations.\n\n",
            ),
            const TextSpan(
              text: "5. Data Security\n",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(
              text:
                  "We implement reasonable technical and organizational measures to protect your information against unauthorized access, disclosure, alteration, or destruction. However, no method of transmission or storage is completely secure.\n\n",
            ),
            const TextSpan(
              text: "6. Data Retention\n",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(
              text:
                  "We retain your information only as long as necessary to provide services, comply with legal obligations, resolve disputes, and enforce agreements.\n\n",
            ),
            const TextSpan(
              text: "7. User Rights\n",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(
              text:
                  "You have the right to access, update, or request deletion of your personal data. Contact our support team for assistance with exercising these rights.\n\n",
            ),
            const TextSpan(
              text: "8. Cookies and Tracking\n",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(
              text:
                  "The App may use minimal tracking tools for performance and analytics. We do not use cookies for advertising or share tracking data with third parties.\n\n",
            ),
            const TextSpan(
              text: "9. Third-Party Services\n",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(
              text:
                  "The App may integrate with third-party services for payments and app functionality. These services have their own privacy policies, and we are not responsible for their practices.\n\n",
            ),
            const TextSpan(
              text: "10. Children’s Privacy\n",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(
              text:
                  "The App is not intended for children under 13 years of age. We do not knowingly collect personal information from children. If we become aware of such data, we will delete it promptly.\n\n",
            ),
            const TextSpan(
              text: "11. Changes to This Policy\n",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(
              text:
                  "We may update this Privacy Policy periodically. Continued use of the App after changes indicates your acceptance of the updated policy.\n\n",
            ),
            const TextSpan(
              text: "12. Contact\n",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(
              text:
                  "For questions or concerns regarding privacy, contact the App support team through the support section in the App.\n\nThank you for trusting Pip Nex Ai to protect your privacy while enhancing your trading development.\n",
            ),
          ],
        ),
      ),
    );
  }
}
