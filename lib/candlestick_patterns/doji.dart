import 'package:flutter/material.dart';
import '../quiz/doji_quiz.dart';

class DojiPage extends StatelessWidget {
  const DojiPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primary = theme.colorScheme.primary;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: const Text(
          'Doji',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
        ),
        centerTitle: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.greenAccent,
                foregroundColor: Colors.black,
                elevation: 0,
                padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              onPressed: () {
  Navigator.of(context).push(
    PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const DojiQuizPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeInOut,
        );
        final offsetTween = Tween<Offset>(
          begin: const Offset(1.0, 0.0), // start fully offscreen right
          end: Offset.zero,
        );

        return SlideTransition(
          position: offsetTween.animate(curved),
          child: child,
        );
      },
    ),
  );
},

              child: const Text(
                'Attempt Quiz',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? const [
              Color(0xFF050814),
              Color(0xFF020308),
            ]
                : const [
              Color(0xFFF5F7FF),
              Color(0xFFE7ECF9),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Hero card – visual + quick summary
                _DojiHeaderCard(primary: primary),

                const SizedBox(height: 16),

                _SectionTitle('1. What is a Doji?'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'A Doji is a candlestick where the open and close are very '
                      'close to each other. Price moves up and down during the '
                      'candle, but ends the session almost where it started.\n\n'
                      'This shows **indecision** between buyers and sellers.',
                ),

                const SizedBox(height: 16),

                _SectionTitle('2. Structure of a Doji'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Very small real body (open ≈ close).',
                    'Upper and/or lower wicks can be long or short.',
                    'Color (bullish or bearish) is less important than the small body.',
                  ],
                ),

                const SizedBox(height: 20),

                // ───────── Illustrations section ─────────
                _SectionTitle('Illustrations'),
                const SizedBox(height: 8),
                Text(
                  'Visual examples of common Doji variations. These are simplified '
                      'candles – focus on the idea, not perfection.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color: theme.textTheme.bodySmall?.color
                        ?.withOpacity(0.8),
                  ),
                ),

                const SizedBox(height: 12),

                // Illustration cards
                _DojiIllustrationCard(
                  title: 'Standard Doji',
                  subtitle:
                  'Small body in the middle, wicks both sides. Indecision after movement.',
                  painterBuilder: (color) => _DojiPainter(color: color),
                ),
                const SizedBox(height: 10),
                _DojiIllustrationCard(
                  title: 'Long-Legged Doji',
                  subtitle:
                  'Very long wicks, tiny body. Strong tug-of-war intrabar.',
                  painterBuilder: (color) =>
                      _LongLeggedDojiPainter(color: color),
                ),
                const SizedBox(height: 10),
                _DojiIllustrationCard(
                  title: 'Dragonfly Doji',
                  subtitle:
                  'Long lower wick, open ≈ close near the top. Buyers defended lower prices.',
                  painterBuilder: (color) =>
                      _DragonflyDojiPainter(color: color),
                ),
                const SizedBox(height: 10),
                _DojiIllustrationCard(
                  title: 'Gravestone Doji',
                  subtitle:
                  'Long upper wick, open ≈ close near the bottom. Sellers rejected higher prices.',
                  painterBuilder: (color) =>
                      _GravestoneDojiPainter(color: color),
                ),

                const SizedBox(height: 20),

                _SectionTitle('3. Market Psychology'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Buyers push price away from the open.',
                    'Sellers push back in the opposite direction.',
                    'By the close, neither side has clear control.',
                    'Market is “pausing” or thinking – not strongly committed.',
                  ],
                ),

                const SizedBox(height: 16),

                _SectionTitle('4. How Traders Commonly Use Dojis'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'On its own, a Doji is **not** a strong buy or sell signal. '
                      'Most traders use it as a **context clue** inside a bigger story:',
                ),
                const SizedBox(height: 6),
                const _BulletList(
                  bullets: [
                    'After a strong uptrend → can hint at exhaustion or a possible pause/reversal.',
                    'After a strong downtrend → can hint at sellers tiring or a potential bounce.',
                    'Inside a range → often just noise / sideways indecision.',
                    'Best used with confluences (levels, trend, liquidity, higher timeframe).',
                  ],
                ),

                const SizedBox(height: 16),

                _SectionTitle('5. Common Mistakes'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Treating every Doji as an automatic reversal signal.',
                    'Ignoring the trend and higher timeframe context.',
                    'Entering trades just because a Doji appears, without a clear plan.',
                  ],
                ),

                const SizedBox(height: 20),

                // Gentle reminder
                Container(
                  width: double.infinity,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: isDark
                        ? Colors.white.withOpacity(0.04)
                        : Colors.black.withOpacity(0.03),
                    border: Border.all(
                      color: isDark
                          ? Colors.white.withOpacity(0.08)
                          : Colors.black.withOpacity(0.06),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.lightbulb_outline_rounded,
                        size: 18,
                        color: primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Use Dojis as **information**, not signals. Combine them with '
                              'trend, key levels, liquidity and your risk rules.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            height: 1.4,
                            color: theme.textTheme.bodySmall?.color
                                ?.withOpacity(0.85),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                Center(
                  child: Text(
                    'Ready to test yourself? Tap “Attempt Quiz” in the top right.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.textTheme.bodySmall?.color
                          ?.withOpacity(0.75),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// ────────── Header card with mini Doji visual ──────────

class _DojiHeaderCard extends StatelessWidget {
  final Color primary;

  const _DojiHeaderCard({required this.primary});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? const [
            Color(0xFF0B1120),
            Color(0xFF020617),
          ]
              : const [
            Color(0xFFFFFFFF),
            Color(0xFFF2F5FF),
          ],
        ),
        border: Border.all(
          color: isDark ? Colors.white12 : Colors.black12,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withOpacity(0.45)
                : Colors.black.withOpacity(0.12),
            blurRadius: 22,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Row(
        children: [
          // Mini Doji visual
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: isDark
                  ? Colors.white.withOpacity(0.04)
                  : primary.withOpacity(0.06),
            ),
            child: CustomPaint(
              painter: _DojiPainter(color: primary),
            ),
          ),
          const SizedBox(width: 14),
          // Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Neutral candle, strong information',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'A Doji shows real buying and selling activity, but no clear winner. '
                      'It highlights indecision and potential pauses in trend.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color: theme.textTheme.bodySmall?.color
                        ?.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// ────────── Illustration card ──────────

class _DojiIllustrationCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final CustomPainter Function(Color color) painterBuilder;

  const _DojiIllustrationCard({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.painterBuilder,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primary = theme.colorScheme.primary;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: isDark
            ? Colors.white.withOpacity(0.03)
            : Colors.white.withOpacity(0.95),
        border: Border.all(
          color: isDark
              ? Colors.white.withOpacity(0.06)
              : Colors.black.withOpacity(0.06),
          width: 0.9,
        ),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 64,
            height: 80,
            child: CustomPaint(
              painter: painterBuilder(primary),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.3,
                    color: theme.textTheme.bodySmall?.color
                        ?.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// ────────── Painters for the different Doji types ──────────

class _DojiPainter extends CustomPainter {
  final Color color;

  _DojiPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;
    final paint = Paint()
      ..color = color.withOpacity(0.9)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    // Wick
    canvas.drawLine(
      Offset(centerX, size.height * 0.2),
      Offset(centerX, size.height * 0.8),
      paint,
    );

    // Tiny body (horizontal line)
    canvas.drawLine(
      Offset(centerX - 6, size.height * 0.5),
      Offset(centerX + 6, size.height * 0.5),
      paint..strokeWidth = 3,
    );
  }

  @override
  bool shouldRepaint(covariant _DojiPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}

class _LongLeggedDojiPainter extends CustomPainter {
  final Color color;

  _LongLeggedDojiPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;
    final paint = Paint()
      ..color = color.withOpacity(0.9)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    // Longer wick
    canvas.drawLine(
      Offset(centerX, size.height * 0.1),
      Offset(centerX, size.height * 0.9),
      paint,
    );

    // Very tiny body
    canvas.drawLine(
      Offset(centerX - 4, size.height * 0.5),
      Offset(centerX + 4, size.height * 0.5),
      paint..strokeWidth = 3,
    );
  }

  @override
  bool shouldRepaint(covariant _LongLeggedDojiPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}

class _DragonflyDojiPainter extends CustomPainter {
  final Color color;

  _DragonflyDojiPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;
    final paint = Paint()
      ..color = color.withOpacity(0.9)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    // Long lower wick
    canvas.drawLine(
      Offset(centerX, size.height * 0.2),
      Offset(centerX, size.height * 0.9),
      paint,
    );

    // Tiny body at top
    canvas.drawLine(
        Offset(centerX - 8, size.height * 0.2),
        Offset(centerX + 8, size.height * 0.2),
        paint..strokeWidth = 3);
    }

  @override
  bool shouldRepaint(covariant _DragonflyDojiPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}

class _GravestoneDojiPainter extends CustomPainter {
  final Color color;

  _GravestoneDojiPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;
    final paint = Paint()
      ..color = color.withOpacity(0.9)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    // Long upper wick
    canvas.drawLine(
      Offset(centerX, size.height * 0.1),
      Offset(centerX, size.height * 0.8),
      paint,
    );

    // Tiny body at bottom
    canvas.drawLine(
        Offset(centerX - 8, size.height * 0.8),
        Offset(centerX + 8, size.height * 0.8),
        paint..strokeWidth = 3);
    }

  @override
  bool shouldRepaint(covariant _GravestoneDojiPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}

/// ────────── Small helper widgets for content ──────────

class _SectionTitle extends StatelessWidget {
  final String text;

  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      text,
      style: theme.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class _TextBlock extends StatelessWidget {
  final String text;

  const _TextBlock(this.text);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      text,
      style: theme.textTheme.bodyMedium?.copyWith(
        height: 1.4,
      ),
    );
  }
}

class _BulletList extends StatelessWidget {
  final List<String> bullets;

  const _BulletList({required this.bullets});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: bullets.map((b) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '• ',
                style: theme.textTheme.bodyMedium,
              ),
              Expanded(
                child: Text(
                  b,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
