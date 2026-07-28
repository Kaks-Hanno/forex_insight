import 'package:flutter/material.dart';
import '../quiz/demand_quiz.dart';

class DemandPage extends StatelessWidget {
  const DemandPage({super.key});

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
          'Demand',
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
                    const DemandQuizPage(),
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
                _DemandHeaderCard(primary: primary),

                const SizedBox(height: 16),

                const _SectionTitle('1. What is a demand zone'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'A demand zone is an area on the chart where buy orders '
                      'are stacked and aggressive buyers have previously pushed '
                      'price strongly away from that level.\n\n'
                      'When price returns to that zone later, traders watch to see '
                      'if buyers step in again and defend it, creating a potential '
                      'long opportunity with clear invalidation below the zone.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. Key characteristics of a demand zone'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Price pauses, accumulates orders, then leaves with a strong impulsive move up.',
                    'The base candles are usually tight and overlapping before the strong move away.',
                    'The origin of the move often sits near a clear low or liquidity sweep.',
                    'When price revisits the zone, reactions can be sharp if fresh orders remain there.',
                  ],
                ),

                const SizedBox(height: 20),

                const _SectionTitle('Visual example'),
                const SizedBox(height: 8),
                Text(
                  'Below is a simplified chart with many candles. '
                      'You can see a demand zone highlighted at the bottom, '
                      'a strong move away, and a later retest that offers a '
                      'potential long entry with the stop below the zone.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color: theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                const _DemandContextChartCard(),

                const SizedBox(height: 20),

                const _SectionTitle('3. Market psychology at demand'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Smart money accumulates long positions while price is trading in the base.',
                    'Once enough orders are filled, an imbalance appears and price displaces strongly up.',
                    'Traders who missed the move wait for price to revisit the zone to join the buyers.',
                    'Shorts who sold into the move may have stops just above the zone, adding fuel if it holds.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('4. Common ways traders use demand'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Marking demand zones on higher timeframes and entering on refined zones on lower timeframes.',
                    'Setting alerts when price revisits a demand area instead of staring at every candle.',
                    'Using confirmation (rejection wicks, engulfing candles, market structure shift) before entering.',
                    'Placing stop loss just below the zone, with targets at previous highs or opposing supply areas.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('5. Mistakes to avoid with demand zones'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Trading every small pause as a “zone” without a real impulsive move away.',
                    'Buying just because price is low, with no clear structure or higher timeframe context.',
                    'Ignoring how many times a zone has been tapped – fresh zones usually work better.',
                    'Forgetting to define invalidation below the zone and over-leveraging into it.',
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
                        Icons.align_vertical_bottom_rounded,
                        size: 18,
                        color: primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'A demand zone is just a location. The edge comes from how you '
                              'combine it with trend, higher timeframe bias, liquidity and proper risk management.',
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

class _DemandHeaderCard extends StatelessWidget {
  final Color primary;

  const _DemandHeaderCard({required this.primary});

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
              color:
              isDark ? Colors.white.withOpacity(0.04) : primary.withOpacity(0.06),
            ),
            child: CustomPaint(
              painter: _DemandMiniPainter(
                bullColor: Colors.greenAccent,
                baseColor: Colors.grey.shade400,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Zone where buyers step in',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Demand zones mark areas where buy orders stacked in the past '
                      'and pushed price away with strength. Later retests can offer '
                      'high quality long setups when the zone still holds.',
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

/// Small header mini chart: demand base + impulsive move

class _DemandMiniPainter extends CustomPainter {
  final Color bullColor;
  final Color baseColor;

  _DemandMiniPainter({
    required this.bullColor,
    required this.baseColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint basePaint = Paint()
      ..color = baseColor.withOpacity(0.5)
      ..style = PaintingStyle.fill;

    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;

    final Paint linePaint = Paint()
      ..color = bullColor
      ..strokeWidth = 1.4;

    final double demandTop = h * 0.70;
    final double demandBottom = h * 0.86;
    final double demandLeft = w * 0.10;
    final double demandRight = w * 0.70;

    // Demand zone rectangle
    final RRect zone = RRect.fromRectAndRadius(
      Rect.fromLTRB(demandLeft, demandTop, demandRight, demandBottom),
      const Radius.circular(4),
    );
    canvas.drawRRect(zone, basePaint);

    // A few small base candles inside the zone
    final double gap = (demandRight - demandLeft) / 4;
    for (int i = 0; i < 3; i++) {
      final double centerX = demandLeft + gap * (i + 0.5);
      final double bodyWidth = gap * 0.45;
      final double bodyTop = demandTop + h * 0.03;
      final double bodyBottom = demandBottom - h * 0.03;

      final RRect body = RRect.fromRectAndRadius(
        Rect.fromLTRB(
          centerX - bodyWidth / 2,
          bodyTop,
          centerX + bodyWidth / 2,
          bodyBottom,
        ),
        const Radius.circular(2),
      );
      canvas.drawRRect(body, basePaint);
    }

    // One strong bullish candle leaving the zone
    final double candleCenterX = w * 0.78;
    final double bullBodyTop = h * 0.30;
    final double bullBodyBottom = demandTop + h * 0.02;
    final double bullBodyWidth = w * 0.16;

    // Wick
    canvas.drawLine(
      Offset(candleCenterX, h * 0.18),
      Offset(candleCenterX, bullBodyTop),
      linePaint,
    );
    canvas.drawLine(
      Offset(candleCenterX, bullBodyBottom),
      Offset(candleCenterX, h * 0.86),
      linePaint,
    );

    final RRect bullBody = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        candleCenterX - bullBodyWidth / 2,
        bullBodyTop,
        candleCenterX + bullBodyWidth / 2,
        bullBodyBottom,
      ),
      const Radius.circular(3),
    );
    canvas.drawRRect(bullBody, bullPaint);
  }

  @override
  bool shouldRepaint(covariant _DemandMiniPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.baseColor != baseColor;
  }
}

/// Big chart card with many candles and a demand zone retest

class _DemandContextChartCard extends StatelessWidget {
  const _DemandContextChartCard();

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
        painter: _DemandContextChartPainter(
          bullColor: Colors.greenAccent,
          bearColor: Colors.redAccent,
        ),
      ),
    );
  }
}

class _DemandContextChartPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _DemandContextChartPainter({
    required this.bullColor,
    required this.bearColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final int count = 22;
    final double gap = w / count;
    final double bodyWidth = gap * 0.55;

    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    final Paint bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;
    final Paint neutralPaint = Paint()
      ..color = Colors.grey.shade400
      ..style = PaintingStyle.fill;
    final Paint wickPaint = Paint()
      ..color = Colors.grey.shade600
      ..strokeWidth = 1.1;

    // Demand zone range (y)
    final double demandTop = h * 0.72;
    final double demandBottom = h * 0.88;

    // Draw demand zone rectangle spanning candles 4–10
    final double zoneLeft = (4 + 0.1) * gap;
    final double zoneRight = (10 + 0.9) * gap;
    final Paint zonePaint = Paint()
      ..color = Colors.greenAccent.withOpacity(0.10)
      ..style = PaintingStyle.fill;
    final Paint zoneBorder = Paint()
      ..color = Colors.greenAccent.withOpacity(0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final RRect zone = RRect.fromRectAndRadius(
      Rect.fromLTRB(zoneLeft, demandTop, zoneRight, demandBottom),
      const Radius.circular(4),
    );
    canvas.drawRRect(zone, zonePaint);
    canvas.drawRRect(zone, zoneBorder);

    // Generate candles
    for (int i = 0; i < count; i++) {
      final double centerX = (i + 0.5) * gap;

      late double openY;
      late double closeY;
      late double highY;
      late double lowY;
      late Paint bodyPaint;

      if (i < 4) {
        // Pre-drop noisy action
        bodyPaint = i % 2 == 0 ? neutralPaint : bearPaint;
        final double base = 0.48 + 0.10 * (i % 3) / 2;
        final double range = 0.10;
        final bool bearish = i % 3 == 1;
        final double top = h * base;
        final double bottom = h * (base + range);
        if (bearish) {
          openY = top;
          closeY = bottom;
        } else {
          openY = bottom;
          closeY = top;
        }
        highY = top - h * 0.04;
        lowY = bottom + h * 0.04;
      } else if (i >= 4 && i <= 9) {
        // Base inside demand zone
        bodyPaint = neutralPaint;
        final double bodyTop = demandTop + h * 0.02;
        final double bodyBottom = demandBottom - h * 0.02;
        openY = bodyBottom;
        closeY = bodyTop;
        highY = demandTop - h * 0.02;
        lowY = demandBottom + h * 0.02;
      } else if (i == 10 || i == 11) {
        // Strong move away (bullish)
        bodyPaint = bullPaint;
        final double top = h * (0.40 - 0.05 * (i - 10));
        final double bottom = demandTop + h * 0.02;
        openY = bottom;
        closeY = top;
        highY = top - h * 0.04;
        lowY = bottom + h * 0.04;
      } else if (i > 11 && i < 17) {
        // Trend up
        final bool isBull = i % 3 != 0;
        bodyPaint = isBull ? bullPaint : bearPaint;
        final double base = 0.50 - 0.04 * (i - 11);
        final double range = 0.12;
        final double top = h * base;
        final double bottom = h * (base + range);
        if (isBull) {
          openY = bottom;
          closeY = top;
        } else {
          openY = top;
          closeY = bottom;
        }
        highY = top - h * 0.04;
        lowY = bottom + h * 0.04;
      } else if (i == 17 || i == 18) {
        // Pullback back towards demand (mostly bearish)
        bodyPaint = bearPaint;
        final double top = h * (0.38 + 0.08 * (i - 17));
        final double bottom = h * (0.62 + 0.08 * (i - 17));
        openY = top;
        closeY = bottom;
        highY = top - h * 0.04;
        lowY = bottom + h * 0.04;
      } else if (i == 19) {
        // Retest candle that dips into demand
        bodyPaint = bearPaint;
        openY = h * 0.64;
        closeY = h * 0.76;
        highY = h * 0.60;
        lowY = h * 0.86;
      } else if (i == 20 || i == 21) {
        // Reaction up from demand
        bodyPaint = bullPaint;
        final double top = h * (0.52 - 0.06 * (i - 20));
        final double bottom = h * (0.76 - 0.04 * (i - 20));
        openY = bottom;
        closeY = top;
        highY = top - h * 0.04;
        lowY = bottom + h * 0.04;
      }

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
      canvas.drawRRect(body, bodyPaint);
    }

    // Arrow showing possible long entry after retest
    final double entryX = (19 + 0.5) * gap;
    final Offset start = Offset(entryX, h * 0.95);
    final Offset end = Offset(entryX, h * 0.78);

    final Paint arrowPaint = Paint()
      ..color = bullColor
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke;

    canvas.drawLine(start, end, arrowPaint);

    final Path head = Path()
      ..moveTo(end.dx, end.dy)
      ..lineTo(end.dx - 5, end.dy + 8)
      ..lineTo(end.dx + 5, end.dy + 8)
      ..close();
    final Paint headFill = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(head, headFill);

    // Text in free space on the right, not over candles
    final textSpan = const TextSpan(
      text: 'Demand zone\nRetest and possible long\nwith stop under the zone',
      style: TextStyle(
        fontSize: 10,
        color: Colors.white,
      ),
    );
    final TextPainter tp = TextPainter(
      text: textSpan,
      textAlign: TextAlign.left,
      textDirection: TextDirection.ltr,
    );
    tp.layout(
      minWidth: 0,
      maxWidth: size.width * 0.45,
    );
    final Offset textOffset = Offset(
      w * 0.52,
      h * 0.12,
    );
    tp.paint(canvas, textOffset);
  }

  @override
  bool shouldRepaint(covariant _DemandContextChartPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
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
