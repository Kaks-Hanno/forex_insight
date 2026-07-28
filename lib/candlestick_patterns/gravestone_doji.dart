import 'package:flutter/material.dart';
import '../quiz/gravestone_doji_quiz.dart';

class GravestoneDojiPage extends StatelessWidget {
  const GravestoneDojiPage({Key? key}) : super(key: key);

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
          'Gravestone Doji',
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
          const GravestoneDojiQuizPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final offsetAnimation = Tween<Offset>(
          begin: const Offset(1.0, 0.0), // start fully to the right
          end: Offset.zero,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: Curves.easeInOut,
        ));

        return SlideTransition(
          position: offsetAnimation,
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
                _GravestoneHeaderCard(primary: primary),

                const SizedBox(height: 16),

                const _SectionTitle('1. What is a Gravestone Doji'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'A Gravestone Doji is a candlestick where price trades higher, '
                      'then sellers push it back down to close near the open at or near '
                      'the low of the candle.\n\n'
                      'On the chart it looks like a long upper wick with little to no body '
                      'and almost no lower wick.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. Typical meaning'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Shows strong rejection of higher prices.',
                    'Often appears after an up move near resistance or a supply zone.',
                    'Signals that buyers tried to push price up but were overwhelmed by sellers.',
                  ],
                ),

                const SizedBox(height: 20),

                const _SectionTitle('Illustration'),
                const SizedBox(height: 8),
                Text(
                  'Notice how the candle has a very long upper wick, a tiny body near the low, '
                      'and almost no lower wick. That shape is what gives it the name Gravestone.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 12),
                const _GravestoneIllustrationCard(),

                const SizedBox(height: 20),

                const _SectionTitle('Chart context example'),
                const SizedBox(height: 8),
                Text(
                  'Below is a more realistic chart style example. The market is trending up, '
                      'prints a Gravestone Doji at the top, then rotates lower. The highlighted '
                      'area and label show where traders might pay attention.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                const _GravestoneContextChartCard(),

                const SizedBox(height: 20),

                const _SectionTitle('3. Market psychology'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Buyers are in control earlier in the session, pushing price higher.',
                    'Sellers step in aggressively and erase most of the move up.',
                    'Closing near the low shows that sellers were still dominant at the close.',
                    'At resistance this can be an early sign that the up move is running out of steam.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('4. How traders use it'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Look for Gravestone Dojis at or near resistance or supply zones, not randomly in the middle of a range.',
                    'Use them as a sign of rejection and combine with structure, liquidity and confirmation from following candles.',
                    'Some traders wait for a bearish candle after the Gravestone before entering.',
                    'Stops are often placed above the high of the Gravestone with targets at logical downside levels.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('5. Mistakes to avoid'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Treating every long upper wick as a Gravestone Doji without checking the close level.',
                    'Ignoring the surrounding trend and level context.',
                    'Trading them on very illiquid markets or random spikes.',
                    'Entering without a defined stop loss and clear target.',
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
                          'The Gravestone Doji is strongest when it lines up with a key level or '
                              'liquidity area. Use it as a sign of rejection, not a complete system by itself.',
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
                    'When you are ready, tap the Attempt Quiz button in the top right.',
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

/// Header card with mini Gravestone illustration

class _GravestoneHeaderCard extends StatelessWidget {
  final Color primary;

  const _GravestoneHeaderCard({required this.primary});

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
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: isDark
                  ? Colors.white.withOpacity(0.04)
                  : primary.withOpacity(0.06),
            ),
            child: CustomPaint(
              painter: _GravestoneMiniPainter(
                bearColor: Colors.redAccent,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sharp rejection at the highs',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'The Gravestone Doji shows that buyers pushed price up but sellers '
                      'completely rejected those higher levels by the close.',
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

/// Main pattern illustration card

class _GravestoneIllustrationCard extends StatelessWidget {
  const _GravestoneIllustrationCard();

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
      child: Column(
        children: [
          SizedBox(
            width: 80,
            height: 110,
            child: CustomPaint(
              painter: _GravestoneMiniPainter(
                bearColor: Colors.redAccent,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Classic Gravestone Doji',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// Context chart card

class _GravestoneContextChartCard extends StatelessWidget {
  const _GravestoneContextChartCard();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: 160,
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: isDark
            ? Colors.white.withOpacity(0.03)
            : Colors.white.withOpacity(0.98),
        border: Border.all(
          color: isDark
              ? Colors.white.withOpacity(0.06)
              : Colors.black.withOpacity(0.06),
          width: 0.9,
        ),
      ),
      child: CustomPaint(
        painter: _GravestoneContextChartPainter(
          bullColor: Colors.greenAccent,
          bearColor: Colors.redAccent,
        ),
      ),
    );
  }
}

/// Mini Gravestone Doji painter (single candle)

class _GravestoneMiniPainter extends CustomPainter {
  final Color bearColor;

  _GravestoneMiniPainter({
    required this.bearColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final wickPaint = Paint()
      ..color = bearColor
      ..strokeWidth = 2;

    final bodyPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;

    final double centerX = w * 0.5;

    final double bodyTop = h * 0.72;
    final double bodyBottom = h * 0.78;
    final double highY = h * 0.18;
    final double lowY = h * 0.80;

    canvas.drawLine(
      Offset(centerX, highY),
      Offset(centerX, lowY),
      wickPaint,
    );

    final RRect r = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        centerX - w * 0.13,
        bodyTop,
        centerX + w * 0.13,
        bodyBottom,
      ),
      const Radius.circular(2),
    );
    canvas.drawRRect(r, bodyPaint);
  }

  @override
  bool shouldRepaint(covariant _GravestoneMiniPainter oldDelegate) {
    return oldDelegate.bearColor != bearColor;
  }
}

/// Candle model for context chart

class _ContextCandle {
  final bool isBull;
  final double open;
  final double close;
  final double high;
  final double low;

  const _ContextCandle({
    required this.isBull,
    required this.open,
    required this.close,
    required this.high,
    required this.low,
  });
}

/// Context painter: uptrend into Gravestone then drop

class _GravestoneContextChartPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _GravestoneContextChartPainter({
    required this.bullColor,
    required this.bearColor,
  });

  static const List<_ContextCandle> _candles = [
    // Left: climb up
    _ContextCandle(isBull: true, open: 0.70, close: 0.60, high: 0.58, low: 0.74),
    _ContextCandle(isBull: false, open: 0.60, close: 0.64, high: 0.56, low: 0.68),
    _ContextCandle(isBull: true, open: 0.64, close: 0.54, high: 0.50, low: 0.68),
    _ContextCandle(isBull: true, open: 0.56, close: 0.46, high: 0.42, low: 0.60),
    _ContextCandle(isBull: false, open: 0.46, close: 0.50, high: 0.42, low: 0.54),
    _ContextCandle(isBull: true, open: 0.50, close: 0.40, high: 0.36, low: 0.54),
    _ContextCandle(isBull: true, open: 0.42, close: 0.34, high: 0.30, low: 0.46),
    _ContextCandle(isBull: true, open: 0.36, close: 0.28, high: 0.24, low: 0.40),

    // Gravestone Doji candle at the top
    _ContextCandle(isBull: false, open: 0.76, close: 0.75, high: 0.20, low: 0.78),

    // Right: rotation down
    _ContextCandle(isBull: false, open: 0.72, close: 0.82, high: 0.68, low: 0.86),
    _ContextCandle(isBull: false, open: 0.80, close: 0.88, high: 0.76, low: 0.92),
    _ContextCandle(isBull: true, open: 0.88, close: 0.82, high: 0.78, low: 0.92),
    _ContextCandle(isBull: false, open: 0.82, close: 0.94, high: 0.78, low: 0.98),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final int count = _candles.length;
    final double gap = w / count;
    final double bodyWidth = gap * 0.55;

    final wickPaint = Paint()
      ..color = Colors.grey.shade600
      ..strokeWidth = 1.2;

    final bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    final bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;

    const int gravestoneIndex = 8;

    for (int i = 0; i < count; i++) {
      final c = _candles[i];
      final double centerX = (i + 0.5) * gap;

      final double openY = h * c.open;
      final double closeY = h * c.close;
      final double highY = h * c.high;
      final double lowY = h * c.low;

      final double topBody = openY < closeY ? openY : closeY;
      final double bottomBody = openY < closeY ? closeY : openY;

      canvas.drawLine(
        Offset(centerX, highY),
        Offset(centerX, lowY),
        wickPaint,
      );

      final RRect r = RRect.fromRectAndRadius(
        Rect.fromLTRB(
          centerX - bodyWidth / 2,
          topBody,
          centerX + bodyWidth / 2,
          bottomBody,
        ),
        const Radius.circular(2),
      );
      canvas.drawRRect(r, c.isBull ? bullPaint : bearPaint);
    }

    // Highlight Gravestone candle with rectangle
    final double xGrave = (gravestoneIndex + 0.5) * gap;
    final double rectLeft = xGrave - bodyWidth * 1.2;
    final double rectRight = xGrave + bodyWidth * 1.2;
    final double rectTop = h * 0.14;
    final double rectBottom = h * 0.86;

    final highlightPaint = Paint()
      ..color = bearColor.withOpacity(0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawRect(
      Rect.fromLTRB(rectLeft, rectTop, rectRight, rectBottom),
      highlightPaint,
    );

    // Arrow and label – label in white for visibility
    final Offset arrowStart = Offset(xGrave, rectBottom + h * 0.02);
    final Offset arrowEnd =
    Offset(xGrave + bodyWidth * 2.5, rectBottom + h * 0.18);

    final arrowPaint = Paint()
      ..color = bearColor
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    canvas.drawLine(arrowStart, arrowEnd, arrowPaint);

    final double ahSize = 6;
    final Path head = Path()
      ..moveTo(arrowEnd.dx, arrowEnd.dy)
      ..lineTo(arrowEnd.dx - ahSize, arrowEnd.dy - ahSize)
      ..lineTo(arrowEnd.dx + ahSize, arrowEnd.dy - ahSize)
      ..close();
    final Paint headFill = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(head, headFill);

    final textSpan = const TextSpan(
      text: 'Gravestone doji rejection',
      style: TextStyle(
        fontSize: 10,
        color: Colors.white, // white label for visibility
      ),
    );
    final textPainter = TextPainter(
      text: textSpan,
      textAlign: TextAlign.left,
      textDirection: TextDirection.ltr,
    );
    textPainter.layout(
      minWidth: 0,
      maxWidth: size.width * 0.7,
    );
    final Offset labelOffset = Offset(
      arrowEnd.dx + 4,
      arrowEnd.dy - 10,
    );
    textPainter.paint(canvas, labelOffset);
  }

  @override
  bool shouldRepaint(covariant _GravestoneContextChartPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
  }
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
