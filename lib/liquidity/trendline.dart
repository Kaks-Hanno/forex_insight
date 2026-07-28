import 'package:flutter/material.dart';
import '../quiz/trendline_quiz.dart';

class TrendlinePage extends StatelessWidget {
  const TrendlinePage({super.key});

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
          'Trendline Liquidity',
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
          const TrendlineQuizPage(),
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
                _TrendlineHeaderCard(primary: primary),

                const SizedBox(height: 16),

                const _SectionTitle('1. What is trendline liquidity'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'Trendline liquidity is the pool of stop losses and pending orders that '
                      'build up around a clear trendline. As price respects a trendline again '
                      'and again, more traders place entries and stops around it.\n\n'
                      'Smart money can use this as fuel. When price finally breaks or spikes '
                      'through the trendline, it can grab those stops before moving in the true direction.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. How trendlines attract liquidity'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Each touch of the trendline adds confidence for retail traders.',
                    'Longs place stops just below an uptrend line, shorts place stops just above a downtrend line.',
                    'Break and retest patterns often spike through the line to trigger stops.',
                    'The more obvious the line, the more liquidity can be resting around it.',
                  ],
                ),

                const SizedBox(height: 20),

                const _SectionTitle('Visual example'),
                const SizedBox(height: 8),
                Text(
                  'Below is a simplified chart with many candles. '
                      'Notice how price rides the trendline, builds liquidity, then wicks through it '
                      'before continuing.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                const _TrendlineContextChartCard(),

                const SizedBox(height: 20),

                const _SectionTitle('3. Market psychology'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Retail traders draw the same obvious trendline and buy every touch.',
                    'Their stop losses cluster just beyond the line, forming a liquidity pool.',
                    'Smart money may push price through the line to trigger those stops.',
                    'After the liquidity grab, price can snap back and continue in the original direction.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('4. Ways traders use trendline liquidity'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Waiting for a clean break and then a retest, not just the first touch.',
                    'Watching for strong wicks through the trendline into a higher timeframe zone.',
                    'Combining trendlines with supply and demand, order blocks or key levels.',
                    'Using confluence with liquidity sweeps above or below equal highs and lows.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('5. Mistakes to avoid'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Trusting every trendline touch blindly without context.',
                    'Placing stops exactly on the line where everyone else is placing them.',
                    'Ignoring the higher timeframe structure or major zones nearby.',
                    'Forcing a trendline in choppy markets just to have something on the chart.',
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
                        Icons.timeline_rounded,
                        size: 18,
                        color: primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Trendlines are a tool for visualizing structure and liquidity, '
                              'not a magic entry rule. Focus on where the stops are likely resting '
                              'around the line and how that lines up with your overall plan.',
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

class _TrendlineHeaderCard extends StatelessWidget {
  final Color primary;

  const _TrendlineHeaderCard({required this.primary});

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
              painter: _TrendlineMiniPainter(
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
                  'Liquidity along the line',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Price respects a trendline multiple times, then spikes through it '
                      'to grab stops before deciding the next move.',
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

class _TrendlineMiniPainter extends CustomPainter {
  final Color bullColor;
  final Color neutralColor;

  _TrendlineMiniPainter({
    required this.bullColor,
    required this.neutralColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint axisPaint = Paint()
      ..color = neutralColor.withOpacity(0.6)
      ..strokeWidth = 1.1;

    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;

    final Paint linePaint = Paint()
      ..color = bullColor
      ..strokeWidth = 1.4;

    final double bottom = h * 0.78;
    final double left = w * 0.10;
    final double right = w * 0.90;

    // baseline
    canvas.drawLine(
      Offset(left, bottom),
      Offset(right, bottom),
      axisPaint,
    );

    // small uptrend candles touching a rising line
    final int points = 4;
    final List<Offset> lows = [];
    for (int i = 0; i < points; i++) {
      final double x = left + (i / (points - 1)) * (right - left);
      final double lowY = h * (0.70 - 0.08 * i);
      lows.add(Offset(x, lowY));
    }

    // trendline through lows
    for (int i = 0; i < lows.length - 1; i++) {
      canvas.drawLine(lows[i], lows[i + 1], linePaint);
    }

    final double bodyWidth = w * 0.13;
    for (final low in lows) {
      final double top = low.dy - h * 0.12;
      final RRect body = RRect.fromRectAndRadius(
        Rect.fromLTRB(
          low.dx - bodyWidth / 2,
          top,
          low.dx + bodyWidth / 2,
          low.dy,
        ),
        const Radius.circular(3),
      );
      canvas.drawRRect(body, bullPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _TrendlineMiniPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.neutralColor != neutralColor;
  }
}

/// context chart card with many candles

class _TrendlineContextChartCard extends StatelessWidget {
  const _TrendlineContextChartCard();

  @override
  Widget build(BuildContext context) {
    // always keep this card darker so white labels are visible
    return Container(
      height: 190,
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: const Color(0xFF020617),
        border: Border.all(
          color: Colors.white.withOpacity(0.10),
          width: 0.9,
        ),
      ),
      child: CustomPaint(
        painter: _TrendlineContextChartPainter(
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

class _TrendlineContextChartPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _TrendlineContextChartPainter({
    required this.bullColor,
    required this.bearColor,
  });

  // relative values (0 to 1) for 20+ candles
  static const List<_ContextCandle> _candles = [
    _ContextCandle(isBull: true, open: 0.82, close: 0.78, high: 0.76, low: 0.86),
    _ContextCandle(isBull: true, open: 0.80, close: 0.75, high: 0.73, low: 0.84),
    _ContextCandle(isBull: false, open: 0.75, close: 0.79, high: 0.72, low: 0.82),
    _ContextCandle(isBull: true, open: 0.80, close: 0.72, high: 0.70, low: 0.84),
    _ContextCandle(isBull: true, open: 0.78, close: 0.68, high: 0.66, low: 0.82),
    _ContextCandle(isBull: false, open: 0.69, close: 0.73, high: 0.66, low: 0.76),
    _ContextCandle(isBull: true, open: 0.72, close: 0.64, high: 0.62, low: 0.76),
    _ContextCandle(isBull: true, open: 0.70, close: 0.60, high: 0.58, low: 0.74),
    _ContextCandle(isBull: false, open: 0.62, close: 0.66, high: 0.58, low: 0.70),
    _ContextCandle(isBull: true, open: 0.66, close: 0.56, high: 0.54, low: 0.70),
    _ContextCandle(isBull: true, open: 0.64, close: 0.52, high: 0.50, low: 0.68),
    _ContextCandle(isBull: false, open: 0.53, close: 0.57, high: 0.50, low: 0.60),
    _ContextCandle(isBull: true, open: 0.58, close: 0.48, high: 0.46, low: 0.62),
    _ContextCandle(isBull: true, open: 0.56, close: 0.44, high: 0.42, low: 0.60),
    _ContextCandle(isBull: false, open: 0.45, close: 0.50, high: 0.42, low: 0.53),
    // liquidity grab through trendline (deeper wick)
    _ContextCandle(isBull: true, open: 0.50, close: 0.40, high: 0.38, low: 0.65),
    _ContextCandle(isBull: true, open: 0.44, close: 0.36, high: 0.34, low: 0.48),
    _ContextCandle(isBull: true, open: 0.40, close: 0.32, high: 0.30, low: 0.44),
    _ContextCandle(isBull: false, open: 0.33, close: 0.37, high: 0.30, low: 0.40),
    _ContextCandle(isBull: true, open: 0.38, close: 0.28, high: 0.26, low: 0.42),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final int count = _candles.length;
    final double gap = w / count;
    final double bodyWidth = gap * 0.55;

    final Paint gridPaint = Paint()
      ..color = Colors.white.withOpacity(0.10)
      ..strokeWidth = 0.7;

    // simple horizontal guide
    canvas.drawLine(
      Offset(0, h * 0.82),
      Offset(w, h * 0.82),
      gridPaint,
    );

    final Paint wickPaint = Paint()
      ..color = Colors.white.withOpacity(0.5)
      ..strokeWidth = 1.1;

    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    final Paint bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;

    final List<Offset> swingLows = [];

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

      // mark lows for trendline (skip the big liquidity grab candle to keep line clean)
      if (i == 1 || i == 5 || i == 9 || i == 13) {
        swingLows.add(Offset(centerX, lowY));
      }
    }

    // trendline through selected lows
    if (swingLows.length >= 2) {
      final Paint trendPaint = Paint()
        ..color = Colors.white.withOpacity(0.9)
        ..strokeWidth = 1.4;

      for (int i = 0; i < swingLows.length - 1; i++) {
        canvas.drawLine(swingLows[i], swingLows[i + 1], trendPaint);
      }

      final Paint pointPaint = Paint()
        ..color = Colors.white.withOpacity(0.9)
        ..style = PaintingStyle.fill;

      for (final p in swingLows) {
        canvas.drawCircle(p, 3, pointPaint);
      }

      // label in free space at top left, not on top of candles
      final TextSpan labelSpan = const TextSpan(
        text: 'Clear rising trendline\nbuilding long liquidity below',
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
      final Offset labelOffset = Offset(
        w * 0.04,
        h * 0.06,
      );
      labelPainter.paint(canvas, labelOffset);
    }

    // mark the liquidity grab candle near index 15
    final int grabIndex = 15;
    final double grabCenterX = (grabIndex + 0.5) * gap;

    final Paint grabCirclePaint = Paint()
      ..color = bullColor.withOpacity(0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;

    final Offset grabCenter = Offset(
      grabCenterX,
      h * 0.58,
    );
    canvas.drawCircle(grabCenter, h * 0.32, grabCirclePaint);

    // label for the grab on the right side free area
    final TextSpan grabSpan = const TextSpan(
      text: 'Liquidity grab\nthrough the trendline\nthen continuation',
      style: TextStyle(
        fontSize: 10,
        color: Colors.white,
      ),
    );
    final TextPainter grabPainter = TextPainter(
      text: grabSpan,
      textAlign: TextAlign.left,
      textDirection: TextDirection.ltr,
    );
    grabPainter.layout(
      minWidth: 0,
      maxWidth: size.width * 0.4,
    );
    final Offset grabLabelOffset = Offset(
      grabCenterX + 6,
      h * 0.14,
    );
    grabPainter.paint(canvas, grabLabelOffset);

    // small arrow showing possible long entry after grab
    final Offset arrowStart = Offset(
      grabCenterX,
      h * 0.88,
    );
    final Offset arrowEnd = Offset(
      grabCenterX,
      h * 0.70,
    );

    final Paint arrowPaint = Paint()
      ..color = bullColor
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    canvas.drawLine(arrowStart, arrowEnd, arrowPaint);

    final Path head = Path()
      ..moveTo(arrowEnd.dx, arrowEnd.dy)
      ..lineTo(arrowEnd.dx - 5, arrowEnd.dy + 7)
      ..lineTo(arrowEnd.dx + 5, arrowEnd.dy + 7)
      ..close();
    final Paint headFill = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(head, headFill);
  }

  @override
  bool shouldRepaint(covariant _TrendlineContextChartPainter oldDelegate) {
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
