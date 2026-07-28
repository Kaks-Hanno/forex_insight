import 'package:flutter/material.dart';
import '../quiz/dragonfly_doji_quiz.dart';

class DragonflyDojiPage extends StatelessWidget {
  const DragonflyDojiPage({Key? key}) : super(key: key);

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
          'Dragonfly Doji',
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
          const DragonflyDojiQuizPage(),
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
                _DragonflyHeaderCard(primary: primary),

                const SizedBox(height: 16),

                const _SectionTitle('1. What is a Dragonfly Doji?'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'A Dragonfly Doji is a special type of Doji where the open, high, '
                      'and close are near the same price and there is a long lower wick.\n\n'
                      'Price traded lower during the candle, but buyers pushed it back up '
                      'to close near the high. That shows rejection of lower prices.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. Structure of a Dragonfly Doji'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Open, high and close are close to each other near the top of the candle.',
                    'Long lower shadow (wick) extending down.',
                    'Little or no upper shadow.',
                    'Body is very small compared to the lower wick.',
                  ],
                ),

                const SizedBox(height: 20),

                const _SectionTitle('Illustration'),
                const SizedBox(height: 8),
                Text(
                  'Simple visual of a Dragonfly Doji. Focus on the long lower wick and '
                      'the close back near the top.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color: theme.textTheme.bodySmall?.color
                        ?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                _DragonflyIllustrationCard(primary: primary),

                const SizedBox(height: 20),

                const _SectionTitle('3. Market Psychology'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Sellers manage to push price strongly down during the candle.',
                    'At lower prices, buyers step in with size and absorb the selling.',
                    'By the close, buyers have pushed the price back near the open and high.',
                    'The long lower wick shows rejection of lower levels.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('4. Common Trading Contexts'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'Traders usually pay more attention to a Dragonfly Doji when it forms '
                      'at important areas on the chart, not in the middle of nowhere:',
                ),
                const SizedBox(height: 6),
                _ContextRow(
                  items: const [
                    _ContextItem(
                      title: 'Support zone',
                      description:
                      'At higher timeframe support or demand, it can hint at a possible bullish reaction.',
                    ),
                    _ContextItem(
                      title: 'End of a down move',
                      description:
                      'After a clear downswing, a Dragonfly Doji sometimes marks exhaustion in selling.',
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _ContextRow(
                  items: const [
                    _ContextItem(
                      title: 'Inside a range',
                      description:
                      'Inside a sideways range it often just shows intraday rejection but not a clear signal.',
                    ),
                    _ContextItem(
                      title: 'With confluence',
                      description:
                      'Works better when aligned with liquidity, levels, trend and risk management rules.',
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                const _SectionTitle('5. Mistakes to Avoid'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Buying every Dragonfly Doji without checking the trend or level.',
                    'Ignoring higher timeframe structure and only looking at the single candle.',
                    'Using it as a guarantee of reversal instead of a sign of rejection.',
                    'Forgetting to plan stop loss and targets around nearby structure.',
                  ],
                ),

                const SizedBox(height: 20),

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
                          'Treat the Dragonfly Doji as extra information about rejection, '
                              'not a full trading setup on its own. The edge comes from combining '
                              'it with levels, trend and a clear risk plan.',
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
                    'When you feel ready, tap the Attempt Quiz button in the top right.',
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

/// Header card with a Dragonfly Doji visual

class _DragonflyHeaderCard extends StatelessWidget {
  final Color primary;

  const _DragonflyHeaderCard({required this.primary});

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
              painter: _DragonflyDojiPainter(color: primary),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Rejection from the lows',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'The Dragonfly Doji shows that sellers pushed price down, '
                      'but buyers stepped in and forced it back up by the close.',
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

/// Main illustration card

class _DragonflyIllustrationCard extends StatelessWidget {
  final Color primary;

  const _DragonflyIllustrationCard({required this.primary});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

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
            width: 72,
            height: 96,
            child: CustomPaint(
              painter: _DragonflyDojiPainter(color: primary),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Open, high and close stand near the top, with a long lower tail. '
                  'This shape is what traders watch for near support or after a heavy selloff.',
              style: theme.textTheme.bodySmall?.copyWith(
                height: 1.4,
                color: theme.textTheme.bodySmall?.color
                    ?.withOpacity(0.85),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Painter for Dragonfly Doji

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
      Offset(centerX, size.height * 0.15),
      Offset(centerX, size.height * 0.9),
      paint,
    );

    // Small horizontal body at the top
    canvas.drawLine(
        Offset(centerX - 10, size.height * 0.15),
        Offset(centerX + 10, size.height * 0.15),
        paint..strokeWidth = 3);
    }

  @override
  bool shouldRepaint(covariant _DragonflyDojiPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}

/// Layout for context items in two columns

class _ContextRow extends StatelessWidget {
  final List<_ContextItem> items;

  const _ContextRow({required this.items});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: items.map((item) {
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white.withOpacity(0.03)
                    : Colors.black.withOpacity(0.03),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.description,
                    style: theme.textTheme.bodySmall?.copyWith(
                      height: 1.3,
                      color: theme.textTheme.bodySmall?.color
                          ?.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _ContextItem {
  final String title;
  final String description;

  const _ContextItem({
    required this.title,
    required this.description,
  });
}

/// Small helpers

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
