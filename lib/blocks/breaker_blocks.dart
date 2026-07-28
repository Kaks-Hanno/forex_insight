import 'package:flutter/material.dart';
import '../quiz/breaker_blocks_quiz.dart';

class BreakerBlocksPage extends StatelessWidget {
  const BreakerBlocksPage({super.key});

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
          'Breaker Blocks',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
            color: Colors.white,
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
          const BreakerBlocksQuizPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0); // start fully to the right
        const end = Offset.zero;         // end at current position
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
                _BreakerHeaderCard(primary: primary),

                const SizedBox(height: 16),

                const _SectionTitle('1. What is a breaker block'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'A breaker block is a previous order block that failed and then gets used as a new level in the opposite direction.\n\n'
                      'For example, a bullish order block that price later breaks through aggressively to the downside '
                      'can turn into a bearish breaker when price returns to that same zone from the other side.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. How a breaker usually forms'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Price forms an order block and moves away strongly.',
                    'Later, price comes back and breaks cleanly through the order block in the opposite direction.',
                    'That break often takes out liquidity such as highs or lows around the zone.',
                    'When price returns to the old block from the other side, that area can act as a breaker block.',
                  ],
                ),

                const SizedBox(height: 20),

                const _SectionTitle('Visual example'),
                const SizedBox(height: 8),
                Text(
                  'Below is a mini chart with many candles. The old bullish order block is broken, '
                      'and the same zone becomes a bearish breaker when price retests it from underneath.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                const _BreakerContextChartCard(),

                const SizedBox(height: 20),

                const _SectionTitle('3. Market psychology behind breaker blocks'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'The original order block shows where large orders previously entered the market.',
                    'When price later smashes through that block, it shows that the opposite side has now taken control.',
                    'The retest into the breaker area is where the market often checks if leftover orders will be filled or defended.',
                    'Traders use this retest as a potential low risk entry area in the new direction.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('4. Common ways traders use breaker blocks'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Marking the original order block that caused a strong move and structure break.',
                    'Waiting for price to break through it with a clear displacement candle.',
                    'Using the old block zone as a breaker when price returns to it from the other side.',
                    'Combining the breaker area with liquidity, higher timeframe bias and clear invalidation levels.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('5. Mistakes to avoid'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Labeling every order block that fails as a high quality breaker with no structure context.',
                    'Ignoring the need for a strong displacement candle through the zone.',
                    'Forcing trades into tiny breakers that sit inside random noise with no clear liquidity story.',
                    'Risking too much just because the pattern looks perfect on one timeframe.',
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
                          'Treat breaker blocks as part of a story: structure break, liquidity, higher timeframe direction '
                              'and a clear invalidation. The pattern alone is not a complete strategy.',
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

/// header card with small breaker illustration

class _BreakerHeaderCard extends StatelessWidget {
  final Color primary;

  const _BreakerHeaderCard({required this.primary});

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
              painter: _BreakerMiniPainter(
                bullColor: Colors.greenAccent,
                bearColor: Colors.redAccent,
                zoneColor: primary,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'When an order block flips direction',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'A breaker block is created when price breaks through an order block and later uses that same area '
                      'as a level in the opposite direction.',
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

class _BreakerMiniPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;
  final Color zoneColor;

  _BreakerMiniPainter({
    required this.bullColor,
    required this.bearColor,
    required this.zoneColor,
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

    final Paint zonePaint = Paint()
      ..color = zoneColor.withOpacity(0.15)
      ..style = PaintingStyle.fill;
    final Paint zoneBorder = Paint()
      ..color = zoneColor.withOpacity(0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final double bottom = h * 0.85;
    final double left = w * 0.10;
    final double right = w * 0.90;

    // simple base line
    final Paint basePaint = Paint()
      ..color = Colors.grey.shade500.withOpacity(0.6)
      ..strokeWidth = 1;
    canvas.drawLine(Offset(left, bottom), Offset(right, bottom), basePaint);

    // small run up (bullish)
    final double bodyWidth = (right - left) * 0.12;

    // old bullish block
    final double blockTop = h * 0.45;
    final double blockBottom = h * 0.60;
    final double blockLeft = left + (right - left) * 0.35;
    final double blockRight = blockLeft + bodyWidth * 1.1;

    final Rect zoneRect = Rect.fromLTRB(
      blockLeft - 2,
      blockTop - 2,
      blockRight + 2,
      blockBottom + 2,
    );
    canvas.drawRect(zoneRect, zonePaint);
    canvas.drawRect(zoneRect, zoneBorder);

    // bullish candle inside block
    final RRect bullBody = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        blockLeft,
        blockTop,
        blockRight,
        blockBottom,
      ),
      const Radius.circular(2),
    );
    canvas.drawRRect(bullBody, bullPaint);

    // break down candle
    final double breakLeft = blockRight + bodyWidth * 0.6;
    final double breakRight = breakLeft + bodyWidth;
    final double breakTop = h * 0.30;
    final double breakBottom = h * 0.75;

    final RRect bearBody = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        breakLeft,
        breakTop,
        breakRight,
        breakBottom,
      ),
      const Radius.circular(2),
    );
    canvas.drawRRect(bearBody, bearPaint);

    // retest candle from below (bearish)
    final double retestLeft = blockLeft - bodyWidth * 1.6;
    final double retestRight = retestLeft + bodyWidth;
    final double retestTop = h * 0.40;
    final double retestBottom = h * 0.78;
    final RRect retestBody = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        retestLeft,
        retestTop,
        retestRight,
        retestBottom,
      ),
      const Radius.circular(2),
    );
    canvas.drawRRect(retestBody, bearPaint);
  }

  @override
  bool shouldRepaint(covariant _BreakerMiniPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor ||
        oldDelegate.zoneColor != zoneColor;
  }
}

/// big context chart with many candles and breaker block

class _BreakerContextChartCard extends StatelessWidget {
  const _BreakerContextChartCard();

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
        painter: _BreakerContextChartPainter(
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

class _BreakerContextChartPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _BreakerContextChartPainter({
    required this.bullColor,
    required this.bearColor,
  });

  // many candles (more than 20) for a realistic chart feel
  static const List<_ContextCandle> _candles = [
    _ContextCandle(isBull: true, open: 0.78, close: 0.74, high: 0.72, low: 0.82),
    _ContextCandle(isBull: false, open: 0.74, close: 0.77, high: 0.72, low: 0.80),
    _ContextCandle(isBull: true, open: 0.79, close: 0.73, high: 0.71, low: 0.82),
    _ContextCandle(isBull: true, open: 0.76, close: 0.70, high: 0.68, low: 0.79),
    _ContextCandle(isBull: false, open: 0.70, close: 0.73, high: 0.68, low: 0.76),

    // build up into the block
    _ContextCandle(isBull: true, open: 0.74, close: 0.68, high: 0.66, low: 0.77),
    _ContextCandle(isBull: false, open: 0.68, close: 0.71, high: 0.66, low: 0.74),
    // last down candle before up (bullish OB that will later be broken)
    _ContextCandle(isBull: false, open: 0.71, close: 0.75, high: 0.70, low: 0.78),
    // strong push up from that area
    _ContextCandle(isBull: true, open: 0.75, close: 0.63, high: 0.61, low: 0.77),
    _ContextCandle(isBull: true, open: 0.65, close: 0.58, high: 0.56, low: 0.68),

    // distribution near highs
    _ContextCandle(isBull: false, open: 0.58, close: 0.61, high: 0.55, low: 0.64),
    _ContextCandle(isBull: true, open: 0.62, close: 0.57, high: 0.55, low: 0.64),
    _ContextCandle(isBull: false, open: 0.57, close: 0.60, high: 0.55, low: 0.63),

    // strong break down through the block
    _ContextCandle(isBull: false, open: 0.60, close: 0.78, high: 0.59, low: 0.82),
    _ContextCandle(isBull: false, open: 0.77, close: 0.83, high: 0.75, low: 0.86),

    // retest into breaker from below
    _ContextCandle(isBull: true, open: 0.82, close: 0.75, high: 0.73, low: 0.85),
    _ContextCandle(isBull: false, open: 0.75, close: 0.80, high: 0.73, low: 0.83),
    _ContextCandle(isBull: false, open: 0.79, close: 0.85, high: 0.77, low: 0.88),

    // continuation lower
    _ContextCandle(isBull: false, open: 0.85, close: 0.89, high: 0.83, low: 0.92),
    _ContextCandle(isBull: true, open: 0.89, close: 0.84, high: 0.82, low: 0.92),
    _ContextCandle(isBull: false, open: 0.84, close: 0.88, high: 0.82, low: 0.91),
    _ContextCandle(isBull: false, open: 0.88, close: 0.93, high: 0.87, low: 0.96),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final int count = _candles.length;
    final double gap = w / count;
    final double bodyWidth = gap * 0.55;

    // small grid/base line
    final Paint gridPaint = Paint()
      ..color = Colors.grey.shade500.withOpacity(0.35)
      ..strokeWidth = 0.7;
    canvas.drawLine(
      Offset(0, h * 0.90),
      Offset(w, h * 0.90),
      gridPaint,
    );

    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    final Paint bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;
    final Paint wickPaint = Paint()
      ..color = Colors.grey.shade400
      ..strokeWidth = 1.1;

    // indices for the block zone (old bullish OB that becomes breaker)
    const int blockStartIndex = 7;  // last down candle
    const int blockEndIndex = 8;    // strong up from same area

    // we will derive approximate vertical zone using those candles
    double blockTop = h;
    double blockBottom = 0;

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

      if (i == blockStartIndex || i == blockEndIndex) {
        if (topBody < blockTop) blockTop = topBody;
        if (bottomBody > blockBottom) blockBottom = bottomBody;
      }
    }

    // expand block zone a little
    blockTop -= h * 0.02;
    blockBottom += h * 0.02;

    final double blockLeftX =
        (blockStartIndex + 0.1) * gap;
    final double blockRightX =
        (blockEndIndex + 0.9) * gap;

    final Rect blockRect = Rect.fromLTRB(
      blockLeftX,
      blockTop,
      blockRightX,
      blockBottom,
    );

    final Paint zoneFill = Paint()
      ..color = bearColor.withOpacity(0.08)
      ..style = PaintingStyle.fill;
    final Paint zoneBorder = Paint()
      ..color = bearColor.withOpacity(0.95)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3;

    canvas.drawRect(blockRect, zoneFill);
    canvas.drawRect(blockRect, zoneBorder);

    // arrow from retest candle into breaker zone
    final int retestIndex = 16;
    final double retestCenterX = (retestIndex + 0.5) * gap;
    final double arrowStartY = h * 0.88;
    final double arrowEndY = blockBottom + h * 0.03;

    final Paint arrowPaint = Paint()
      ..color = bearColor
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke;

    final Offset arrowStart = Offset(retestCenterX, arrowStartY);
    final Offset arrowEnd = Offset(retestCenterX, arrowEndY);
    canvas.drawLine(arrowStart, arrowEnd, arrowPaint);

    final Path arrowHead = Path()
      ..moveTo(arrowEnd.dx, arrowEnd.dy)
      ..lineTo(arrowEnd.dx - 5, arrowEnd.dy + 7)
      ..lineTo(arrowEnd.dx + 3, arrowEnd.dy + 7)
      ..close();
    final Paint arrowHeadFill = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(arrowHead, arrowHeadFill);

    // label text kept in free space at the top so it does not sit on the candles
    final TextSpan labelSpan = const TextSpan(
      text: 'Old bullish order block zone\nused as bearish breaker on retest',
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
      maxWidth: size.width * 0.70,
    );
    final Offset labelOffset = Offset(
      blockLeftX,
      h * 0.05,
    );
    labelPainter.paint(canvas, labelOffset);
  }

  @override
  bool shouldRepaint(covariant _BreakerContextChartPainter oldDelegate) {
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
