import 'package:flutter/material.dart';
import '../quiz/tweezers_quiz.dart';

class TweezersPage extends StatelessWidget {
  const TweezersPage({Key? key}) : super(key: key);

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
          'Tweezers',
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
          const TweezersQuizPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0); // Start from right
        const end = Offset.zero;
        const curve = Curves.easeInOut;

        final tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );

        return SlideTransition(
          position: animation.drive(tween),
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
                _TweezersHeaderCard(primary: primary),

                const SizedBox(height: 16),

                const _SectionTitle('1. What are Tweezers'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'Tweezers are a two-candle pattern where both candles reject the same price level. '
                      'The highs match for a Tweezer Top and the lows match for a Tweezer Bottom.\n\n'
                      'They often appear after a drive in one direction and show that price struggled to move beyond '
                      'a certain level on two consecutive candles.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. Types of Tweezers'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Tweezer Top: Forms after an up move. Two candles with similar highs rejecting the same level.',
                    'Tweezer Bottom: Forms after a down move. Two candles with similar lows rejecting the same level.',
                    'The second candle usually hints at a potential shift in control at that level.',
                  ],
                ),

                const SizedBox(height: 20),

                const _SectionTitle('Illustrations'),
                const SizedBox(height: 8),
                Text(
                  'Below are simple visuals of a Tweezer Top and a Tweezer Bottom. '
                      'Focus on how both candles share almost the same high or low, showing clear rejection.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 12),
                const _TweezersIllustrationRow(),

                const SizedBox(height: 20),

                const _SectionTitle('Chart context example'),
                const SizedBox(height: 8),
                Text(
                  'Here the pattern is placed into a mini chart with many candles. '
                      'You can see a series of bullish candles pushing up into a level, forming a Tweezer Top, '
                      'then price starts to fade away from that zone.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                const _TweezersContextChartCard(),

                const SizedBox(height: 20),

                const _SectionTitle('3. Market psychology'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Tweezer Top: Buyers push price up into a level on the first candle, but the second candle fails at almost the same high and rejects.',
                    'Tweezer Bottom: Sellers push price down into a level on the first candle, but the second candle fails to break lower and rejects the same low.',
                    'Repeated rejection on consecutive candles hints that the level is being defended by the other side of the market.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('4. Common trading context'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'Tweezers become more meaningful when they form at clear levels and within a readable structure.',
                ),
                const SizedBox(height: 6),
                const _BulletList(
                  bullets: [
                    'At resistance after an up move (Tweezer Top) can hint at potential downside.',
                    'At support after a down move (Tweezer Bottom) can hint at potential upside.',
                    'They work better when combined with higher timeframe zones, liquidity and overall trend bias.',
                    'Tweezer patterns inside choppy ranges with no structure are usually weaker.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('5. Mistakes to avoid'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Forcing the pattern when the highs or lows are not really aligned.',
                    'Trading every Tweezer that appears without checking trend or level.',
                    'Placing entries with no clear stop beyond the tweezer wick.',
                    'Ignoring higher timeframe structure and liquidity when using these patterns.',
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
                          'Treat Tweezers as a sign that price is struggling at a level, not as a guaranteed reversal. '
                              'The best edge comes from combining them with levels, trend, liquidity and risk management.',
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

/// header card

class _TweezersHeaderCard extends StatelessWidget {
  final Color primary;

  const _TweezersHeaderCard({required this.primary});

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
              painter: _TweezersIconPainter(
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
                  'Two-candle level rejection',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Tweezers show the market failing at the same level twice in a row, '
                      'often hinting that a move might be losing strength.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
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

/// small icon for header

class _TweezersIconPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _TweezersIconPainter({
    required this.bullColor,
    required this.bearColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint levelPaint = Paint()
      ..color = Colors.grey.shade500
      ..strokeWidth = 1.5;

    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    final Paint bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;

    final double levelY = h * 0.28;
    canvas.drawLine(
      Offset(w * 0.12, levelY),
      Offset(w * 0.88, levelY),
      levelPaint,
    );

    final double gap = w * 0.18;
    final double center1 = w * 0.35;
    final double center2 = center1 + gap;
    final double bodyWidth = w * 0.14;

    // Tweezer top style: both highs touching the level

    // left candle (bull)
    final double leftHigh = levelY;
    final double leftLow = h * 0.70;
    final RRect leftBody = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        center1 - bodyWidth / 2,
        h * 0.40,
        center1 + bodyWidth / 2,
        leftLow,
      ),
      const Radius.circular(3),
    );
    canvas.drawLine(
      Offset(center1, leftHigh),
      Offset(center1, h * 0.36),
      levelPaint,
    );
    canvas.drawRRect(leftBody, bullPaint);

    // right candle (bear)
    final double rightHigh = levelY;
    final double rightLow = h * 0.68;
    final RRect rightBody = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        center2 - bodyWidth / 2,
        h * 0.42,
        center2 + bodyWidth / 2,
        rightLow,
      ),
      const Radius.circular(3),
    );
    canvas.drawLine(
      Offset(center2, rightHigh),
      Offset(center2, h * 0.38),
      levelPaint,
    );
    canvas.drawRRect(rightBody, bearPaint);
  }

  @override
  bool shouldRepaint(covariant _TweezersIconPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
  }
}

/// row with tweezer top and bottom illustrations

class _TweezersIllustrationRow extends StatelessWidget {
  const _TweezersIllustrationRow();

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
                  width: 80,
                  height: 96,
                  child: CustomPaint(
                    painter: _TweezerTopPainter(
                      bullColor: Colors.greenAccent,
                      bearColor: Colors.redAccent,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Tweezer Top',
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
                  width: 80,
                  height: 96,
                  child: CustomPaint(
                    painter: _TweezerBottomPainter(
                      bullColor: Colors.greenAccent,
                      bearColor: Colors.redAccent,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Tweezer Bottom',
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

class _TweezerTopPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _TweezerTopPainter({
    required this.bullColor,
    required this.bearColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint levelPaint = Paint()
      ..color = Colors.grey.shade500
      ..strokeWidth = 1.4;

    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    final Paint bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;

    final double levelY = h * 0.26;
    canvas.drawLine(
      Offset(w * 0.12, levelY),
      Offset(w * 0.88, levelY),
      levelPaint,
    );

    final double gap = w * 0.22;
    final double c1 = w * 0.34;
    final double c2 = c1 + gap;

    final double bodyWidth = w * 0.16;

    // left bullish candle into the level
    final RRect bullBody = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        c1 - bodyWidth / 2,
        h * 0.40,
        c1 + bodyWidth / 2,
        h * 0.72,
      ),
      const Radius.circular(3),
    );
    canvas.drawLine(
      Offset(c1, levelY),
      Offset(c1, h * 0.38),
      levelPaint,
    );
    canvas.drawRRect(bullBody, bullPaint);

    // right bearish candle rejecting the same high
    final RRect bearBody = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        c2 - bodyWidth / 2,
        h * 0.42,
        c2 + bodyWidth / 2,
        h * 0.70,
      ),
      const Radius.circular(3),
    );
    canvas.drawLine(
      Offset(c2, levelY),
      Offset(c2, h * 0.40),
      levelPaint,
    );
    canvas.drawRRect(bearBody, bearPaint);
  }

  @override
  bool shouldRepaint(covariant _TweezerTopPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
  }
}

class _TweezerBottomPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _TweezerBottomPainter({
    required this.bullColor,
    required this.bearColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint levelPaint = Paint()
      ..color = Colors.grey.shade500
      ..strokeWidth = 1.4;

    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    final Paint bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;

    final double levelY = h * 0.72;
    canvas.drawLine(
      Offset(w * 0.12, levelY),
      Offset(w * 0.88, levelY),
      levelPaint,
    );

    final double gap = w * 0.22;
    final double c1 = w * 0.34;
    final double c2 = c1 + gap;

    final double bodyWidth = w * 0.16;

    // left bearish candle into the level
    final RRect bearBody = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        c1 - bodyWidth / 2,
        h * 0.32,
        c1 + bodyWidth / 2,
        h * 0.62,
      ),
      const Radius.circular(3),
    );
    canvas.drawLine(
      Offset(c1, levelY),
      Offset(c1, h * 0.64),
      levelPaint,
    );
    canvas.drawRRect(bearBody, bearPaint);

    // right bullish candle rejecting the same low
    final RRect bullBody = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        c2 - bodyWidth / 2,
        h * 0.34,
        c2 + bodyWidth / 2,
        h * 0.60,
      ),
      const Radius.circular(3),
    );
    canvas.drawLine(
      Offset(c2, levelY),
      Offset(c2, h * 0.62),
      levelPaint,
    );
    canvas.drawRRect(bullBody, bullPaint);
  }

  @override
  bool shouldRepaint(covariant _TweezerBottomPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
  }
}

/// chart context card

class _TweezersContextChartCard extends StatelessWidget {
  const _TweezersContextChartCard();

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
        painter: _TweezersContextChartPainter(
          bullColor: Colors.greenAccent,
          bearColor: Colors.redAccent,
        ),
      ),
    );
  }
}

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

class _TweezersContextChartPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _TweezersContextChartPainter({
    required this.bullColor,
    required this.bearColor,
  });

  // small sequence with an up move into a Tweezer Top
  static const List<_ContextCandle> _candles = [
    _ContextCandle(isBull: true, open: 0.72, close: 0.64, high: 0.62, low: 0.76),
    _ContextCandle(isBull: true, open: 0.68, close: 0.60, high: 0.58, low: 0.72),
    _ContextCandle(isBull: false, open: 0.60, close: 0.64, high: 0.56, low: 0.68),
    _ContextCandle(isBull: true, open: 0.66, close: 0.56, high: 0.54, low: 0.70),
    _ContextCandle(isBull: true, open: 0.62, close: 0.50, high: 0.48, low: 0.66),

    // candle into resistance
    _ContextCandle(isBull: true, open: 0.58, close: 0.46, high: 0.40, low: 0.62),

    // tweezer top pair (same high zone)
    _ContextCandle(isBull: true, open: 0.52, close: 0.44, high: 0.38, low: 0.56),
    _ContextCandle(isBull: false, open: 0.44, close: 0.52, high: 0.38, low: 0.58),

    // small roll-over after
    _ContextCandle(isBull: false, open: 0.52, close: 0.60, high: 0.50, low: 0.64),
    _ContextCandle(isBull: false, open: 0.60, close: 0.66, high: 0.54, low: 0.70),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final int count = _candles.length;
    final double gap = w / count;
    final double bodyWidth = gap * 0.55;

    final Paint wickPaint = Paint()
      ..color = Colors.grey.shade600
      ..strokeWidth = 1.2;

    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    final Paint bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;

    const int firstTweez = 6;
    const int secondTweez = 7;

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

      final RRect body = RRect.fromRectAndRadius(
        Rect.fromLTRB(
          centerX - bodyWidth / 2,
          topBody,
          centerX + bodyWidth / 2,
          bottomBody,
        ),
        const Radius.circular(2),
      );
      canvas.drawRRect(body, c.isBull ? bullPaint : bearPaint);
    }

    final double c1x = (firstTweez + 0.5) * gap;
    final double c2x = (secondTweez + 0.5) * gap;
    final double top = h * 0.34;
    final double bottom = h * 0.76;

    final Paint highlightPaint = Paint()
      ..color = bearColor.withOpacity(0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(
          c1x - bodyWidth * 1.6,
          top,
          c2x + bodyWidth * 1.6,
          bottom,
        ),
        const Radius.circular(10),
      ),
      highlightPaint,
    );

    final Offset arrowStart = Offset((c1x + c2x) / 2, top - h * 0.02);
    final Offset arrowEnd =
    Offset((c1x + c2x) / 2 - bodyWidth * 2.4, top - h * 0.20);

    final Paint arrowPaint = Paint()
      ..color = bearColor
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    canvas.drawLine(arrowStart, arrowEnd, arrowPaint);

    final double headSize = 6;
    final Path head = Path()
      ..moveTo(arrowEnd.dx, arrowEnd.dy)
      ..lineTo(arrowEnd.dx + headSize, arrowEnd.dy + headSize)
      ..lineTo(arrowEnd.dx - headSize, arrowEnd.dy + headSize)
      ..close();
    final Paint headFill = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(head, headFill);

    // label text in white for visibility
    final textSpan = const TextSpan(
      text: 'Tweezer Top at resistance\nsame high rejected twice',
      style: TextStyle(
        fontSize: 10,
        color: Colors.white,
      ),
    );
    final TextPainter tp = TextPainter(
      text: textSpan,
      textAlign: TextAlign.right,
      textDirection: TextDirection.ltr,
    );
    tp.layout(
      minWidth: 0,
      maxWidth: size.width * 0.6,
    );
    final Offset labelOffset = Offset(
      arrowEnd.dx - tp.width + 4,
      arrowEnd.dy - tp.height - 2,
    );
    tp.paint(canvas, labelOffset);
  }

  @override
  bool shouldRepaint(covariant _TweezersContextChartPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
  }
}

/// basic text helpers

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
