import 'package:flutter/material.dart';
import '../quiz/engulfing_quiz.dart';

class EngulfingPage extends StatelessWidget {
  const EngulfingPage({Key? key}) : super(key: key);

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
          'Engulfing',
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
          const EngulfingQuizPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final offsetTween = Tween<Offset>(
          begin: const Offset(1.0, 0.0), // Start off-screen right
          end: Offset.zero,              // End at original position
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
                _EngulfingHeaderCard(primary: primary),

                const SizedBox(height: 16),

                const _SectionTitle('1. What is an Engulfing pattern?'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'An Engulfing pattern is a two-candle formation where the second '
                      'candle completely covers the real body of the first candle.\n\n'
                      'The second candle shows a strong shift in control between buyers '
                      'and sellers compared to the previous candle.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. Types of Engulfing patterns'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Bullish Engulfing: A bearish candle followed by a stronger bullish candle that engulfs the first body.',
                    'Bearish Engulfing: A bullish candle followed by a stronger bearish candle that engulfs the first body.',
                    'The close of the second candle is usually beyond the first candle body in the direction of the new pressure.',
                  ],
                ),

                const SizedBox(height: 20),

                const _SectionTitle('Illustrations'),
                const SizedBox(height: 8),
                Text(
                  'Simple visuals of bullish and bearish Engulfing patterns. Focus on how the second candle body covers the first and is highlighted.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color: theme.textTheme.bodySmall?.color
                        ?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 12),
                _EngulfingIllustrationRow(primary: primary),

                const SizedBox(height: 20),

                const _SectionTitle('Chart context example'),
                const SizedBox(height: 8),
                Text(
                  'Here the Engulfing pattern is shown inside a small chart with many candles. '
                      'Notice how the highlighted section stands out and where a trader might look '
                      'for a possible entry after confirmation.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color: theme.textTheme.bodySmall?.color
                        ?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                const _EngulfingContextChartCard(),

                const SizedBox(height: 20),

                const _SectionTitle('3. Market psychology'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Bullish Engulfing: Sellers are in control on the first candle, but buyers aggressively reverse and close higher on the second.',
                    'Bearish Engulfing: Buyers push price up on the first candle, but sellers step in harder and close lower on the second.',
                    'The second candle shows a clear change in momentum compared to the previous bar.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('4. Common trading context'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'Engulfing patterns are more meaningful when they form at important zones instead of random places on the chart.',
                ),
                const SizedBox(height: 6),
                const _BulletList(
                  bullets: [
                    'At support after a down move (bullish Engulfing) can signal potential shift to the upside.',
                    'At resistance after an up move (bearish Engulfing) can hint at possible selling pressure.',
                    'Within a clear trend they can act as continuation signals when aligned with the main direction.',
                    'They work better with confluences like levels, liquidity, higher timeframe structure and risk rules.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('5. Mistakes to avoid'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Trading every Engulfing pattern without checking the zone or higher timeframe trend.',
                    'Ignoring the size of the second candle relative to recent price action.',
                    'Entering trades without a defined stop loss and target around nearby structure.',
                    'Forcing the pattern on very low volume markets or random price noise.',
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
                          'Use Engulfing patterns as confirmation of a shift in control, '
                              'not as a complete strategy on their own. The edge comes from '
                              'combining them with levels, trend and solid risk management.',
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

/// Header card with small Engulfing visual

class _EngulfingHeaderCard extends StatelessWidget {
  final Color primary;

  const _EngulfingHeaderCard({required this.primary});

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
              painter: _BullishEngulfingPainter(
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
                  'Two-candle shift in control',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Engulfing patterns show a clear change in strength between buyers and '
                      'sellers from one candle to the next.',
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

/// Row with bullish and bearish Engulfing illustrations

class _EngulfingIllustrationRow extends StatelessWidget {
  final Color primary;

  const _EngulfingIllustrationRow({required this.primary});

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
                    painter: _BullishEngulfingPainter(
                      bullColor: Colors.greenAccent,
                      bearColor: Colors.redAccent,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Bullish Engulfing',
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
                    painter: _BearishEngulfingPainter(
                      bullColor: Colors.greenAccent,
                      bearColor: Colors.redAccent,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Bearish Engulfing',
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

/// Chart context card

class _EngulfingContextChartCard extends StatelessWidget {
  const _EngulfingContextChartCard();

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
        painter: _EngulfingContextChartPainter(
          bullColor: Colors.greenAccent,
          bearColor: Colors.redAccent,
        ),
      ),
    );
  }
}

/// Painter for bullish Engulfing simple illustration (two candles with highlight)

class _BullishEngulfingPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _BullishEngulfingPainter({
    required this.bullColor,
    required this.bearColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    // First candle: small bearish body on the left
    final paintBear = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;
    final paintBull = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;

    final double body1Left = w * 0.15;
    final double body1Right = w * 0.35;
    final double body1Top = h * 0.30;
    final double body1Bottom = h * 0.65;
    final r1 = RRect.fromRectAndRadius(
      Rect.fromLTRB(body1Left, body1Top, body1Right, body1Bottom),
      const Radius.circular(2),
    );
    canvas.drawRRect(r1, paintBear);

    final double center1 = (body1Left + body1Right) / 2;
    final wickPaint1 = Paint()
      ..color = bearColor.withOpacity(0.9)
      ..strokeWidth = 2;
    canvas.drawLine(
      Offset(center1, h * 0.18),
      Offset(center1, body1Top),
      wickPaint1,
    );
    canvas.drawLine(
      Offset(center1, body1Bottom),
      Offset(center1, h * 0.86),
      wickPaint1,
    );

    // Second candle: larger bullish body on the right, engulfing the first
    final double body2Left = w * 0.45;
    final double body2Right = w * 0.85;
    final double body2Top = h * 0.22;
    final double body2Bottom = h * 0.78;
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
      Offset(center2, h * 0.10),
      Offset(center2, body2Top),
      wickPaint2,
    );
    canvas.drawLine(
      Offset(center2, body2Bottom),
      Offset(center2, h * 0.90),
      wickPaint2,
    );

    // Circle highlight
    final circlePaint = Paint()
      ..color = bullColor.withOpacity(0.7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    final circleCenter = Offset(
      center2,
      (body2Top + body2Bottom) / 2,
    );
    final double radius = h * 0.45;
    canvas.drawCircle(circleCenter, radius, circlePaint);
  }

  @override
  bool shouldRepaint(covariant _BullishEngulfingPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
  }
}

class _BearishEngulfingPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _BearishEngulfingPainter({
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

    // First candle: small bullish
    final double body1Left = w * 0.15;
    final double body1Right = w * 0.35;
    final double body1Top = h * 0.30;
    final double body1Bottom = h * 0.65;
    final r1 = RRect.fromRectAndRadius(
      Rect.fromLTRB(body1Left, body1Top, body1Right, body1Bottom),
      const Radius.circular(2),
    );
    canvas.drawRRect(r1, paintBull);

    final double center1 = (body1Left + body1Right) / 2;
    final wickPaint1 = Paint()
      ..color = bullColor.withOpacity(0.9)
      ..strokeWidth = 2;
    canvas.drawLine(
      Offset(center1, h * 0.18),
      Offset(center1, body1Top),
      wickPaint1,
    );
    canvas.drawLine(
      Offset(center1, body1Bottom),
      Offset(center1, h * 0.86),
      wickPaint1,
    );

    // Second candle: larger bearish, engulfing the first
    final double body2Left = w * 0.45;
    final double body2Right = w * 0.85;
    final double body2Top = h * 0.22;
    final double body2Bottom = h * 0.78;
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
      Offset(center2, h * 0.10),
      Offset(center2, body2Top),
      wickPaint2,
    );
    canvas.drawLine(
      Offset(center2, body2Bottom),
      Offset(center2, h * 0.90),
      wickPaint2,
    );

    // Circle highlight
    final circlePaint = Paint()
      ..color = bearColor.withOpacity(0.7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    final circleCenter = Offset(
      center2,
      (body2Top + body2Bottom) / 2,
    );
    final double radius = h * 0.45;
    canvas.drawCircle(circleCenter, radius, circlePaint);
  }

  @override
  bool shouldRepaint(covariant _BearishEngulfingPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
  }
}

/// Painter: many candles with engulfing highlighted and arrow

class _EngulfingContextChartPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _EngulfingContextChartPainter({
    required this.bullColor,
    required this.bearColor,
  });

  // Pre-defined realistic candles: left = downtrend, middle = engulf, right = uptrend
  static const List<_ContextCandle> _candles = [
    // Left side – downtrend
    _ContextCandle(
      isBull: false,
      open: 0.24,
      close: 0.52,
      high: 0.20,
      low: 0.58,
    ),
    _ContextCandle(
      isBull: true,
      open: 0.52,
      close: 0.46,
      high: 0.42,
      low: 0.56,
    ),
    _ContextCandle(
      isBull: false,
      open: 0.46,
      close: 0.62,
      high: 0.42,
      low: 0.68,
    ),
    _ContextCandle(
      isBull: false,
      open: 0.48,
      close: 0.68,
      high: 0.44,
      low: 0.74,
    ),
    _ContextCandle(
      isBull: true,
      open: 0.68,
      close: 0.63,
      high: 0.60,
      low: 0.72,
    ),
    _ContextCandle(
      isBull: false,
      open: 0.63,
      close: 0.78,
      high: 0.60,
      low: 0.84,
    ),
    _ContextCandle(
      isBull: false,
      open: 0.72,
      close: 0.86,
      high: 0.66,
      low: 0.92,
    ),
    _ContextCandle(
      isBull: true,
      open: 0.86,
      close: 0.80,
      high: 0.78,
      low: 0.90,
    ),
    _ContextCandle(
      isBull: false,
      open: 0.80,
      close: 0.88,
      high: 0.76,
      low: 0.94,
    ),

    // Pre-engulf small bearish at the low
    _ContextCandle(
      isBull: false,
      open: 0.82,
      close: 0.94,
      high: 0.78,
      low: 0.98,
    ),

    // Engulfing candle (strong bullish, covers previous body)
    _ContextCandle(
      isBull: true,
      open: 0.96,
      close: 0.78,
      high: 0.72,
      low: 1.00,
    ),

    // Right side – push up after engulf
    _ContextCandle(
      isBull: true,
      open: 0.80,
      close: 0.70,
      high: 0.66,
      low: 0.84,
    ),
    _ContextCandle(
      isBull: false,
      open: 0.70,
      close: 0.76,
      high: 0.66,
      low: 0.80,
    ),
    _ContextCandle(
      isBull: true,
      open: 0.77,
      close: 0.64,
      high: 0.60,
      low: 0.80,
    ),
    _ContextCandle(
      isBull: true,
      open: 0.66,
      close: 0.54,
      high: 0.50,
      low: 0.70,
    ),
    _ContextCandle(
      isBull: true,
      open: 0.56,
      close: 0.46,
      high: 0.42,
      low: 0.60,
    ),
    _ContextCandle(
      isBull: false,
      open: 0.47,
      close: 0.53,
      high: 0.44,
      low: 0.58,
    ),
    _ContextCandle(
      isBull: true,
      open: 0.55,
      close: 0.40,
      high: 0.36,
      low: 0.60,
    ),
    _ContextCandle(
      isBull: true,
      open: 0.42,
      close: 0.34,
      high: 0.30,
      low: 0.46,
    ),
    _ContextCandle(
      isBull: true,
      open: 0.35,
      close: 0.26,
      high: 0.22,
      low: 0.40,
    ),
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

    const int engulfPrevIndex = 9;  // small red
    const int engulfIndex = 10;     // big green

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

    // Rectangle highlight around the two engulf candles
    final double xPrev = (engulfPrevIndex + 0.5) * gap;
    final double xEngulf = (engulfIndex + 0.5) * gap;
    final double rectLeft = xPrev - bodyWidth;
    final double rectRight = xEngulf + bodyWidth;
    final double rectTop = h * 0.18;
    final double rectBottom = h * 1.02;

    final highlightPaint = Paint()
      ..color = bullColor.withOpacity(0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawRect(
      Rect.fromLTRB(rectLeft, rectTop, rectRight, rectBottom),
      highlightPaint,
    );

    // Arrow from engulfing bar up into the new move
    final Offset arrowStart = Offset(xEngulf + bodyWidth * 0.4, h * 0.85);
    final Offset arrowEnd = Offset(xEngulf + bodyWidth * 3.5, h * 0.45);

    final arrowPaint = Paint()
      ..color = bullColor
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    canvas.drawLine(arrowStart, arrowEnd, arrowPaint);

    // Arrow head
    final double ahSize = 6;
    final Path head = Path()
      ..moveTo(arrowEnd.dx, arrowEnd.dy)
      ..lineTo(arrowEnd.dx - ahSize, arrowEnd.dy + ahSize)
      ..lineTo(arrowEnd.dx + ahSize, arrowEnd.dy + ahSize)
      ..close();
    final Paint headFill = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(head, headFill);

    // Label text "Bullish engulfing bar"
    final textSpan = TextSpan(
      text: 'Bullish engulfing bar',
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
      maxWidth: size.width * 0.6,
    );
    final Offset labelOffset = Offset(
      arrowStart.dx + 4,
      arrowStart.dy - 4,
    );
    textPainter.paint(canvas, labelOffset);
  }

  @override
  bool shouldRepaint(covariant _EngulfingContextChartPainter oldDelegate) {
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

class _ContextCandle {
  final bool isBull;
  /// 0 = top of chart, 1 = bottom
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
