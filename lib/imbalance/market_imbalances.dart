import 'package:flutter/material.dart';
import '../quiz/market_imbalances_quiz.dart'; // Import the quiz page

class MarketImbalancesPage extends StatelessWidget {
  const MarketImbalancesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primary = theme.colorScheme.primary;

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: const Text(
          'Market Imbalances',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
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
  Navigator.push(
    context,
    PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const MarketImbalancesQuizPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0); // start from right
        const end = Offset.zero;        // end at original position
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
                _ImbalanceHeaderCard(primary: primary),
                const SizedBox(height: 16),

                const _SectionTitle('1. What are market imbalances'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'A market imbalance is when one side of the market (buyers or sellers) '
                      'is clearly stronger than the other for a moment. Price moves away quickly, '
                      'leaving areas on the chart where there was little or no two-sided trading.\n\n'
                      'These zones often look like strong candles moving in one direction with small wicks '
                      'and very little overlap with previous candles.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. How imbalances usually appear'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Fast moves in one direction with multiple strong candles in a row.',
                    'Small or almost no wicks compared to the size of the candle body.',
                    'Very little overlap between one candle and the previous one.',
                    'Often appear after a buildup of orders or around important news.',
                  ],
                ),

                const SizedBox(height: 20),

                const _SectionTitle('Visual example on mini chart'),
                const SizedBox(height: 8),
                Text(
                  'Below is a mini chart with many candles. The highlighted block shows a burst move '
                      'where price traded very aggressively in one direction, leaving an imbalance behind. '
                      'Notice how the label sits in free space, not on top of the candles.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color: theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                const _ImbalanceContextChartCard(),

                const SizedBox(height: 20),

                const _SectionTitle('3. Market psychology behind imbalances'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'A strong wave of orders hits the market, pushing price quickly in one direction.',
                    'Opposite side orders cannot fully match the aggression, so price skips levels.',
                    'Liquidity on the other side is thin, so price does not spend much time trading there.',
                    'Later, price may revisit the zone to rebalance and fill in leftover orders.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('4. How traders use imbalance zones'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Marking the origin of a strong move as a potential area of interest.',
                    'Waiting for price to retrace back into the imbalance zone for possible entries.',
                    'Combining the imbalance with higher timeframe direction and key levels.',
                    'Watching how price reacts when it taps back into the zone (rejection or deeper fill).',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('5. Mistakes to avoid'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Treating every fast move as a high quality imbalance without context.',
                    'Entering blindly just because price touches the zone once.',
                    'Ignoring higher timeframe structure and overall market conditions.',
                    'Overloading positions just because the move looks strong on the chart.',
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
                        Icons.bolt_rounded,
                        size: 18,
                        color: primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Imbalances are a tool to locate where aggressive trading happened, '
                              'not a guarantee that price will react perfectly every time. The edge '
                              'comes from mixing them with structure, liquidity and risk management.',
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

/// Header card with small imbalance mini visual

class _ImbalanceHeaderCard extends StatelessWidget {
  final Color primary;

  const _ImbalanceHeaderCard({required this.primary});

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
              painter: _ImbalanceMiniPainter(
                bullColor: Colors.greenAccent,
                bearColor: Colors.redAccent,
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
                  'Fast one-sided move on the chart',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Imbalances appear when price moves quickly, leaving thin traded areas. '
                      'They can later act as zones where the market comes back to rebalance.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8) ??
                        Colors.white70,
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

class _ImbalanceMiniPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;
  final Color neutralColor;

  _ImbalanceMiniPainter({
    required this.bullColor,
    required this.bearColor,
    required this.neutralColor,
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
    final Paint neutralPaint = Paint()
      ..color = neutralColor
      ..style = PaintingStyle.fill;

    final Paint wickPaint = Paint()
      ..color = Colors.grey.shade500
      ..strokeWidth = 1.2;

    final int count = 10;
    final double gap = w / count;
    final double bodyWidth = gap * 0.45;

    for (int i = 0; i < count; i++) {
      final double centerX = (i + 0.5) * gap;

      late double openY;
      late double closeY;
      late double highY;
      late double lowY;
      late Paint bodyPaint;

      if (i < 3) {
        bodyPaint = neutralPaint;
        openY = h * 0.70;
        closeY = h * 0.64;
        highY = h * 0.60;
        lowY = h * 0.76;
      } else if (i >= 3 && i <= 5) {
        bodyPaint = bullPaint;
        openY = h * (0.72 - 0.08 * (i - 3));
        closeY = h * (0.52 - 0.08 * (i - 3));
        highY = closeY - h * 0.04;
        lowY = openY + h * 0.03;
      } else {
        bodyPaint = neutralPaint;
        openY = h * 0.52;
        closeY = h * 0.60;
        highY = h * 0.50;
        lowY = h * 0.66;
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

    final double zoneLeft = (3 + 0.1) * gap;
    final double zoneRight = (5 + 0.9) * gap;

    final Rect zoneRect = Rect.fromLTRB(
      zoneLeft,
      h * 0.40,
      zoneRight,
      h * 0.82,
    );

    final Paint zonePaint = Paint()
      ..color = bullColor.withOpacity(0.18)
      ..style = PaintingStyle.fill;

    final Paint zoneBorder = Paint()
      ..color = bullColor.withOpacity(0.85)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    canvas.drawRRect(
      RRect.fromRectAndRadius(zoneRect, const Radius.circular(3)),
      zonePaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(zoneRect, const Radius.circular(3)),
      zoneBorder,
    );
  }

  @override
  bool shouldRepaint(covariant _ImbalanceMiniPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor ||
        oldDelegate.neutralColor != neutralColor;
  }
}

/// Context chart card with many candles and imbalance block

class _ImbalanceContextChartCard extends StatelessWidget {
  const _ImbalanceContextChartCard();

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
        painter: _ImbalanceContextChartPainter(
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

class _ImbalanceContextChartPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _ImbalanceContextChartPainter({
    required this.bullColor,
    required this.bearColor,
  });

  // values are relative (0..1)
  static const List<_ContextCandle> _candles = [
    _ContextCandle(isBull: true, open: 0.80, close: 0.76, high: 0.74, low: 0.84),
    _ContextCandle(isBull: false, open: 0.76, close: 0.79, high: 0.73, low: 0.82),
    _ContextCandle(isBull: true, open: 0.79, close: 0.73, high: 0.71, low: 0.82),
    _ContextCandle(isBull: true, open: 0.78, close: 0.68, high: 0.66, low: 0.80),
    _ContextCandle(isBull: true, open: 0.72, close: 0.60, high: 0.58, low: 0.76),
    _ContextCandle(isBull: true, open: 0.64, close: 0.52, high: 0.50, low: 0.70),
    _ContextCandle(isBull: true, open: 0.56, close: 0.44, high: 0.42, low: 0.62),
    _ContextCandle(isBull: true, open: 0.48, close: 0.38, high: 0.36, low: 0.55),
    _ContextCandle(isBull: false, open: 0.39, close: 0.43, high: 0.35, low: 0.47),
    _ContextCandle(isBull: false, open: 0.43, close: 0.47, high: 0.39, low: 0.51),
    _ContextCandle(isBull: false, open: 0.47, close: 0.50, high: 0.45, low: 0.54),
    _ContextCandle(isBull: true, open: 0.49, close: 0.45, high: 0.43, low: 0.53),
    _ContextCandle(isBull: false, open: 0.45, close: 0.49, high: 0.42, low: 0.52),
    _ContextCandle(isBull: false, open: 0.49, close: 0.53, high: 0.47, low: 0.56),
    _ContextCandle(isBull: true, open: 0.52, close: 0.48, high: 0.46, low: 0.56),
    _ContextCandle(isBull: false, open: 0.48, close: 0.52, high: 0.45, low: 0.55),
    _ContextCandle(isBull: false, open: 0.52, close: 0.56, high: 0.50, low: 0.59),
    _ContextCandle(isBull: true, open: 0.56, close: 0.52, high: 0.50, low: 0.60),
    _ContextCandle(isBull: false, open: 0.52, close: 0.58, high: 0.50, low: 0.60),
    _ContextCandle(isBull: false, open: 0.58, close: 0.62, high: 0.56, low: 0.65),
    _ContextCandle(isBull: true, open: 0.61, close: 0.58, high: 0.56, low: 0.66),
    _ContextCandle(isBull: false, open: 0.58, close: 0.63, high: 0.55, low: 0.66),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final int count = _candles.length; // many candles
    final double gap = w / count;
    final double bodyWidth = gap * 0.55;

    final Paint gridPaint = Paint()
      ..color = Colors.grey.shade500.withOpacity(0.35)
      ..strokeWidth = 0.7;

    canvas.drawLine(
      Offset(0, h * 0.88),
      Offset(w, h * 0.88),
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

    // draw candles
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

    // highlight imbalance block: strong up move candles index 3..7
    final int startIndex = 3;
    final int endIndex = 7;

    final double zoneLeft = (startIndex + 0.1) * gap;
    final double zoneRight = (endIndex + 0.9) * gap;

    final double zoneTop = h * 0.34;
    final double zoneBottom = h * 0.82;

    final Rect zoneRect = Rect.fromLTRB(
      zoneLeft,
      zoneTop,
      zoneRight,
      zoneBottom,
    );

    final Paint zonePaint = Paint()
      ..color = bullColor.withOpacity(0.17)
      ..style = PaintingStyle.fill;

    final Paint zoneBorder = Paint()
      ..color = bullColor.withOpacity(0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    canvas.drawRRect(
      RRect.fromRectAndRadius(zoneRect, const Radius.circular(4)),
      zonePaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(zoneRect, const Radius.circular(4)),
      zoneBorder,
    );

    // label in free space at the top, not on top of candles
    final TextSpan labelSpan = const TextSpan(
      text: 'Imbalance zone\nthin traded area',
      style: TextStyle(
        fontSize: 10,
        color: Colors.white,
      ),
    );
    final TextPainter labelPainter = TextPainter(
      text: labelSpan,
      textAlign: TextAlign.left,
      textDirection: TextDirection.ltr,
    );
    labelPainter.layout(
      minWidth: 0,
      maxWidth: size.width * 0.55,
    );

    final double labelX = zoneRight + 6 <= w
        ? zoneRight + 6
        : zoneLeft - labelPainter.width - 6;
    final Offset labelOffset = Offset(
      labelX,
      h * 0.05,
    );
    labelPainter.paint(canvas, labelOffset);

    // arrow from label to zone top edge (keep arrow clear of candles)
    final Offset arrowEnd = Offset(
      zoneRight - (zoneRight - zoneLeft) * 0.15,
      zoneTop + 4,
    );
    final Offset arrowStart = Offset(
      labelOffset.dx,
      labelOffset.dy + labelPainter.height * 0.5,
    );

    final Paint arrowPaint = Paint()
      ..color = bullColor
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;

    canvas.drawLine(arrowStart, arrowEnd, arrowPaint);

    final Path head = Path()
      ..moveTo(arrowEnd.dx, arrowEnd.dy)
      ..lineTo(arrowEnd.dx - 4, arrowEnd.dy + 7)
      ..lineTo(arrowEnd.dx + 3, arrowEnd.dy + 7)
      ..close();
    final Paint headFill = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(head, headFill);
  }

  @override
  bool shouldRepaint(covariant _ImbalanceContextChartPainter oldDelegate) {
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
        color: Colors.white,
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
        color: Colors.white.withOpacity(0.9),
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
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                ),
              ),
              Expanded(
                child: Text(
                  b,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    height: 1.4,
                    color: Colors.white.withOpacity(0.9),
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
