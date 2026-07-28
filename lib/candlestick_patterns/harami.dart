import 'package:flutter/material.dart';
import '../quiz/harami_quiz.dart';

class HaramiPage extends StatelessWidget {
  const HaramiPage({Key? key}) : super(key: key);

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
          'Harami',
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
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              onPressed: () {
  Navigator.of(context).push(
    PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const HaramiQuizPage(),
      transitionsBuilder:
          (context, animation, secondaryAnimation, child) {
        final curvedAnimation = CurvedAnimation(
          parent: animation,
          curve: Curves.easeInOut,
        );
        final offsetTween = Tween<Offset>(
          begin: const Offset(1.0, 0.0), // Start from right
          end: Offset.zero,
        );
        return SlideTransition(
          position: offsetTween.animate(curvedAnimation),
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
                _HaramiHeaderCard(primary: primary),

                const SizedBox(height: 16),

                const _SectionTitle('1. What is a Harami'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'A Harami is a two-candle pattern where the body of the second candle '
                      'is completely contained inside the real body of the first candle.\n\n'
                      'The first candle is usually strong and directional, while the second one is smaller, '
                      'showing a pause or loss of momentum compared to the previous candle.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. Types of Harami'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Bullish Harami: A large bearish candle followed by a smaller bullish or neutral body inside the first candle body.',
                    'Bearish Harami: A large bullish candle followed by a smaller bearish or neutral body inside the first candle body.',
                    'The key feature is that the second candle body sits fully inside the first body, showing contraction.',
                  ],
                ),

                const SizedBox(height: 20),

                const _SectionTitle('Illustrations'),
                const SizedBox(height: 8),
                Text(
                  'The first candle establishes strong direction. The second candle shrinks inside it, '
                      'signalling hesitation and a possible slowdown in the current move.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 12),
                const _HaramiIllustrationRow(),

                const SizedBox(height: 20),

                const _SectionTitle('Chart context example'),
                const SizedBox(height: 8),
                Text(
                  'Here the Harami is placed inside a mini chart. The move is trending, a large candle prints, '
                      'and then a smaller candle forms inside the previous body. The highlighted area shows where a trader '
                      'might pay attention for a shift in momentum.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                const _HaramiContextChartCard(),

                const SizedBox(height: 20),

                const _SectionTitle('3. Market psychology'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'The first candle shows clear control by buyers or sellers.',
                    'The second smaller candle shows that the next session could not extend that momentum strongly.',
                    'That contraction can signal indecision or early loss of strength in the current move.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('4. Common trading context'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'Harami patterns are more useful when they appear near important levels instead of random middle-of-the-chart areas.',
                ),
                const SizedBox(height: 6),
                const _BulletList(
                  bullets: [
                    'At resistance after an up move (bearish Harami) can signal slowing bullish momentum.',
                    'At support after a down move (bullish Harami) can signal weakening bearish momentum.',
                    'Inside a clear trend they can hint at pauses, rotation, or short term re-tests.',
                    'They work better when combined with structure, liquidity and confirmation candles.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('5. Mistakes to avoid'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Forcing the pattern where the second candle body is actually not inside the first.',
                    'Trading every Harami in isolation without levels or higher timeframe structure.',
                    'Ignoring volume, liquidity grabs and the bigger picture trend.',
                    'Entering with no clear stop placement around the pattern.',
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
                          'Treat the Harami pattern as a sign of slowing momentum, not a stand-alone signal. '
                              'Combine it with key zones, liquidity and a clear risk plan for better trades.',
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

/// Header card with simple Harami visual

class _HaramiHeaderCard extends StatelessWidget {
  final Color primary;

  const _HaramiHeaderCard({required this.primary});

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
              painter: _BullishHaramiPainter(
                bullColor: Colors.greenAccent,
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
                  'Contraction inside a trend',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'The Harami pattern shows a strong move followed by a smaller candle inside that body, '
                      'hinting at hesitation or an early slowdown in the current direction.',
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

/// Row with bullish and bearish Harami illustrations

class _HaramiIllustrationRow extends StatelessWidget {
  const _HaramiIllustrationRow();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(right: 6),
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
                  width: 72,
                  height: 96,
                  child: CustomPaint(
                    painter: _BullishHaramiPainter(
                      bullColor: Colors.greenAccent,
                      bearColor: Colors.redAccent,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Bullish Harami',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(left: 6),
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
                  width: 72,
                  height: 96,
                  child: CustomPaint(
                    painter: _BearishHaramiPainter(
                      bullColor: Colors.greenAccent,
                      bearColor: Colors.redAccent,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Bearish Harami',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Context chart card

class _HaramiContextChartCard extends StatelessWidget {
  const _HaramiContextChartCard();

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
        painter: _HaramiContextChartPainter(
          bullColor: Colors.greenAccent,
          bearColor: Colors.redAccent,
        ),
      ),
    );
  }
}

/// Bullish Harami painter

class _BullishHaramiPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _BullishHaramiPainter({
    required this.bullColor,
    required this.bearColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final paintBear = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;
    final paintBull = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;

    // First candle: large bearish
    final double body1Left = w * 0.18;
    final double body1Right = w * 0.50;
    final double body1Top = h * 0.24;
    final double body1Bottom = h * 0.78;
    final r1 = RRect.fromRectAndRadius(
      Rect.fromLTRB(body1Left, body1Top, body1Right, body1Bottom),
      const Radius.circular(3),
    );
    canvas.drawRRect(r1, paintBear);

    final double center1 = (body1Left + body1Right) / 2;
    final wickPaint1 = Paint()
      ..color = bearColor.withOpacity(0.9)
      ..strokeWidth = 2;
    canvas.drawLine(
      Offset(center1, h * 0.16),
      Offset(center1, body1Top),
      wickPaint1,
    );
    canvas.drawLine(
      Offset(center1, body1Bottom),
      Offset(center1, h * 0.86),
      wickPaint1,
    );

    // Second candle: smaller bullish body fully inside the first
    final double body2Left = w * 0.56;
    final double body2Right = w * 0.82;
    final double body2Top = h * 0.38;
    final double body2Bottom = h * 0.64;
    final r2 = RRect.fromRectAndRadius(
      Rect.fromLTRB(body2Left, body2Top, body2Right, body2Bottom),
      const Radius.circular(3),
    );
    canvas.drawRRect(r2, paintBull);

    final double center2 = (body2Left + body2Right) / 2;
    final wickPaint2 = Paint()
      ..color = bullColor.withOpacity(0.9)
      ..strokeWidth = 2;
    canvas.drawLine(
      Offset(center2, h * 0.34),
      Offset(center2, body2Top),
      wickPaint2,
    );
    canvas.drawLine(
      Offset(center2, body2Bottom),
      Offset(center2, h * 0.70),
      wickPaint2,
    );
  }

  @override
  bool shouldRepaint(covariant _BullishHaramiPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
  }
}

/// Bearish Harami painter

class _BearishHaramiPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _BearishHaramiPainter({
    required this.bullColor,
    required this.bearColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final paintBull = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    final paintBear = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;

    // First candle: large bullish
    final double body1Left = w * 0.18;
    final double body1Right = w * 0.50;
    final double body1Top = h * 0.24;
    final double body1Bottom = h * 0.78;
    final r1 = RRect.fromRectAndRadius(
      Rect.fromLTRB(body1Left, body1Top, body1Right, body1Bottom),
      const Radius.circular(3),
    );
    canvas.drawRRect(r1, paintBull);

    final double center1 = (body1Left + body1Right) / 2;
    final wickPaint1 = Paint()
      ..color = bullColor.withOpacity(0.9)
      ..strokeWidth = 2;
    canvas.drawLine(
      Offset(center1, h * 0.16),
      Offset(center1, body1Top),
      wickPaint1,
    );
    canvas.drawLine(
      Offset(center1, body1Bottom),
      Offset(center1, h * 0.86),
      wickPaint1,
    );

    // Second candle: smaller bearish body inside first
    final double body2Left = w * 0.56;
    final double body2Right = w * 0.82;
    final double body2Top = h * 0.38;
    final double body2Bottom = h * 0.64;
    final r2 = RRect.fromRectAndRadius(
      Rect.fromLTRB(body2Left, body2Top, body2Right, body2Bottom),
      const Radius.circular(3),
    );
    canvas.drawRRect(r2, paintBear);

    final double center2 = (body2Left + body2Right) / 2;
    final wickPaint2 = Paint()
      ..color = bearColor.withOpacity(0.9)
      ..strokeWidth = 2;
    canvas.drawLine(
      Offset(center2, h * 0.34),
      Offset(center2, body2Top),
      wickPaint2,
    );
    canvas.drawLine(
      Offset(center2, body2Bottom),
      Offset(center2, h * 0.70),
      wickPaint2,
    );
  }

  @override
  bool shouldRepaint(covariant _BearishHaramiPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
  }
}

/// Context candle model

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

/// Context painter: trending move with Harami inside

class _HaramiContextChartPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _HaramiContextChartPainter({
    required this.bullColor,
    required this.bearColor,
  });

  // Height values as 0 to 1
  static const List<_ContextCandle> _candles = [
    // Left run up
    _ContextCandle(isBull: true,  open: 0.70, close: 0.60, high: 0.58, low: 0.74),
    _ContextCandle(isBull: true,  open: 0.60, close: 0.50, high: 0.48, low: 0.64),
    _ContextCandle(isBull: false, open: 0.50, close: 0.54, high: 0.46, low: 0.58),
    _ContextCandle(isBull: true,  open: 0.56, close: 0.46, high: 0.44, low: 0.60),
    _ContextCandle(isBull: true,  open: 0.48, close: 0.40, high: 0.38, low: 0.52),
    _ContextCandle(isBull: false, open: 0.40, close: 0.44, high: 0.38, low: 0.48),

    // Large bullish candle (first of Harami)
    _ContextCandle(isBull: true,  open: 0.46, close: 0.32, high: 0.30, low: 0.50),

    // Small inside candle (second of Harami)
    _ContextCandle(isBull: false, open: 0.36, close: 0.40, high: 0.34, low: 0.44),

    // Right side drift / possible rotation
    _ContextCandle(isBull: false, open: 0.40, close: 0.46, high: 0.38, low: 0.50),
    _ContextCandle(isBull: false, open: 0.46, close: 0.52, high: 0.44, low: 0.56),
    _ContextCandle(isBull: true,  open: 0.54, close: 0.48, high: 0.46, low: 0.58),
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

    const int firstHaramiIndex = 6;
    const int secondHaramiIndex = 7;

    for (int i = 0; i < count; i++) {
      final c = _candles[i];
      final double centerX = (i + 0.5) * gap;

      final double openY = h * c.open;
      final double closeY = h * c.close;
      final double highY = h * c.high;
      final double lowY = h * c.low;

      final double topBody = openY < closeY ? openY : closeY;
      final double bottomBody = openY < closeY ? closeY : openY;

      // wick
      canvas.drawLine(
        Offset(centerX, highY),
        Offset(centerX, lowY),
        wickPaint,
      );

      // body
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

    // Highlight Harami zone (two-candle box)
    final double x1 = (firstHaramiIndex + 0.5) * gap;
    final double x2 = (secondHaramiIndex + 0.5) * gap;
    final double rectLeft = x1 - bodyWidth;
    final double rectRight = x2 + bodyWidth;
    final double rectTop = h * 0.26;
    final double rectBottom = h * 0.60;

    final highlightPaint = Paint()
      ..color = bearColor.withOpacity(0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawRect(
      Rect.fromLTRB(rectLeft, rectTop, rectRight, rectBottom),
      highlightPaint,
    );

    // Arrow and label (label in white so it pops on darker chart)
    final double midX = (rectLeft + rectRight) / 2;
    final Offset arrowStart = Offset(midX, rectTop - h * 0.02);
    final Offset arrowEnd =
    Offset(midX + bodyWidth * 2.4, rectTop - h * 0.18);

    final arrowPaint = Paint()
      ..color = bearColor
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    canvas.drawLine(arrowStart, arrowEnd, arrowPaint);

    final double headSize = 6;
    final Path head = Path()
      ..moveTo(arrowEnd.dx, arrowEnd.dy)
      ..lineTo(arrowEnd.dx - headSize, arrowEnd.dy + headSize)
      ..lineTo(arrowEnd.dx + headSize, arrowEnd.dy + headSize)
      ..close();
    final Paint headFill = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(head, headFill);

    final textSpan = const TextSpan(
      text: 'Harami inside strong move\nwatch for momentum shift',
      style: TextStyle(
        fontSize: 10,
        color: Colors.white,
      ),
    );
    final textPainter = TextPainter(
      text: textSpan,
      textAlign: TextAlign.left,
      textDirection: TextDirection.ltr,
    );
    textPainter.layout(
      minWidth: 0,
      maxWidth: size.width * 0.6,
    );
    final Offset labelOffset = Offset(
      arrowEnd.dx - 4,
      arrowEnd.dy - 2,
    );
    textPainter.paint(canvas, labelOffset);
  }

  @override
  bool shouldRepaint(covariant _HaramiContextChartPainter oldDelegate) {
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
