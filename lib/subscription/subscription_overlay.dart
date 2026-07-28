// lib/subscription/subscription_overlay.dart

import 'package:flutter/material.dart';
import '../navigation/navigation.dart';
import '../utils/navigation_flags.dart'; // import the shared flag

class SubscriptionOverlay extends StatelessWidget {
  final Future<void> Function() onSubscriptionVerified;

  const SubscriptionOverlay({
    super.key,
    required this.onSubscriptionVerified,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Block touches to the underlying Trend page
        const ModalBarrier(
          dismissible: false,
          color: Colors.transparent,
        ),

        // Overlay content
        Positioned.fill(
          child: Material(
            color: Colors.black.withOpacity(0.90),
            child: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.lock,
                    size: 96,
                    color: Colors.greenAccent,
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Premium Access Required',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 32),
                    child: Text(
                      'Subscribe to unlock trend analysis and AI insights.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white70),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // 🔑 Unlock Premium → go to Profile page
                  SizedBox(
                    width: 240,
                    child: ElevatedButton(
                      onPressed: () {
                        // Set flag to signal ProfileScreen to auto-open PremiumMemberPage
                        openPremiumFromUnlockButton = true;

                        // Navigate to MainNavigation starting at Profile page (index 2)
                        Navigator.of(context).pushAndRemoveUntil(
                          PageRouteBuilder(
                            pageBuilder: (_, __, ___) =>
                                const MainNavigation(initialIndex: 2),
                            transitionsBuilder: (_, animation, __, child) {
                              final tween = Tween(
                                begin: const Offset(1, 0),
                                end: Offset.zero,
                              ).chain(CurveTween(curve: Curves.easeOut));
                              return SlideTransition(
                                position: animation.drive(tween),
                                child: child,
                              );
                            },
                          ),
                          (route) => false,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.greenAccent,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text(
                        'Unlock Premium',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}