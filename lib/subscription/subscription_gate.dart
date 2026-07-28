import 'package:flutter/material.dart';
import '../screens/trend_page.dart';
import 'subscription_overlay.dart';

class SubscriptionGate extends StatelessWidget {
  const SubscriptionGate({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        /// Trend / Analysis page is ALWAYS mounted
        const AnalysisScreen(),

        /// Subscription overlay ALWAYS placed on top
        SubscriptionOverlay(
          onSubscriptionVerified: () async {}, // empty async callback
        ),
      ],
    );
  }
}
