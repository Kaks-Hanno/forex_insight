// lib/authentication/terms_overlay.dart
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../last page/about_page.dart';

class TermsOverlay extends StatefulWidget {
  final VoidCallback onAccepted;

  const TermsOverlay({super.key, required this.onAccepted});

  @override
  State<TermsOverlay> createState() => _TermsOverlayState();
}

class _TermsOverlayState extends State<TermsOverlay> {
  bool _termsAccepted = false;
  bool _privacyAccepted = false;
  bool _showError = false;

  void _onNextPressed() {
    if (_termsAccepted && _privacyAccepted) {
      widget.onAccepted();
    } else {
      setState(() => _showError = true);
    }
  }

  void _openAboutPage(int initialPage) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AboutPage(initialPage: initialPage),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const ModalBarrier(
          color: Colors.black54,
          dismissible: false,
        ),
        Center(
          child: Material(
            color: Colors.transparent,
            child: Container(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.85,
              ),
              width: 320,
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Create Your Pip Nex Ai Account',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 16),

                    /// TERMS CHECKBOX
                    CheckboxListTile(
                      value: _termsAccepted,
                      activeColor: Colors.greenAccent,
                      onChanged: (value) {
                        setState(() {
                          _termsAccepted = value ?? false;
                          _showError = false;
                        });
                      },
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                      title: RichText(
                        text: TextSpan(
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black87,
                          ),
                          children: [
                            const TextSpan(
                              text: 'I have read and agree with the ',
                            ),
                            TextSpan(
                              text: 'Terms of Service',
                              style: const TextStyle(
                                color: Colors.blue,
                                decoration: TextDecoration.underline,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () => _openAboutPage(0), // Open Terms tab
                            ),
                          ],
                        ),
                      ),
                    ),

                    /// PRIVACY CHECKBOX
                    CheckboxListTile(
                      value: _privacyAccepted,
                      activeColor: Colors.greenAccent,
                      onChanged: (value) {
                        setState(() {
                          _privacyAccepted = value ?? false;
                          _showError = false;
                        });
                      },
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                      title: RichText(
                        text: TextSpan(
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black87,
                          ),
                          children: [
                            const TextSpan(
                              text: 'I have read and agree with the ',
                            ),
                            TextSpan(
                              text: 'Privacy Policy',
                              style: const TextStyle(
                                color: Colors.blue,
                                decoration: TextDecoration.underline,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () => _openAboutPage(1), // Open Privacy tab
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    /// ERROR MESSAGE
                    if (_showError)
                      const Padding(
                        padding: EdgeInsets.only(top: 6),
                        child: Text(
                          'You need to accept our Terms of Service as well as Privacy Policy to Sign Up',
                          style: TextStyle(
                            color: Colors.redAccent,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),

                    const SizedBox(height: 16),

                    /// NEXT BUTTON
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _onNextPressed,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.greenAccent,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Next',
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
            ),
          ),
        ),
      ],
    );
  }
}
