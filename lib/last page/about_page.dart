import 'package:flutter/material.dart';
import '../terms and privacy/terms_page.dart';
import '../terms and privacy/privacy_policy_page.dart';

class AboutPage extends StatefulWidget {
  final int initialPage; // 0 = Terms, 1 = Privacy

  const AboutPage({super.key, this.initialPage = 0});

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  late PageController _controller;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialPage;
    _controller = PageController(initialPage: _currentIndex);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1616),
      appBar: AppBar(
        backgroundColor: const Color(0xFF122020),
        elevation: 4,
        centerTitle: false,
        titleSpacing: 20,
        title: const Text(
          "About",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.3,
            color: Colors.white,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          // ------------------------- TOP SWITCHING TABS -------------------------
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () => _controller.animateToPage(
                  0,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.ease,
                ),
                child: Column(
                  children: [
                    Text(
                      "Terms of Service",
                      style: TextStyle(
                        color: _currentIndex == 0
                            ? Colors.white
                            : Colors.grey.shade500,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      height: 2,
                      width: 140,
                      color: _currentIndex == 0
                          ? Colors.white
                          : Colors.transparent,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 35),
              GestureDetector(
                onTap: () => _controller.animateToPage(
                  1,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.ease,
                ),
                child: Column(
                  children: [
                    Text(
                      "Privacy Policy",
                      style: TextStyle(
                        color: _currentIndex == 1
                            ? Colors.white
                            : Colors.grey.shade500,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      height: 2,
                      width: 120,
                      color: _currentIndex == 1
                          ? Colors.white
                          : Colors.transparent,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // ---------------------------- PAGEVIEW -------------------------------
          Expanded(
            child: PageView(
              controller: _controller,
              onPageChanged: (i) {
                setState(() => _currentIndex = i);
              },
              children: const [
                TermsPage(),
                PrivacyPolicyPage(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
