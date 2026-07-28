import 'package:flutter/material.dart';
import '../quiz/ranging_trend_quiz.dart';

class RangingTrendPage extends StatelessWidget {
  const RangingTrendPage({Key? key}) : super(key: key);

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
          'Ranging Trend',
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
                    const RangingTrendQuizPage(),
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
                _RangingHeaderCard(primary: primary),

                const SizedBox(height: 16),

                const _SectionTitle('1. What is a ranging market'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'A ranging market is when price is moving sideways between a clear '
                      'support zone and a resistance zone.\n\n'
                      'There is no clean series of higher highs or lower lows. Instead, price '
                      'keeps bouncing between the top and bottom of the range, grabbing liquidity '
                      'and trapping impatient traders.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. Structure of a range'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Price keeps respecting a clear support area at the bottom of the range.',
                    'Price rejects a clear resistance area at the top of the range.',
                    'There are multiple touches on both support and resistance.',
                    'Fake breakouts build liquidity above and below the range edges.',
                  ],
                ),

                const SizedBox(height: 20),

                const _SectionTitle('Visual example'),
                const SizedBox(height: 8),
                Text(
                  'Below is a mini chart example with many candles inside a box. '
                      'Notice how price keeps rotating between resistance and support while staying '
                      'inside the range, with potential sell and buy zones marked in free space.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                const _RangingContextChartCard(),

                const SizedBox(height: 20),

                const _SectionTitle('3. Market psychology inside a range'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Buyers defend the lower boundary, seeing it as a discount zone.',
                    'Sellers defend the upper boundary, seeing it as a premium zone.',
                    'Breakouts that fail create traps for breakout traders and fuel the next move in the opposite direction.',
                    'Liquidity pools build above highs and below lows of the range, attracting smart money.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('4. Common ways traders use ranges'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Shorting near resistance with clear invalidation above the range high.',
                    'Buying near support with clear invalidation below the range low.',
                    'Waiting for a clean breakout, then retest and continuation before entering.',
                    'Using the range to build higher timeframe context for future trend moves.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('5. Mistakes to avoid in ranges'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Chasing every breakout candle with no confirmation.',
                    'Trading the middle of the range where reward to risk is poor.',
                    'Ignoring the higher timeframe trend while trading a lower timeframe box.',
                    'Forcing trades when price is choppy with no clear boundaries.',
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
                        Icons.square_foot_rounded,
                        size: 18,
                        color: primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Ranges are where a lot of traders get chopped. The edge usually comes from '
                              'trading near the edges of the box with clear invalidation or waiting for the range '
                              'to break, then following the new trend with proper risk management.',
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

/// Header card with mini range illustration

class _RangingHeaderCard extends StatelessWidget {
  final Color primary;

  const _RangingHeaderCard({required this.primary});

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
              painter: _RangingMiniPainter(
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
                  'Price rotating between levels',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Ranging markets build liquidity at the edges. Understanding the box '
                      'helps you avoid chop and spot where strong moves might start.',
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

class _RangingMiniPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;
  final Color neutralColor;

  _RangingMiniPainter({
    required this.bullColor,
    required this.bearColor,
    required this.neutralColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final double topBox = h * 0.22;
    final double bottomBox = h * 0.78;
    final double leftBox = w * 0.14;
    final double rightBox = w * 0.90;

    final Paint boxPaint = Paint()
      ..color = neutralColor.withOpacity(0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(leftBox, topBox, rightBox, bottomBox),
        const Radius.circular(4),
      ),
      boxPaint,
    );

    final int count = 9;
    final double gap = (rightBox - leftBox) / count;
    final double bodyWidth = gap * 0.5;

    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    final Paint bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;
    final Paint wickPaint = Paint()
      ..color = neutralColor.withOpacity(0.8)
      ..strokeWidth = 1.1;

    for (int i = 0; i < count; i++) {
      final double centerX = leftBox + (i + 0.5) * gap;
      final bool isBull = i % 2 == 0;

      final double highY =
          topBox + (bottomBox - topBox) * (0.10 + (i % 3) * 0.03);
      final double lowY =
          bottomBox - (bottomBox - topBox) * (0.10 + ((i + 1) % 3) * 0.03);

      final double openY;
      final double closeY;
      if (isBull) {
        openY = lowY - (bottomBox - topBox) * 0.12;
        closeY = highY + (bottomBox - topBox) * 0.04;
      } else {
        openY = highY + (bottomBox - topBox) * 0.04;
        closeY = lowY - (bottomBox - topBox) * 0.12;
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
      canvas.drawRRect(body, isBull ? bullPaint : bearPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _RangingMiniPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor ||
        oldDelegate.neutralColor != neutralColor;
  }
}

/// Context chart with many candles and labels in free space

class _RangingContextChartCard extends StatelessWidget {
  const _RangingContextChartCard();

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
        painter: _RangingContextChartPainter(
          bullColor: Colors.greenAccent,
          bearColor: Colors.redAccent,
        ),
      ),
    );
  }
}

class _RangeCandle {
  final bool isBull;
  final double open;
  final double close;
  final double high;
  final double low;

  const _RangeCandle({
    required this.isBull,
    required this.open,
    required this.close,
    required this.high,
    required this.low,
  });
}

class _RangingContextChartPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _RangingContextChartPainter({
    required this.bullColor,
    required this.bearColor,
  });

  // relative values between 0 and 1 for height
  static const List<_RangeCandle> _candles = [
    _RangeCandle(isBull: true, open: 0.76, close: 0.70, high: 0.68, low: 0.82),
    _RangeCandle(isBull: false, open: 0.70, close: 0.76, high: 0.66, low: 0.80),
    _RangeCandle(isBull: true, open: 0.78, close: 0.72, high: 0.68, low: 0.82),
    _RangeCandle(isBull: false, open: 0.72, close: 0.78, high: 0.68, low: 0.82),
    _RangeCandle(isBull: true, open: 0.80, close: 0.74, high: 0.70, low: 0.84),
    _RangeCandle(isBull: false, open: 0.74, close: 0.80, high: 0.70, low: 0.84),
    _RangeCandle(isBull: true, open: 0.78, close: 0.71, high: 0.69, low: 0.82),
    _RangeCandle(isBull: false, open: 0.71, close: 0.77, high: 0.69, low: 0.83),
    _RangeCandle(isBull: true, open: 0.76, close: 0.69, high: 0.67, low: 0.80),
    _RangeCandle(isBull: false, open: 0.69, close: 0.75, high: 0.67, low: 0.81),
    _RangeCandle(isBull: true, open: 0.74, close: 0.68, high: 0.66, low: 0.80),
    _RangeCandle(isBull: false, open: 0.68, close: 0.73, high: 0.65, low: 0.79),
    _RangeCandle(isBull: true, open: 0.72, close: 0.66, high: 0.64, low: 0.78),
    _RangeCandle(isBull: false, open: 0.66, close: 0.72, high: 0.64, low: 0.78),
    _RangeCandle(isBull: true, open: 0.70, close: 0.64, high: 0.62, low: 0.76),
    _RangeCandle(isBull: false, open: 0.64, close: 0.70, high: 0.62, low: 0.76),
    _RangeCandle(isBull: true, open: 0.72, close: 0.66, high: 0.64, low: 0.78),
    _RangeCandle(isBull: false, open: 0.66, close: 0.72, high: 0.64, low: 0.78),
    _RangeCandle(isBull: true, open: 0.74, close: 0.68, high: 0.66, low: 0.80),
    _RangeCandle(isBull: false, open: 0.68, close: 0.74, high: 0.66, low: 0.80),
    _RangeCandle(isBull: true, open: 0.76, close: 0.70, high: 0.68, low: 0.82),
    _RangeCandle(isBull: false, open: 0.70, close: 0.76, high: 0.68, low: 0.82),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final int count = _candles.length;
    final double gap = w / count;
    final double bodyWidth = gap * 0.55;

    final double topRange = h * 0.30;
    final double bottomRange = h * 0.82;
    final double left = w * 0.04;
    final double right = w * 0.96;

    final Paint rangeBoxPaint = Paint()
      ..color = Colors.grey.shade400.withOpacity(0.18)
      ..style = PaintingStyle.fill;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(left, topRange, right, bottomRange),
        const Radius.circular(6),
      ),
      rangeBoxPaint,
    );

    final Paint borderPaint = Paint()
      ..color = Colors.grey.shade500.withOpacity(0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(left, topRange, right, bottomRange),
        const Radius.circular(6),
      ),
      borderPaint,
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

    final Paint topLinePaint = Paint()
      ..color = Colors.white.withOpacity(0.9)
      ..strokeWidth = 1.2;
    final Paint bottomLinePaint = Paint()
      ..color = Colors.white.withOpacity(0.9)
      ..strokeWidth = 1.2;

    canvas.drawLine(
      Offset(left, topRange),
      Offset(right, topRange),
      topLinePaint,
    );
    canvas.drawLine(
      Offset(left, bottomRange),
      Offset(right, bottomRange),
      bottomLinePaint,
    );

    final TextSpan labelSpan = const TextSpan(
      text: 'Resistance\n(top of range)',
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
      maxWidth: w * 0.35,
    );
    labelPainter.paint(
      canvas,
      Offset(left + 4, topRange - labelPainter.height - 4),
    );

    final TextSpan supportSpan = const TextSpan(
      text: 'Support\n(bottom of range)',
      style: TextStyle(
        fontSize: 10,
        color: Colors.white,
      ),
    );
    final TextPainter supportPainter = TextPainter(
      text: supportSpan,
      textAlign: TextAlign.left,
      textDirection: TextDirection.ltr,
    );
    supportPainter.layout(
      minWidth: 0,
      maxWidth: w * 0.38,
    );
    supportPainter.paint(
      canvas,
      Offset(left + 4, bottomRange + 4),
    );

    final Paint sellArrowPaint = Paint()
      ..color = bearColor
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke;

    final Offset sellStart = Offset(w * 0.85, topRange - 26);
    final Offset sellEnd = Offset(w * 0.85, topRange - 4);
    canvas.drawLine(sellStart, sellEnd, sellArrowPaint);

    final Path sellHead = Path()
      ..moveTo(sellEnd.dx, sellEnd.dy)
      ..lineTo(sellEnd.dx - 4, sellEnd.dy - 6)
      ..lineTo(sellEnd.dx + 4, sellEnd.dy - 6)
      ..close();
    final Paint sellFill = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(sellHead, sellFill);

    final TextSpan sellText = const TextSpan(
      text: 'Short bias\nnear resistance',
      style: TextStyle(
        fontSize: 9,
        color: Colors.white,
      ),
    );
    final TextPainter sellPainter = TextPainter(
      text: sellText,
      textAlign: TextAlign.right,
      textDirection: TextDirection.ltr,
    );
    sellPainter.layout(
      minWidth: 0,
      maxWidth: w * 0.30,
    );
    sellPainter.paint(
      canvas,
      Offset(w * 0.85 - sellPainter.width - 4, topRange - 36),
    );

    final Paint buyArrowPaint = Paint()
      ..color = bullColor
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke;

    final Offset buyStart = Offset(w * 0.18, bottomRange + 26);
    final Offset buyEnd = Offset(w * 0.18, bottomRange + 4);
    canvas.drawLine(buyStart, buyEnd, buyArrowPaint);

    final Path buyHead = Path()
      ..moveTo(buyEnd.dx, buyEnd.dy)
      ..lineTo(buyEnd.dx - 4, buyEnd.dy + 6)
      ..lineTo(buyEnd.dx + 4, buyEnd.dy + 6)
      ..close();
    final Paint buyFill = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(buyHead, buyFill);

    final TextSpan buyText = const TextSpan(
      text: 'Long bias\nnear support',
      style: TextStyle(
        fontSize: 9,
        color: Colors.white,
      ),
    );
    final TextPainter buyPainter = TextPainter(
      text: buyText,
      textAlign: TextAlign.left,
      textDirection: TextDirection.ltr,
    );
    buyPainter.layout(
      minWidth: 0,
      maxWidth: w * 0.30,
    );
    buyPainter.paint(
        canvas,
        Offset(buyStart.dx - 4, bottomRange + 30));
  }

  @override
  bool shouldRepaint(covariant _RangingContextChartPainter oldDelegate) {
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
