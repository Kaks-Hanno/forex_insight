import 'package:flutter/material.dart';
import '../quiz/taking_partials_quiz.dart'; // Import the quiz page

class TakingPartialsPage extends StatelessWidget {
  const TakingPartialsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primary = Colors.greenAccent; // keep it consistent with your buttons

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          'Take Partials',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.greenAccent,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
             onPressed: () {
  Navigator.of(context).push(
    PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const TakingPartialsQuizPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final tween = Tween<Offset>(
          begin: const Offset(1.0, 0.0), // start from right
          end: Offset.zero,
        );
        final curvedAnimation =
            CurvedAnimation(parent: animation, curve: Curves.easeInOut);
        return SlideTransition(
          position: tween.animate(curvedAnimation),
          child: child,
        );
      },
    ),
  );
},

              child: const Text(
                'Attempt Quiz',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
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
                _TakePartialsHeaderCard(primary: primary),

                const SizedBox(height: 16),

                const _SectionTitle('1. What does taking partials mean'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'Taking partials means closing a portion of your position at planned levels as price '
                      'moves in your favor.\n\n'
                      'Instead of holding the full position until the final target or stop loss, you lock in '
                      'profit along the way and reduce risk on the remaining size.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. Why traders take partial profits'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Lock in profit as price reaches key levels instead of giving everything back on reversals.',
                    'Reduce position size as the trade matures so your emotional pressure goes down.',
                    'Create a balance between letting trades run and not being too greedy.',
                    'Smooth your equity curve over many trades, not just one lucky setup.',
                  ],
                ),

                const SizedBox(height: 20),

                const _SectionTitle('Visual example on a simple chart'),
                const SizedBox(height: 8),
                Text(
                  'Below is a small uptrend example with an entry and multiple partial take profit levels. '
                      'Labels are placed in the free space on the right, not on top of the candles.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color: theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                const _PartialsContextChartCard(),

                const SizedBox(height: 20),

                const _SectionTitle('3. Simple example of partial exits'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Enter long at a demand zone with a clear stop loss below the low.',
                    'First partial at 1R (price has moved one unit of risk in your favor) to cover risk.',
                    'Second partial at 2R or at a major structure level on the chart.',
                    'Let a small runner continue to the higher timeframe target while the stop is trailed.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('4. How partials help psychology'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'Once you secure some profit, it becomes easier to follow your plan and avoid closing the trade early '
                      'out of fear. A smaller remaining size is easier to hold to the final target or invalidation level.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('5. Mistakes to avoid when taking partials'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Closing too much size on the first partial and leaving almost nothing to run.',
                    'Taking partials randomly with no planned levels or reason.',
                    'Moving stop loss too aggressively just because a small partial was taken.',
                    'Cutting winners very fast while letting losers hit full stop loss every time.',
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
                        Icons.pie_chart_rounded,
                        size: 18,
                        color: primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Taking partials works best when it is planned before you enter the trade. '
                              'Decide your partial levels, risk per trade and final target, then execute the plan '
                              'instead of reacting emotionally to every candle.',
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

class _TakePartialsHeaderCard extends StatelessWidget {
  final Color primary;

  const _TakePartialsHeaderCard({required this.primary});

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
            child: const Icon(
              Icons.analytics_rounded,
              color: Colors.greenAccent,
              size: 32,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Secure profit while the trade runs',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Taking partials is a way to scale out of a position at planned levels, reduce risk '
                      'and still give the trade room to reach the higher target.',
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

/// Context chart card

class _PartialsContextChartCard extends StatelessWidget {
  const _PartialsContextChartCard();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: 190,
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
        painter: _PartialsContextChartPainter(
          bullColor: Colors.greenAccent,
          bearColor: Colors.redAccent,
        ),
      ),
    );
  }
}

class _PartialsContextChartPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _PartialsContextChartPainter({
    required this.bullColor,
    required this.bearColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    // Reserve right side for labels
    final double chartRight = w * 0.7;
    final int count = 22;
    final double gap = chartRight / count;
    final double bodyWidth = gap * 0.55;

    final Paint gridPaint = Paint()
      ..color = Colors.grey.shade400.withOpacity(0.35)
      ..strokeWidth = 0.7;

    final double baseLine = h * 0.85;
    canvas.drawLine(
      Offset(0, baseLine),
      Offset(chartRight, baseLine),
      gridPaint,
    );

    final Paint wickPaint = Paint()
      ..color = Colors.grey.shade600
      ..strokeWidth = 1.0;

    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    final Paint bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;

    // Draw candles in a gentle uptrend
    int entryIndex = 5;

    for (int i = 0; i < count; i++) {
      final double centerX = (i + 0.5) * gap;

      final bool isBull = i % 4 != 1; // mostly bullish, some small pullbacks

      // create a stepping up base for highs/lows
      final double progress = i / (count - 1);
      final double mid = 0.78 - 0.30 * progress; // moves up over time
      final double range = 0.08 + 0.03 * (i % 3);

      double openY;
      double closeY;

      if (isBull) {
        openY = h * (mid + range * 0.6);
        closeY = h * (mid - range * 0.4);
      } else {
        openY = h * (mid - range * 0.2);
        closeY = h * (mid + range * 0.5);
      }

      final double highY = h * (mid - range);
      final double lowY = h * (mid + range);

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
      canvas.drawRRect(body, isBull ? bullPaint : bearPaint);

      // simple highlight on the entry candle body border
      if (i == entryIndex) {
        final Paint entryOutline = Paint()
          ..color = bullColor.withOpacity(0.9)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2;
        canvas.drawRRect(body, entryOutline);
      }
    }

    // Horizontal levels for partials (across chart area only)
    final Paint levelPaint = Paint()
      ..color = bullColor.withOpacity(0.7)
      ..strokeWidth = 1.2;

    final double entryY = h * 0.74;
    final double partial1Y = h * 0.60;
    final double partial2Y = h * 0.48;
    final double finalY = h * 0.38;

    void drawLevel(double y) {
      canvas.drawLine(
        Offset(0, y),
        Offset(chartRight, y),
        levelPaint,
      );
    }

    drawLevel(entryY);
    drawLevel(partial1Y);
    drawLevel(partial2Y);
    drawLevel(finalY);

    // Labels in free space on the right side
    final TextStyle labelStyle = const TextStyle(
      fontSize: 10,
      color: Colors.white,
    );

    void drawLabel(String text, double y) {
      final textSpan = TextSpan(
        text: text,
        style: labelStyle,
      );
      final tp = TextPainter(
        text: textSpan,
        textAlign: TextAlign.left,
        textDirection: TextDirection.ltr,
      );
      tp.layout(
        minWidth: 0,
        maxWidth: size.width * 0.28,
      );
      final offset = Offset(chartRight + 6, y - tp.height / 2);
      tp.paint(canvas, offset);
    }

    drawLabel('Entry zone\nrisk defined', entryY);
    drawLabel('First partial\nlock some profit', partial1Y);
    drawLabel('Second partial\ncover most of position', partial2Y);
    drawLabel('Runner target\nhigher timeframe level', finalY);

    // Arrow from entry candle low toward first partial
    final double arrowStartX = (entryIndex + 0.5) * gap;
    final Offset arrowStart = Offset(arrowStartX, entryY + 14);
    final Offset arrowEnd = Offset(arrowStartX, partial1Y - 8);

    final Paint arrowPaint = Paint()
      ..color = bullColor
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;

    canvas.drawLine(arrowStart, arrowEnd, arrowPaint);

    final Path head = Path()
      ..moveTo(arrowEnd.dx, arrowEnd.dy)
      ..lineTo(arrowEnd.dx - 4, arrowEnd.dy + 7)
      ..lineTo(arrowEnd.dx + 4, arrowEnd.dy + 7)
      ..close();

    final Paint headFill = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;

    canvas.drawPath(head, headFill);
  }

  @override
  bool shouldRepaint(covariant _PartialsContextChartPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
  }
}

/// Text helpers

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
