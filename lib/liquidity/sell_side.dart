import 'package:flutter/material.dart';
import '../quiz/sell_side_quiz.dart';

class SellSidePage extends StatelessWidget {
  const SellSidePage({super.key});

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
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Sell-Side Liquidity',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
        ),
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
          const SellSideQuizPage(),
      transitionsBuilder:
          (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0); // Start from right
        const end = Offset.zero;
        final tween = Tween(begin: begin, end: end)
            .chain(CurveTween(curve: Curves.easeInOut));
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
                _SellSideHeaderCard(primary: primary),

                const SizedBox(height: 16),

                const _SectionTitle('1. What is sell-side liquidity'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'Sell-side liquidity is the money sitting under lows. '
                      'These are mainly stop loss orders from buyers and pending sell orders below obvious lows.\n\n'
                      'When price trades below these lows, it taps into that liquidity. '
                      'Smart money often uses this to fill sell positions or trigger moves in the opposite direction.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. Where sell-side liquidity usually sits'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Under equal lows or very clean swing lows.',
                    'Below trendline touches where many traders place stops.',
                    'Under obvious support zones that everyone can see.',
                    'Near areas where retail traders aggressively buy and tuck stops just below the level.',
                  ],
                ),

                const SizedBox(height: 20),

                const _SectionTitle('Visual example'),
                const SizedBox(height: 8),
                Text(
                  'Below is a mini chart with many candles. '
                      'Price respects a support zone several times, building buy stops just under the lows. '
                      'Later there is a sharp wick through the level that clears those stops and then price reacts.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                const _SellSideContextChartCard(),

                const SizedBox(height: 20),

                const _SectionTitle('3. Market psychology behind sell-side liquidity'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Retail buyers often enter long at support and hide stops just below the low.',
                    'Over time, many stops cluster in the same area, creating a pool of liquidity.',
                    'Smart money can run price below that level to trigger those stops and open their own positions at better prices.',
                    'After the stops are taken, price often snaps back inside the range or even reverses direction.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('4. Common ways traders use sell-side liquidity'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Waiting for a clean low or trendline to be broken by a wick and then price to close back above the level.',
                    'Using the sweep of lows as confirmation around higher timeframe demand or key support.',
                    'Entering after the liquidity grab with a defined stop below the extreme wick.',
                    'Combining liquidity sweeps with structure, order blocks, imbalance and time of day.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('5. Mistakes to avoid'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Assuming every break of a low is a liquidity grab and instant reversal.',
                    'Trying to catch the exact wick without any confirmation or structure.',
                    'Ignoring higher timeframe direction and trading sweeps against a strong trend.',
                    'Risking too much just because the move looks clean on one screenshot.',
                  ],
                ),

                const SizedBox(height: 20),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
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
                        Icons.waterfall_chart_rounded,
                        size: 18,
                        color: primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'The goal is not to force a trade every time a low is broken. '
                              'The edge comes from understanding where the liquidity sits, how higher timeframe structure looks, '
                              'and only acting when the story makes sense.',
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

/// header card with small mini sell-side liquidity visual

class _SellSideHeaderCard extends StatelessWidget {
  final Color primary;

  const _SellSideHeaderCard({required this.primary});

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
              painter: _SellSideMiniPainter(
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
                  'Stops resting under market lows',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Sell-side liquidity is the pool of orders under lows. '
                      'Price can dip below these levels to collect sell orders before deciding the next move.',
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

class _SellSideMiniPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _SellSideMiniPainter({
    required this.bullColor,
    required this.bearColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    final Paint bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;

    final Paint levelPaint = Paint()
      ..color = Colors.white.withOpacity(0.8)
      ..strokeWidth = 1.2;

    final double baseY = h * 0.72;
    final double left = w * 0.10;
    final double right = w * 0.90;

    canvas.drawLine(
      Offset(left, baseY),
      Offset(right, baseY),
      levelPaint,
    );

    final double bodyWidth = w * 0.14;
    final List<double> xs = [
      w * 0.22,
      w * 0.40,
      w * 0.58,
      w * 0.76,
    ];

    for (int i = 0; i < xs.length; i++) {
      final double x = xs[i];
      final bool isBear = i.isOdd;
      final double topBody = h * (0.40 + 0.05 * i);
      final double bottomBody = baseY - 2;

      final RRect body = RRect.fromRectAndRadius(
        Rect.fromLTRB(
          x - bodyWidth / 2,
          topBody,
          x + bodyWidth / 2,
          bottomBody,
        ),
        const Radius.circular(3),
      );
      canvas.drawRRect(body, isBear ? bearPaint : bullPaint);

      final Paint wickPaint = Paint()
        ..color = Colors.white.withOpacity(0.9)
        ..strokeWidth = 1.3;

      canvas.drawLine(
        Offset(x, topBody - 6),
        Offset(x, bottomBody + 6),
        wickPaint,
      );
    }

    final double sweepX = w * 0.70;
    final double sweepHigh = h * 0.46;
    final double sweepLow = h * 0.88;

    final Paint sweepPaint = Paint()
      ..color = bearColor
      ..strokeWidth = 1.5;

    canvas.drawLine(
      Offset(sweepX, sweepHigh),
      Offset(sweepX, sweepLow),
      sweepPaint,
    );

    final RRect sweepBody = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        sweepX - bodyWidth / 2,
        h * 0.62,
        sweepX + bodyWidth / 2,
        h * 0.80,
      ),
      const Radius.circular(3),
    );
    canvas.drawRRect(sweepBody, bearPaint);
  }

  @override
  bool shouldRepaint(covariant _SellSideMiniPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
  }
}

/// context chart with many candles and sweep under lows

class _SellSideContextChartCard extends StatelessWidget {
  const _SellSideContextChartCard();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: 180,
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: isDark
            ? Colors.black.withOpacity(0.90)
            : const Color(0xFF0B1120),
        border: Border.all(
          color: Colors.white.withOpacity(0.16),
          width: 0.9,
        ),
      ),
      child: CustomPaint(
        painter: _SellSideContextChartPainter(
          bullColor: Colors.greenAccent,
          bearColor: Colors.redAccent,
        ),
      ),
    );
  }
}

class _SellSideContextChartPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _SellSideContextChartPainter({
    required this.bullColor,
    required this.bearColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final int count = 24; // many candles
    final double gap = w / count;
    final double bodyWidth = gap * 0.55;

    final Paint gridPaint = Paint()
      ..color = Colors.white.withOpacity(0.15)
      ..strokeWidth = 0.7;

    final double supportY = h * 0.72;

    canvas.drawLine(
      Offset(0, supportY),
      Offset(w, supportY),
      gridPaint,
    );

    final Paint wickPaint = Paint()
      ..color = Colors.white.withOpacity(0.65)
      ..strokeWidth = 1.0;

    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    final Paint bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;
    final Paint neutralPaint = Paint()
      ..color = Colors.blueGrey.shade300.withOpacity(0.7)
      ..style = PaintingStyle.fill;

    const int sweepIndex = 15;

    for (int i = 0; i < count; i++) {
      final double centerX = (i + 0.5) * gap;

      late double openY;
      late double closeY;
      late double highY;
      late double lowY;
      late Paint bodyPaint;

      if (i == sweepIndex) {
        bodyPaint = bearPaint;
        openY = h * 0.68;
        closeY = h * 0.78;
        highY = h * 0.58;
        lowY = h * 0.90;
      } else {
        final bool bullish = i % 3 != 0;
        bodyPaint = bullish ? bullPaint : neutralPaint;

        final double base = 0.60 + 0.05 * ((i % 5) / 4.0);
        final double range = 0.10 + 0.05 * ((i % 4) / 3.0);

        final double top = h * (base - range / 2);
        final double bottom = h * (base + range / 2);

        if (bullish) {
          closeY = top;
          openY = bottom;
        } else {
          closeY = bottom;
          openY = top;
        }

        highY = top - h * 0.03;
        lowY = bottom + h * 0.03;

        if (i == sweepIndex - 2 || i == sweepIndex - 1) {
          lowY = supportY + h * 0.02;
          highY = supportY - h * 0.10;
        }
      }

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
      canvas.drawRRect(body, bodyPaint);
    }

    final Paint zonePaint = Paint()
      ..color = Colors.white.withOpacity(0.08);
    final Rect zoneRect = Rect.fromLTRB(
      0,
      supportY - h * 0.03,
      w,
      supportY + h * 0.03,
    );
    canvas.drawRect(zoneRect, zonePaint);

    final double sweepX = (sweepIndex + 0.5) * gap;

    final Paint arrowPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final Offset arrowStart = Offset(
      sweepX,
      h * 0.20,
    );
    final Offset arrowEnd = Offset(
      sweepX,
      h * 0.55,
    );

    canvas.drawLine(arrowStart, arrowEnd, arrowPaint);

    final Path head = Path()
      ..moveTo(arrowEnd.dx, arrowEnd.dy)
      ..lineTo(arrowEnd.dx - 5, arrowEnd.dy - 8)
      ..lineTo(arrowEnd.dx + 5, arrowEnd.dy - 8)
      ..close();
    final Paint headFill = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawPath(head, headFill);

    final textSpan = const TextSpan(
      text: 'Stops under equal lows\nsell-side liquidity cleared here',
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
      maxWidth: size.width * 0.55,
    );
    final Offset labelOffset = Offset(
      sweepX - tp.width - 10,
      h * 0.12,
    );
    tp.paint(canvas, labelOffset);
  }

  @override
  bool shouldRepaint(covariant _SellSideContextChartPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
  }
}

/// simple text helpers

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
