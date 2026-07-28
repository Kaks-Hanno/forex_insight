import 'package:flutter/material.dart';
import '../quiz/buy_side_quiz.dart';

class BuySidePage extends StatelessWidget {
  const BuySidePage({super.key});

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
          'Buy-Side Liquidity',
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
          const BuySideQuizPage(),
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
                _BuySideHeaderCard(primary: primary),

                const SizedBox(height: 16),

                const _SectionTitle('1. What is buy-side liquidity'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'Buy-side liquidity is the pool of buy orders sitting above price.\n\n'
                      'Most of the time this is made of buy stop orders and stop losses '
                      'from traders who are short. Price can move into this area to fill '
                      'orders and then often react once that liquidity is collected.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. Where buy-side liquidity usually builds'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Above obvious swing highs and clean resistance levels.',
                    'Above equal highs where many traders hide their stops.',
                    'Above clear range highs where breakout traders wait to buy.',
                    'Around obvious trendline breaks to the upside.',
                  ],
                ),

                const SizedBox(height: 20),

                const _SectionTitle('Mini visual'),
                const SizedBox(height: 8),
                Text(
                  'Below is a simple mini chart showing price pressing into a cluster of highs. '
                      'The highlighted zone above them represents buy-side liquidity.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color: theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                const _BuySideMiniChartCard(),

                const SizedBox(height: 20),

                const _SectionTitle('3. Chart context example'),
                const SizedBox(height: 8),
                Text(
                  'Now here is a fuller example with many candles. '
                      'Price is trending upward, takes out the cluster of highs '
                      'into a buy-side liquidity zone, then leaves a reaction.\n\n'
                      'Notice that labels are kept away from the candles so the price '
                      'action is still clear.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color: theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                const _BuySideContextChartCard(),

                const SizedBox(height: 20),

                const _SectionTitle('4. Market psychology'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Sellers place stops above recent highs to protect short positions.',
                    'Breakout buyers stack buy stops above resistance to catch a move.',
                    'This creates a pool of buy orders that price can be attracted to.',
                    'Once those orders are triggered, smart money can offload positions '
                        'or reverse the move if that was the target area.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('5. Common ways traders use buy-side liquidity'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Waiting for highs to be swept before looking for a possible short setup.',
                    'Combining the liquidity grab with higher timeframe zones or imbalance.',
                    'Using confirmation (price action, rejection candles) after the sweep.',
                    'Targeting previous highs as take-profit when trading in the trend direction.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('6. Mistakes to avoid'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Shorting blindly every time price breaks a high.',
                    'Ignoring the main trend and higher timeframe structure.',
                    'Placing stops in the most obvious place above equal highs with no logic.',
                    'Forcing setups on very small timeframes without a clear context.',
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
                          'Buy-side liquidity is a tool, not a full strategy. '
                              'The edge comes from combining it with structure, supply and demand, '
                              'risk management and your overall model.',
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

/// Header card with small buy-side mini visual

class _BuySideHeaderCard extends StatelessWidget {
  final Color primary;

  const _BuySideHeaderCard({required this.primary});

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
              painter: _BuySideMiniPainter(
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
                  'Liquidity above obvious highs',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Buy-side liquidity often sits above equal highs and resistance zones. '
                      'Price can reach for that pool of orders before making its next move.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color: theme.textTheme.bodySmall?.color?.withOpacity(0.8),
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

class _BuySideMiniPainter extends CustomPainter {
  final Color bullColor;
  final Color neutralColor;

  _BuySideMiniPainter({
    required this.bullColor,
    required this.neutralColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint axisPaint = Paint()
      ..color = neutralColor.withOpacity(0.6)
      ..strokeWidth = 1.0;

    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;

    final Paint neutralPaint = Paint()
      ..color = neutralColor.withOpacity(0.9)
      ..style = PaintingStyle.fill;

    final double base = h * 0.82;
    final double left = w * 0.10;
    final double right = w * 0.94;

    // baseline
    canvas.drawLine(
      Offset(left, base),
      Offset(right, base),
      axisPaint,
    );

    // small candles leading to equal highs
    final int count = 6;
    final double gap = (right - left) / (count + 2);
    final double bodyWidth = gap * 0.55;
    final double highY = h * 0.30;

    for (int i = 0; i < count; i++) {
      final double cx = left + (i + 1) * gap;
      final bool highlight = i >= count - 3;
      final double top = highlight ? highY : h * (0.55 - 0.05 * i);
      final double bottom = base;

      final RRect body = RRect.fromRectAndRadius(
        Rect.fromLTRB(
          cx - bodyWidth / 2,
          top,
          cx + bodyWidth / 2,
          bottom,
        ),
        const Radius.circular(3),
      );
      canvas.drawRRect(body, highlight ? bullPaint : neutralPaint);

      // small wicks
      final Paint wickPaint = Paint()
        ..color = (highlight ? bullColor : neutralColor)
        ..strokeWidth = 1.1;

      canvas.drawLine(
        Offset(cx, top - 4),
        Offset(cx, bottom + 3),
        wickPaint,
      );
    }

    // horizontal line above equal highs representing liquidity
    final Paint liqPaint = Paint()
      ..color = bullColor.withOpacity(0.8)
      ..strokeWidth = 1.3;

    final double liqY = highY - 4;
    canvas.drawLine(
      Offset(left + gap * 2, liqY),
      Offset(right - gap * 1.0, liqY),
      liqPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _BuySideMiniPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.neutralColor != neutralColor;
  }
}

/// Card with many candles and buy-side zone highlighted

class _BuySideContextChartCard extends StatelessWidget {
  const _BuySideContextChartCard();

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
        painter: _BuySideContextChartPainter(
          bullColor: Colors.greenAccent,
          bearColor: Colors.redAccent,
          labelColor: isDark ? Colors.white : Colors.black87,
        ),
      ),
    );
  }
}

class _BuySideMiniChartCard extends StatelessWidget {
  const _BuySideMiniChartCard();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: 120,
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
        painter: _BuySideContextChartPainter(
          bullColor: Colors.greenAccent,
          bearColor: Colors.redAccent,
          labelColor: isDark ? Colors.white : Colors.black87,
          compact: true,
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

class _BuySideContextChartPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;
  final Color labelColor;
  final bool compact;

  _BuySideContextChartPainter({
    required this.bullColor,
    required this.bearColor,
    required this.labelColor,
    this.compact = false,
  });

  // relative values (0..1) for height
  static const List<_ContextCandle> _candles = [
    _ContextCandle(isBull: true, open: 0.82, close: 0.78, high: 0.76, low: 0.86),
    _ContextCandle(isBull: true, open: 0.80, close: 0.74, high: 0.72, low: 0.84),
    _ContextCandle(isBull: false, open: 0.74, close: 0.79, high: 0.72, low: 0.81),
    _ContextCandle(isBull: true, open: 0.78, close: 0.70, high: 0.68, low: 0.82),
    _ContextCandle(isBull: true, open: 0.76, close: 0.64, high: 0.62, low: 0.80),
    _ContextCandle(isBull: true, open: 0.66, close: 0.60, high: 0.58, low: 0.70),
    _ContextCandle(isBull: false, open: 0.60, close: 0.63, high: 0.58, low: 0.66),
    _ContextCandle(isBull: true, open: 0.64, close: 0.55, high: 0.53, low: 0.68),
    _ContextCandle(isBull: true, open: 0.58, close: 0.50, high: 0.48, low: 0.62),
    _ContextCandle(isBull: true, open: 0.52, close: 0.46, high: 0.44, low: 0.56),
    _ContextCandle(isBull: false, open: 0.46, close: 0.50, high: 0.44, low: 0.52),
    _ContextCandle(isBull: true, open: 0.51, close: 0.40, high: 0.38, low: 0.54),
    _ContextCandle(isBull: true, open: 0.44, close: 0.36, high: 0.34, low: 0.48),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final int count = _candles.length;
    final double gap = w / (count + 1);
    final double bodyWidth = gap * 0.55;

    final Paint gridPaint = Paint()
      ..color = Colors.grey.shade400.withOpacity(0.35)
      ..strokeWidth = 0.7;

    // horizontal guide line near lows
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

    final List<double> highs = [];

    for (int i = 0; i < count; i++) {
      final c = _candles[i];
      final double cx = gap * (i + 1.0);

      final double openY = h * c.open;
      final double closeY = h * c.close;
      final double highY = h * c.high;
      final double lowY = h * c.low;

      highs.add(highY);

      final double topBody = openY < closeY ? openY : closeY;
      final double bottomBody = openY < closeY ? closeY : openY;

      // wick
      canvas.drawLine(
        Offset(cx, highY),
        Offset(cx, lowY),
        wickPaint,
      );

      final RRect body = RRect.fromRectAndRadius(
        Rect.fromLTRB(
          cx - bodyWidth / 2,
          topBody,
          cx + bodyWidth / 2,
          bottomBody,
        ),
        const Radius.circular(2),
      );
      canvas.drawRRect(body, c.isBull ? bullPaint : bearPaint);
    }

    // define buy-side zone over last few highs
    final int startIndex = count - 4;
    final int endIndex = count - 1;

    double maxHigh = highs[startIndex];
    for (int i = startIndex; i <= endIndex; i++) {
      if (highs[i] < maxHigh) {
        maxHigh = highs[i];
      }
    }

    final double zoneTop = maxHigh - h * 0.03;
    final double zoneBottom = maxHigh + h * 0.02;

    final Paint zonePaint = Paint()
      ..color = bullColor.withOpacity(0.10)
      ..style = PaintingStyle.fill;
    final Paint zoneBorderPaint = Paint()
      ..color = bullColor.withOpacity(0.8)
      ..strokeWidth = 1.3
      ..style = PaintingStyle.stroke;

    final double zoneLeft = gap * (startIndex + 0.4);
    final double zoneRight = gap * (endIndex + 1.4);

    final RRect zoneRect = RRect.fromRectAndRadius(
      Rect.fromLTRB(zoneLeft, zoneTop, zoneRight, zoneBottom),
      const Radius.circular(4),
    );
    canvas.drawRRect(zoneRect, zonePaint);
    canvas.drawRRect(zoneRect, zoneBorderPaint);

    // arrow into zone (from below)
    final Paint arrowPaint = Paint()
      ..color = bullColor
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke;

    final double arrowX = zoneLeft + (zoneRight - zoneLeft) * 0.25;
    final Offset arrowStart = Offset(arrowX, zoneBottom + h * 0.14);
    final Offset arrowEnd = Offset(arrowX, zoneBottom + h * 0.02);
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

    // label text, kept in free space (top right), not on top of candles
    final textSpan = TextSpan(
      text: compact
          ? 'Buy-side liquidity\nabove clustered highs'
          : 'Buy-side liquidity zone\nabove clustered highs.\nPrice reaches here,\ncollects stops and orders.',
      style: TextStyle(
        fontSize: compact ? 9 : 10,
        color: labelColor,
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
      size.width - tp.width - 4,
      4,
    );
    tp.paint(canvas, labelOffset);
  }

  @override
  bool shouldRepaint(covariant _BuySideContextChartPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor ||
        oldDelegate.labelColor != labelColor ||
        oldDelegate.compact != compact;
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
