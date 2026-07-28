import 'package:flutter/material.dart';

class TermsPage extends StatelessWidget {
  const TermsPage({super.key});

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
              text: "TERMS OF SERVICE — PIP NEX AI\n\n",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const TextSpan(
              text: "Last Updated: December 2025\n\n",
            ),
            const TextSpan(
              text: "1. Acceptance of Terms\n",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(
              text:
                  "By accessing or using the Pip Nex Ai mobile application (“the App”), you agree to be bound by these Terms of Service. If you do not agree, you may not use the App.\n\n",
            ),
            const TextSpan(
              text: "2. Purpose of the App\n",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(
              text:
                  "Pip Nex Ai is designed to help users develop discipline, strategy consistency, and decision-making routines for trading. The App does not provide live market data, trading signals, or financial advice. All insights are educational and intended for personal development only.\n\n",
            ),
            const TextSpan(
              text: "3. No Financial Advice\n",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(
              text:
                  "Nothing in the App should be interpreted as financial, investment, or trading advice. Users are solely responsible for their trading decisions in real markets.\n\n",
            ),
            const TextSpan(
              text: "4. License to Use the App\n",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(
              text:
                  "Users receive a limited, non-transferable, revocable license to access the App for personal use.\n\nUsers may not copy, reverse engineer, redistribute, or misuse the App or its content.\n\nAny feedback provided to the App team may be used freely for improvements without compensation.\n\n",
            ),
            const TextSpan(
              text: "5. User Responsibilities\n",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(
              text:
                  "Users agree to:\n• Use the App for lawful and personal purposes only.\n• Provide accurate information when required.\n• Safeguard account credentials and access tokens.\n• Avoid actions that could disrupt or harm the App or its content.\n\n",
            ),
            const TextSpan(
              text: "6. Data and Privacy\n",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(
              text:
                  "The App stores user progress, routines, and app-related information to enhance the user experience. Personal data collection is minimized, and user information is never shared with third parties without consent. Users must comply with any applicable laws regarding personal data and privacy.\n\n",
            ),
            const TextSpan(
              text: "7. Subscription and Payments\n",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(
              text:
                  "Certain features require a subscription. Payments are processed through app stores and governed by their respective policies. Refunds and billing inquiries must be handled via the app store provider. Subscription fees are non-refundable except where legally required.\n\n",
            ),
            const TextSpan(
              text: "8. Updates\n",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(
              text:
                  "The App may be updated periodically, which may affect features or functionality. Continued use of the App after an update constitutes acceptance of the changes.\n\n",
            ),
            const TextSpan(
              text: "9. Limitation of Liability\n",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(
              text:
                  "Pip Nex Ai is not responsible for:\n• Any losses incurred in real trading.\n• Device malfunctions, network failures, or app errors.\n• Loss or corruption of user data caused by device or system issues.\nMaximum liability, if any, is limited to subscription fees paid in the last subscription period.\n\n",
            ),
            const TextSpan(
              text: "10. Termination\n",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(
              text:
                  "Accounts may be suspended or terminated for violating these Terms or misusing the App. Upon termination, users must cease access and delete all App content if applicable.\n\n",
            ),
            const TextSpan(
              text: "11. Governing Law\n",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(
              text:
                  "These Terms are governed by the laws of the country where Pip Nex Ai is incorporated. All disputes will be resolved in the courts of that jurisdiction.\n\n",
            ),
            const TextSpan(
              text: "12. Modifications\n",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(
              text:
                  "These Terms may be updated at any time. Continued use of the App after changes constitutes acceptance of the updated Terms.\n\n",
            ),
            const TextSpan(
              text: "13. Contact\n",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(
              text:
                  "For support or questions, contact the App support team through the app’s support section.\n\nThank you for using Pip Nex Ai and committing to disciplined, consistent trading development.\n",
            ),
          ],
        ),
      ),
    );
  }
}
