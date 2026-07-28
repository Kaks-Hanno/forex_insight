import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

class ReferToFriendsPage extends StatelessWidget {
  const ReferToFriendsPage({super.key});

  // ✅ Use the public Play Store link from your second snippet
  static const String playStoreLink =
      'https://play.google.com/store/apps/details?id=com.kaks.forex_insight';

  void _shareApp() {
    Share.share(
      'Check out Forex Insights — smart market analysis for traders:\n$playStoreLink',
      subject: 'Join me on Forex Insights',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Refer to Friends',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF69F0AE),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center, // center horizontally
          mainAxisAlignment: MainAxisAlignment.start,   // top alignment
          children: [
            const SizedBox(height: 12),
            const Text(
              'Love our app?',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Invite your friends and followers to join Forex Insights with your personal link.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _shareApp,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Share Link',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
