import 'package:flutter/material.dart';
import '../quiz/uptrend_quiz.dart';

class UptrendPage extends StatelessWidget {
  const UptrendPage({Key? key}) : super(key: key);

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
          'Uptrend',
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
                    const UptrendQuizPage(),
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                      final curved = CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeInOut,
                      );
                      final offsetTween = Tween<Offset>(
                        begin: const Offset(0.06, 0.0),
                        end: Offset.zero,
                      );
                      return FadeTransition(
                        opacity: curved,
                        child: SlideTransition(
                          position: offsetTween.animate(curved),
                          child: child,
                        ),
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
                _UptrendHeaderCard(primary: primary),

                const SizedBox(height: 16),

                const _SectionTitle('1. What is an uptrend'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'An uptrend is a market condition where price keeps printing higher highs '
                      'and higher lows.\n\n'
                      'Buyers are generally in control, and each pullback finds support above the previous low, '
                      'showing demand stepping in at higher prices over time.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. Structure of an uptrend'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Price makes a series of higher highs and higher lows.',
                    'Impulsive legs move up with strong bullish candles.',
                    'Pullbacks are usually smaller and more corrective.',
                    'The trend is clearer on higher timeframes like H4, daily or weekly.',
                  ],
                ),

                const SizedBox(height: 20),

                const _SectionTitle('Visual example'),
                const SizedBox(height: 8),
                Text(
                  'Below is a mini chart example with multiple candles. '
                      'Notice how each swing low is higher than the previous one and how the trendline sits under price.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                const _UptrendContextChartCard(),

                const SizedBox(height: 20),

                const _SectionTitle('3. Market psychology behind an uptrend'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Buyers are willing to pay higher prices over time.',
                    'Sellers push price down during pullbacks, but demand steps in earlier and earlier.',
                    'Breaks of previous highs attract new buyers and stop losses from late sellers.',
                    'The general expectation becomes that dips might be opportunities, not a full reversal.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('4. Common ways traders use uptrends'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Buying pullbacks into higher timeframe support or demand zones.',
                    'Using trendlines or moving averages as dynamic support areas.',
                    'Entering after a higher low is formed and confirmed.',
                    'Taking partial profits near previous highs or key resistance levels.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('5. Mistakes to avoid in an uptrend'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Chasing price at the extreme high with no plan for pullbacks.',
                    'Shorting every small red candle against a strong trend.',
                    'Forgetting that higher timeframe structure is more important than noise on lower timeframes.',
                    'Ignoring risk management and over leveraging just because price has been going up.',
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
                        Icons.trending_up_rounded,
                        size: 18,
                        color: primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'An uptrend is not a straight line. Clean trades usually come from waiting '
                              'for price to pull back to a level, confirm rejection, then aligning with the trend, '
                              'instead of entering randomly in the middle of a move.',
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

/// Header card with small uptrend mini chart

class _UptrendHeaderCard extends StatelessWidget {
  final Color primary;

  const _UptrendHeaderCard({required this.primary});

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
              painter: _UptrendMiniPainter(
                bullColor: Colors.greenAccent,
                neutralColor: Colors.grey.shade400,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Series of higher highs and higher lows',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Uptrends show a clear bias to the upside. Each dip is bought higher than the last, '
                      'and structure confirms that buyers are still in control.',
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

class _UptrendMiniPainter extends CustomPainter {
  final Color bullColor;
  final Color neutralColor;

  _UptrendMiniPainter({
    required this.bullColor,
    required this.neutralColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint axisPaint = Paint()
      ..color = neutralColor.withOpacity(0.6)
      ..strokeWidth = 1.2;

    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;

    final Paint linePaint = Paint()
      ..color = bullColor
      ..strokeWidth = 1.6;

    final double bottom = h * 0.80;
    final double left = w * 0.12;
    final double right = w * 0.90;

    // base axis
    canvas.drawLine(
      Offset(left, bottom),
      Offset(right, bottom),
      axisPaint,
    );

    final int points = 4;
    final List<Offset> swingPoints = [];
    for (int i = 0; i < points; i++) {
      final double x = left + (i / (points - 1)) * (right - left);
      final double y = h * (0.70 - 0.12 * i);
      swingPoints.add(Offset(x, y));
    }

    for (int i = 0; i < swingPoints.length - 1; i++) {
      canvas.drawLine(swingPoints[i], swingPoints[i + 1], linePaint);
    }

    final double bodyWidth = w * 0.13;
    for (final pt in swingPoints) {
      final RRect body = RRect.fromRectAndRadius(
        Rect.fromLTRB(
          pt.dx - bodyWidth / 2,
          pt.dy,
          pt.dx + bodyWidth / 2,
          bottom,
        ),
        const Radius.circular(3),
      );
      canvas.drawRRect(body, bullPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _UptrendMiniPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.neutralColor != neutralColor;
  }
}

/// Context chart card

class _UptrendContextChartCard extends StatelessWidget {
  const _UptrendContextChartCard();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: 170,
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
        painter: _UptrendContextChartPainter(
          bullColor: Colors.greenAccent,
          bearColor: Colors.redAccent,
          labelColor: isDark ? Colors.white : Colors.black87,
        ),
      ),
    );
  }
}

class _UptrendContextChartPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;
  final Color labelColor;

  _UptrendContextChartPainter({
    required this.bullColor,
    required this.bearColor,
    required this.labelColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    // many candles to feel realistic
    final int count = 24;
    final double gap = w / count;
    final double bodyWidth = gap * 0.55;

    final Paint gridPaint = Paint()
      ..color = Colors.grey.shade400.withOpacity(0.35)
      ..strokeWidth = 0.7;

    // base axis near bottom
    canvas.drawLine(
      Offset(0, h * 0.88),
      Offset(w, h * 0.88),
      gridPaint,
    );

    final Paint wickPaint = Paint()
      ..color = Colors.grey.shade600
      ..strokeWidth = 1.1;

    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;

    final Paint bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;

    final List<Offset> swingLows = [];

    for (int i = 0; i < count; i++) {
      final double centerX = (i + 0.5) * gap;

      // upward bias
      double baseLevel = 0.82 - i * 0.018;
      if (baseLevel < 0.40) baseLevel = 0.40;
      const double range = 0.10;

      final bool bullish = i % 4 != 2; // mostly bullish, some red

      final double top = h * (baseLevel - 0.03);
      final double bottom = h * (baseLevel + range);

      final double openY = bullish ? bottom : top;
      final double closeY = bullish ? top : bottom;

      final double highY = top - h * 0.02;
      final double lowY = bottom + h * 0.02;

      final double bodyTop = openY < closeY ? openY : closeY;
      final double bodyBottom = openY < closeY ? closeY : openY;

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
          bodyTop,
          centerX + bodyWidth / 2,
          bodyBottom,
        ),
        const Radius.circular(2),
      );
      canvas.drawRRect(body, bullish ? bullPaint : bearPaint);

      // swing lows to anchor trendline
      if (i == 2 || i == 8 || i == 14 || i == 20) {
        swingLows.add(Offset(centerX, lowY));
      }
    }

    if (swingLows.length >= 2) {
      final Paint trendPaint = Paint()
        ..color = bullColor.withOpacity(0.9)
        ..strokeWidth = 1.8;

      for (int i = 0; i < swingLows.length - 1; i++) {
        canvas.drawLine(swingLows[i], swingLows[i + 1], trendPaint);
      }

      final Paint pointPaint = Paint()
        ..color = bullColor.withOpacity(0.9)
        ..style = PaintingStyle.fill;

      for (final p in swingLows) {
        canvas.drawCircle(p, 3, pointPaint);
      }
    }

    // arrow to show direction
    final Offset arrowStart = Offset(
      w * 0.10,
      h * 0.90,
    );
    final Offset arrowEnd = Offset(
      w * 0.32,
      h * 0.74,
    );

    final Paint arrowPaint = Paint()
      ..color = bullColor
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke;

    canvas.drawLine(arrowStart, arrowEnd, arrowPaint);

    final Path head = Path()
      ..moveTo(arrowEnd.dx, arrowEnd.dy)
      ..lineTo(arrowEnd.dx - 5, arrowEnd.dy + 7)
      ..lineTo(arrowEnd.dx + 3, arrowEnd.dy + 8)
      ..close();
    final Paint headFill = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(head, headFill);

    // label text in clean space (top-left), not on candles
    final textSpan = TextSpan(
      text: 'Higher highs and higher lows\nwith trendline support',
      style: TextStyle(
        fontSize: 10,
        color: labelColor,
      ),
    );

    final TextPainter tp = TextPainter(
      text: textSpan,
      textAlign: TextAlign.left,
      textDirection: TextDirection.ltr,
    );
    tp.layout(
      minWidth: 0,
      maxWidth: size.width * 0.7,
    );

    final Offset labelOffset = Offset(
      w * 0.05,
      h * 0.05,
    );
    tp.paint(canvas, labelOffset);
  }

  @override
  bool shouldRepaint(covariant _UptrendContextChartPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor ||
        oldDelegate.labelColor != labelColor;
  }
}

/// text helpers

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
