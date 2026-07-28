import 'package:flutter/material.dart';
import '../quiz/shooting_star_quiz.dart';

class ShootingStarPage extends StatelessWidget {
  const ShootingStarPage({Key? key}) : super(key: key);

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
          'Shooting Star',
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
          const ShootingStarQuizPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeInOut,
        );
        final offsetTween = Tween<Offset>(
          begin: const Offset(1.0, 0.0), // slide in from right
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
                _ShootingStarHeaderCard(primary: primary),

                const SizedBox(height: 16),

                const _SectionTitle('1. What is a Shooting Star'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'A Shooting Star is a single-candle bearish reversal pattern that forms '
                      'after an up move.\n\n'
                      'It has a small real body near the low of the candle and a long upper wick. '
                      'This shows that buyers pushed price up aggressively, but sellers rejected those higher prices '
                      'and forced price back down near the open.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. Key characteristics'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Forms after a clear upward move, not in the middle of a messy range.',
                    'Small real body near the low of the candle.',
                    'Long upper shadow showing strong rejection of higher prices.',
                    'Little or no lower wick compared to the upper wick.',
                  ],
                ),

                const SizedBox(height: 20),

                const _SectionTitle('Illustrations'),
                const SizedBox(height: 8),
                Text(
                  'Below are simple visuals of a textbook Shooting Star and a slightly heavier body version. '
                      'Focus on the long upper wick and the small body sitting near the low.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 12),
                const _ShootingStarIllustrationRow(),

                const SizedBox(height: 20),

                const _SectionTitle('Chart context example'),
                const SizedBox(height: 8),
                Text(
                  'Here the Shooting Star forms after a series of bullish candles in an up move. '
                      'The highlighted candle shows strong rejection from above, and price starts to roll over afterwards. '
                      'This is the type of place where traders might look for a potential shift in control near resistance.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                const _ShootingStarContextChartCard(),

                const SizedBox(height: 20),

                const _SectionTitle('3. Market psychology'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Price has been trending up, buyers are confident and pushing higher.',
                    'During the Shooting Star candle, buyers manage to drive price strongly above the open.',
                    'Sellers then step in hard, rejecting those highs and forcing price back down near the open.',
                    'The long upper wick represents trapped buyers and a possible loss of momentum for the up move.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('4. Common trading context'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'Shooting Stars are more powerful when they align with important price zones and higher timeframe structure.',
                ),
                const SizedBox(height: 6),
                const _BulletList(
                  bullets: [
                    'At resistance or supply zones after a sustained up move.',
                    'Near previous swing highs or liquidity areas where price has reacted before.',
                    'In line with a higher timeframe bearish bias or distribution area.',
                    'Combined with confluences like volume, liquidity sweeps and clear rejection from a level.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('5. Mistakes to avoid'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Trading every Shooting Star without checking if there is a real uptrend into it.',
                    'Ignoring the context and taking the pattern in the middle of a range.',
                    'Entering trades without a logical stop above the wick and clear targets around structure.',
                    'Treating the pattern as a guaranteed reversal instead of a potential shift in control.',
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
                          'Use Shooting Stars as a clue that the current up move might be weakening around that area. '
                              'The real edge comes when you combine them with clear levels, liquidity and a defined risk plan.',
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

class _ShootingStarHeaderCard extends StatelessWidget {
  final Color primary;

  const _ShootingStarHeaderCard({required this.primary});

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
              painter: _ShootingStarIconPainter(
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
                  'Single-candle bearish hint',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'A Shooting Star shows aggressive rejection of higher prices at the top of an up move, '
                      'often around resistance or supply.',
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

class _ShootingStarIllustrationRow extends StatelessWidget {
  const _ShootingStarIllustrationRow();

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
                    painter: _ClassicShootingStarPainter(
                      bearColor: Colors.redAccent,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Textbook Shooting Star',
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
                    painter: _HeavierBodyShootingStarPainter(
                      bearColor: Colors.redAccent,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Heavier body version',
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

class _ShootingStarContextChartCard extends StatelessWidget {
  const _ShootingStarContextChartCard();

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
        painter: _ShootingStarContextChartPainter(
          bullColor: Colors.greenAccent,
          bearColor: Colors.redAccent,
        ),
      ),
    );
  }
}

/// paints tiny Shooting Star in the header
class _ShootingStarIconPainter extends CustomPainter {
  final Color bearColor;

  _ShootingStarIconPainter({required this.bearColor});

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint bodyPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;
    final Paint wickPaint = Paint()
      ..color = Colors.grey.shade400
      ..strokeWidth = 2;

    final double centerX = w * 0.5;

    // long upper wick
    canvas.drawLine(
      Offset(centerX, h * 0.10),
      Offset(centerX, h * 0.55),
      wickPaint,
    );

    // small body near low
    final RRect body = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        centerX - w * 0.14,
        h * 0.55,
        centerX + w * 0.14,
        h * 0.72,
      ),
      const Radius.circular(3),
    );
    canvas.drawRRect(body, bodyPaint);

    // tiny lower wick
    canvas.drawLine(
      Offset(centerX, h * 0.72),
      Offset(centerX, h * 0.82),
      wickPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _ShootingStarIconPainter oldDelegate) {
    return oldDelegate.bearColor != bearColor;
  }
}

class _ClassicShootingStarPainter extends CustomPainter {
  final Color bearColor;

  _ClassicShootingStarPainter({required this.bearColor});

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint bodyPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;
    final Paint wickPaint = Paint()
      ..color = Colors.grey.shade500
      ..strokeWidth = 1.6;

    final double centerX = w * 0.5;
    final double bodyWidth = w * 0.32;

    // upper wick
    canvas.drawLine(
      Offset(centerX, h * 0.10),
      Offset(centerX, h * 0.56),
      wickPaint,
    );

    // small body
    final RRect body = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        centerX - bodyWidth / 2,
        h * 0.56,
        centerX + bodyWidth / 2,
        h * 0.74,
      ),
      const Radius.circular(3),
    );
    canvas.drawRRect(body, bodyPaint);

    // small lower wick
    canvas.drawLine(
      Offset(centerX, h * 0.74),
      Offset(centerX, h * 0.82),
      wickPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _ClassicShootingStarPainter oldDelegate) {
    return oldDelegate.bearColor != bearColor;
  }
}

class _HeavierBodyShootingStarPainter extends CustomPainter {
  final Color bearColor;

  _HeavierBodyShootingStarPainter({required this.bearColor});

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint bodyPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;
    final Paint wickPaint = Paint()
      ..color = Colors.grey.shade500
      ..strokeWidth = 1.6;

    final double centerX = w * 0.5;
    final double bodyWidth = w * 0.36;

    // upper wick
    canvas.drawLine(
      Offset(centerX, h * 0.12),
      Offset(centerX, h * 0.58),
      wickPaint,
    );

    // slightly bigger body
    final RRect body = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        centerX - bodyWidth / 2,
        h * 0.58,
        centerX + bodyWidth / 2,
        h * 0.78,
      ),
      const Radius.circular(3),
    );
    canvas.drawRRect(body, bodyPaint);

    // small lower wick
    canvas.drawLine(
      Offset(centerX, h * 0.78),
      Offset(centerX, h * 0.86),
      wickPaint,
    );
  }

  @override
  bool shouldRepaint(
      covariant _HeavierBodyShootingStarPainter oldDelegate,
      ) {
    return oldDelegate.bearColor != bearColor;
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

class _ShootingStarContextChartPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _ShootingStarContextChartPainter({
    required this.bullColor,
    required this.bearColor,
  });

  static const List<_ContextCandle> _candles = [
    // left side: up trend
    _ContextCandle(isBull: true, open: 0.70, close: 0.60, high: 0.58, low: 0.74),
    _ContextCandle(isBull: true, open: 0.66, close: 0.54, high: 0.52, low: 0.70),
    _ContextCandle(isBull: false, open: 0.54, close: 0.58, high: 0.50, low: 0.62),
    _ContextCandle(isBull: true, open: 0.60, close: 0.50, high: 0.48, low: 0.64),
    _ContextCandle(isBull: true, open: 0.56, close: 0.46, high: 0.44, low: 0.60),

    // candle 5: strong bullish into resistance
    _ContextCandle(isBull: true, open: 0.52, close: 0.40, high: 0.38, low: 0.56),

    // candle 6: Shooting Star
    _ContextCandle(isBull: false, open: 0.42, close: 0.44, high: 0.30, low: 0.48),

    // right side: small roll over / pullback
    _ContextCandle(isBull: false, open: 0.44, close: 0.52, high: 0.40, low: 0.56),
    _ContextCandle(isBull: false, open: 0.52, close: 0.58, high: 0.48, low: 0.64),
    _ContextCandle(isBull: true, open: 0.60, close: 0.56, high: 0.54, low: 0.62),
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

    const int shootingIndex = 6;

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

    // highlight Shooting Star candle
    final double ssCenterX = (shootingIndex + 0.5) * gap;
    final double top = h * 0.26;
    final double bottom = h * 0.74;

    final Paint highlightPaint = Paint()
      ..color = bearColor.withOpacity(0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawOval(
      Rect.fromLTRB(
        ssCenterX - bodyWidth * 1.4,
        top,
        ssCenterX + bodyWidth * 1.4,
        bottom,
      ),
      highlightPaint,
    );

    // arrow and label (label in white for visibility on dark)
    final Offset arrowStart = Offset(ssCenterX, top - h * 0.02);
    final Offset arrowEnd = Offset(ssCenterX - bodyWidth * 2.8, top - h * 0.20);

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

    final textSpan = const TextSpan(
      text: 'Shooting Star at resistance\npossible bearish shift',
      style: TextStyle(
        fontSize: 10,
        color: Colors.white, // white for visibility
      ),
    );
    final TextPainter textPainter = TextPainter(
      text: textSpan,
      textAlign: TextAlign.right,
      textDirection: TextDirection.ltr,
    );
    textPainter.layout(
      minWidth: 0,
      maxWidth: size.width * 0.6,
    );
    final Offset labelOffset = Offset(
      arrowEnd.dx - textPainter.width + 4,
      arrowEnd.dy - textPainter.height - 2,
    );
    textPainter.paint(canvas, labelOffset);
  }

  @override
  bool shouldRepaint(
      covariant _ShootingStarContextChartPainter oldDelegate,
      ) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
  }
}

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
