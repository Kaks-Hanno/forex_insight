import 'package:flutter/material.dart';
import '../quiz/evening_star_quiz.dart';

class EveningStarPage extends StatelessWidget {
  const EveningStarPage({Key? key}) : super(key: key);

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
          'Evening Star',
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
          const EveningStarQuizPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final offsetTween = Tween<Offset>(
          begin: const Offset(1.0, 0.0), // start fully offscreen right
          end: Offset.zero,
        ).chain(CurveTween(curve: Curves.easeInOut));

        return SlideTransition(
          position: animation.drive(offsetTween),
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
                _EveningStarHeaderCard(primary: primary),

                const SizedBox(height: 16),

                const _SectionTitle('1. What is an Evening Star pattern'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'The Evening Star is a three-candle bearish reversal pattern that forms '
                      'after an up move. It shows a slowing of bullish strength followed by '
                      'a strong bearish shift.\n\n'
                      'It is often used to spot potential tops at resistance or after an extended rally.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. Candle structure'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'First candle: strong bullish candle in an existing uptrend.',
                    'Second candle: small body (star or doji) that shows hesitation and reduced momentum.',
                    'Third candle: strong bearish candle that closes well into the body of the first candle.',
                  ],
                ),

                const SizedBox(height: 20),

                const _SectionTitle('Illustration'),
                const SizedBox(height: 8),
                Text(
                  'Focus on how price pushes up, pauses in a small star candle, then gets hit by a strong bearish candle that closes back inside the first candle body.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color: theme.textTheme.bodySmall?.color
                        ?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 12),
                const _EveningStarIllustrationCard(),

                const SizedBox(height: 20),

                const _SectionTitle('Chart context example'),
                const SizedBox(height: 8),
                Text(
                  'Below is a more realistic chart style example. The market is trending up, '
                      'prints an Evening Star at the top, then starts to rotate lower. Notice '
                      'how the pattern stands out compared to the candles around it.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color: theme.textTheme.bodySmall?.color
                        ?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                const _EveningStarContextChartCard(),

                const SizedBox(height: 20),

                const _SectionTitle('3. Market psychology'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'The first candle shows buyers still pushing price higher with confidence.',
                    'The second candle shows hesitation. Neither side is fully in control and momentum slows.',
                    'The third candle shows sellers taking over and rejecting the higher prices.',
                    'Together the three candles tell a story of strength, pause, then rejection at higher levels.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('4. How traders use it'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Look for the pattern at or near resistance zones, supply levels or prior highs.',
                    'Combine it with higher timeframe direction and key levels instead of trading it in isolation.',
                    'Some traders place entries after the third candle closes, using the high of the pattern as invalidation.',
                    'Targets are often set near recent structure lows, fair value gaps or liquidity pools.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('5. Mistakes to avoid'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Treating every three candle move as an Evening Star without checking trend context.',
                    'Ignoring the size of the third candle. A weak third candle gives a weak signal.',
                    'Forcing the pattern on very choppy sideways price action.',
                    'Entering without a clear stop loss and logical target around structure.',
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
                          'The Evening Star is only one piece of information. The real edge '
                              'comes from using it with trend, level, liquidity and your risk rules.',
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

/// Header card

class _EveningStarHeaderCard extends StatelessWidget {
  final Color primary;

  const _EveningStarHeaderCard({required this.primary});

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
              painter: _EveningStarMiniPainter(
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
                  'Three-candle top formation',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'The Evening Star shows an uptrend slowing down, pausing, then rejecting higher prices with a strong bearish candle.',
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

/// Single pattern illustration card

class _EveningStarIllustrationCard extends StatelessWidget {
  const _EveningStarIllustrationCard();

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
            width: 120,
            height: 110,
            child: CustomPaint(
              painter: _EveningStarMiniPainter(
                bullColor: Colors.greenAccent,
                bearColor: Colors.redAccent,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Classic Evening Star structure',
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

/// Realistic chart context card

class _EveningStarContextChartCard extends StatelessWidget {
  const _EveningStarContextChartCard();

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
        painter: _EveningStarContextChartPainter(
          bullColor: Colors.greenAccent,
          bearColor: Colors.redAccent,
        ),
      ),
    );
  }
}

/// Mini Evening Star painter (3 candles)

class _EveningStarMiniPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _EveningStarMiniPainter({
    required this.bullColor,
    required this.bearColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    final bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;
    final wickPaint = Paint()
      ..color = Colors.grey.shade700
      ..strokeWidth = 2;

    final double gap = w / 4;
    final double bodyWidth = gap * 0.7;

    // First: strong bullish candle
    final double c1x = gap * 1;
    final double c1Open = h * 0.70;
    final double c1Close = h * 0.30;
    final double c1High = h * 0.24;
    final double c1Low = h * 0.76;

    _drawCandle(
      canvas,
      centerX: c1x,
      bodyWidth: bodyWidth,
      openY: c1Open,
      closeY: c1Close,
      highY: c1High,
      lowY: c1Low,
      bodyPaint: bullPaint,
      wickPaint: wickPaint,
    );

    // Second: small star/doji near the top
    final double c2x = gap * 2;
    final double c2BodyTop = h * 0.28;
    final double c2BodyBottom = h * 0.34;
    final double c2High = h * 0.24;
    final double c2Low = h * 0.40;

    _drawCandle(
      canvas,
      centerX: c2x,
      bodyWidth: bodyWidth * 0.5,
      openY: c2BodyBottom,
      closeY: c2BodyTop,
      highY: c2High,
      lowY: c2Low,
      bodyPaint: bullPaint,
      wickPaint: wickPaint,
    );

    // Third: strong bearish candle closing into first body
    final double c3x = gap * 3;
    final double c3Open = h * 0.32;
    final double c3Close = h * 0.72;
    final double c3High = h * 0.26;
    final double c3Low = h * 0.80;

    _drawCandle(
      canvas,
      centerX: c3x,
      bodyWidth: bodyWidth,
      openY: c3Open,
      closeY: c3Close,
      highY: c3High,
      lowY: c3Low,
      bodyPaint: bearPaint,
      wickPaint: wickPaint,
    );
  }

  void _drawCandle(
      Canvas canvas, {
        required double centerX,
        required double bodyWidth,
        required double openY,
        required double closeY,
        required double highY,
        required double lowY,
        required Paint bodyPaint,
        required Paint wickPaint,
      }) {
    final double topBody = openY < closeY ? openY : closeY;
    final double bottomBody = openY < closeY ? closeY : openY;

    // wick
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
    canvas.drawRRect(r, bodyPaint);
  }

  @override
  bool shouldRepaint(covariant _EveningStarMiniPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
  }
}

/// Candle data model just for this chart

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

/// Realistic context painter

class _EveningStarContextChartPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _EveningStarContextChartPainter({
    required this.bullColor,
    required this.bearColor,
  });

  // Uptrend into Evening Star then rotation down
  static const List<_ContextCandle> _candles = [
    // Left: climb up
    _ContextCandle(isBull: true, open: 0.70, close: 0.60, high: 0.56, low: 0.74),
    _ContextCandle(isBull: false, open: 0.60, close: 0.64, high: 0.56, low: 0.68),
    _ContextCandle(isBull: true, open: 0.65, close: 0.54, high: 0.50, low: 0.68),
    _ContextCandle(isBull: true, open: 0.56, close: 0.46, high: 0.42, low: 0.60),
    _ContextCandle(isBull: false, open: 0.46, close: 0.50, high: 0.42, low: 0.54),
    _ContextCandle(isBull: true, open: 0.50, close: 0.40, high: 0.36, low: 0.54),
    _ContextCandle(isBull: true, open: 0.42, close: 0.34, high: 0.30, low: 0.46),

    // First candle of Evening Star: strong bullish
    _ContextCandle(isBull: true, open: 0.36, close: 0.24, high: 0.20, low: 0.40),

    // Star candle
    _ContextCandle(isBull: true, open: 0.25, close: 0.23, high: 0.20, low: 0.28),

    // Third candle: strong bearish closing into first body
    _ContextCandle(isBull: false, open: 0.26, close: 0.44, high: 0.22, low: 0.50),

    // Right: rotation down
    _ContextCandle(isBull: false, open: 0.44, close: 0.52, high: 0.40, low: 0.58),
    _ContextCandle(isBull: true, open: 0.52, close: 0.48, high: 0.44, low: 0.56),
    _ContextCandle(isBull: false, open: 0.48, close: 0.60, high: 0.44, low: 0.66),
    _ContextCandle(isBull: false, open: 0.58, close: 0.68, high: 0.54, low: 0.74),
    _ContextCandle(isBull: true, open: 0.68, close: 0.64, high: 0.60, low: 0.72),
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

    const int firstIndex = 7;
    const int starIndex = 8;
    const int thirdIndex = 9;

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

    // Rectangle highlight around the pattern
    final double xFirst = (firstIndex + 0.5) * gap;
    final double xThird = (thirdIndex + 0.5) * gap;
    final double rectLeft = xFirst - bodyWidth;
    final double rectRight = xThird + bodyWidth;
    final double rectTop = h * 0.16;
    final double rectBottom = h * 0.78;

    final highlightPaint = Paint()
      ..color = bearColor.withOpacity(0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawRect(
      Rect.fromLTRB(rectLeft, rectTop, rectRight, rectBottom),
      highlightPaint,
    );

    // Arrow down from the pattern
    final double anchorX = (starIndex + 0.5) * gap;
    final Offset arrowStart = Offset(anchorX, rectBottom + h * 0.02);
    final Offset arrowEnd = Offset(anchorX + bodyWidth * 3, rectBottom + h * 0.18);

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

    // Label text
    final textSpan = TextSpan(
      text: 'Evening star reversal zone',
      style: TextStyle(
        fontSize: 10,
        color: Colors.grey.shade800,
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
  bool shouldRepaint(covariant _EveningStarContextChartPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
  }
}

/// Small helper widgets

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
