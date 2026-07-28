import 'package:flutter/material.dart';
import '../quiz/mitigation_blocks_quiz.dart';

class MitigationBlocksPage extends StatelessWidget {
  const MitigationBlocksPage({super.key});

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
          'Mitigation Blocks',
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
      const MitigationBlocksQuizPage(),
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
                _MitigationHeaderCard(primary: primary),

                const SizedBox(height: 16),

                const _SectionTitle('1. What is a mitigation block'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'A mitigation block is a zone where price returns to "clean up" '
                      'unfilled orders or imbalance created by a previous move.\n\n'
                      'It usually comes from an important candle or small range that price '
                      'left aggressively, then later revisits before continuing in the '
                      'original direction.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. How it forms'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Price creates a strong impulse move away from a small base or block.',
                    'The move often leaves imbalance or untraded price in the leg.',
                    'Later, price retraces back into that block to mitigate (fill) orders.',
                    'After mitigation, price often respects the block and continues.'
                  ],
                ),

                const SizedBox(height: 20),

                const _SectionTitle('Visual examples'),
                const SizedBox(height: 8),
                Text(
                  'Simple bullish and bearish mitigation block sketches. Focus on the idea '
                      'of an aggressive move away, then a clean retest into the same candle or zone.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                _MitigationIllustrationRow(primary: primary),

                const SizedBox(height: 20),

                const _SectionTitle('3. Chart context example'),
                const SizedBox(height: 8),
                Text(
                  'Below is a mini chart with many candles (over 20). The mitigation block '
                      'is highlighted as a zone, and the label is placed in free space so the candles '
                      'stay clear and readable.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                const _MitigationContextChartCard(),

                const SizedBox(height: 20),

                const _SectionTitle('4. How traders use mitigation blocks'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Wait for price to return to the block after an impulsive move.',
                    'Look for reaction (wick rejection, structure shift, or lower timeframe confirmation).',
                    'Use the edges of the block plus recent highs/lows to define stop loss.',
                    'Target continuation in the direction of the original impulse.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('5. Mistakes to avoid'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Marking every candle as a mitigation block without a clear impulse.',
                    'Forcing trades when the higher timeframe structure is against the setup.',
                    'Ignoring liquidity and just trading blocks alone.',
                    'Not having clear invalidation if the block fails.',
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
                          'Mitigation blocks work best when they are in line with the main trend, '
                              'near key levels and combined with other confluences like liquidity and '
                              'higher timeframe structure.',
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

/// header card with small mitigation block visual

class _MitigationHeaderCard extends StatelessWidget {
  final Color primary;

  const _MitigationHeaderCard({required this.primary});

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
              painter: _MitigationMiniPainter(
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
                  'Price returns to clean an old zone',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Mitigation blocks show where price may revisit a previous candle or '
                      'zone to fill orders before the next move.',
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

/// small painter for header

class _MitigationMiniPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;
  final Color neutralColor;

  _MitigationMiniPainter({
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

    final Paint basePaint = Paint()
      ..color = neutralColor.withOpacity(0.6)
      ..style = PaintingStyle.fill;

    // small base block
    final double baseTop = h * 0.55;
    final double baseBottom = h * 0.82;
    final double baseLeft = w * 0.18;
    final double baseRight = w * 0.46;

    final RRect base = RRect.fromRectAndRadius(
      Rect.fromLTRB(baseLeft, baseTop, baseRight, baseBottom),
      const Radius.circular(3),
    );
    canvas.drawRRect(base, basePaint);

    // impulsive move up candle
    final double impLeft = w * 0.50;
    final double impRight = w * 0.78;
    final double impTop = h * 0.18;
    final double impBottom = h * 0.70;

    final RRect impulsive = RRect.fromRectAndRadius(
      Rect.fromLTRB(impLeft, impTop, impRight, impBottom),
      const Radius.circular(3),
    );
    canvas.drawRRect(impulsive, bullPaint);

    // simple arrow from base to top
    final Paint arrowPaint = Paint()
      ..color = bullColor
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke;

    final Offset start = Offset(
      (baseLeft + baseRight) / 2,
      baseTop,
    );
    final Offset end = Offset(
      (impLeft + impRight) / 2,
      impTop,
    );
    canvas.drawLine(start, end, arrowPaint);

    final Path head = Path()
      ..moveTo(end.dx, end.dy)
      ..lineTo(end.dx - 4, end.dy + 6)
      ..lineTo(end.dx + 4, end.dy + 6)
      ..close();

    final Paint headFill = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(head, headFill);
  }

  @override
  bool shouldRepaint(covariant _MitigationMiniPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor ||
        oldDelegate.neutralColor != neutralColor;
  }
}

/// row with bullish and bearish mitigation sketches

class _MitigationIllustrationRow extends StatelessWidget {
  final Color primary;

  const _MitigationIllustrationRow({required this.primary});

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
                    painter: _BullishMitigationPainter(
                      bullColor: Colors.greenAccent,
                      bearColor: Colors.redAccent,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Bullish mitigation',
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
                    painter: _BearishMitigationPainter(
                      bullColor: Colors.greenAccent,
                      bearColor: Colors.redAccent,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Bearish mitigation',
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

class _BullishMitigationPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _BullishMitigationPainter({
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
    final Paint zonePaint = Paint()
      ..color = bullColor.withOpacity(0.16)
      ..style = PaintingStyle.fill;

    // small bearish block (to be mitigated)
    final double blockTop = h * 0.55;
    final double blockBottom = h * 0.82;
    final double blockLeft = w * 0.18;
    final double blockRight = w * 0.48;
    final RRect block = RRect.fromRectAndRadius(
      Rect.fromLTRB(blockLeft, blockTop, blockRight, blockBottom),
      const Radius.circular(2),
    );
    canvas.drawRRect(block, bearPaint);

    // highlight zone
    final RRect zone = RRect.fromRectAndRadius(
      Rect.fromLTRB(blockLeft - 2, blockTop - 3, blockRight + 2, blockBottom + 3),
      const Radius.circular(3),
    );
    canvas.drawRRect(zone, zonePaint);

    // impulsive move up candle
    final double impLeft = w * 0.55;
    final double impRight = w * 0.85;
    final double impTop = h * 0.18;
    final double impBottom = h * 0.70;
    final RRect impulsive = RRect.fromRectAndRadius(
      Rect.fromLTRB(impLeft, impTop, impRight, impBottom),
      const Radius.circular(3),
    );
    canvas.drawRRect(impulsive, bullPaint);

    // wick
    final double centerImp = (impLeft + impRight) / 2;
    final Paint wickPaint = Paint()
      ..color = bullColor.withOpacity(0.9)
      ..strokeWidth = 2;
    canvas.drawLine(
      Offset(centerImp, h * 0.10),
      Offset(centerImp, impTop),
      wickPaint,
    );
    canvas.drawLine(
      Offset(centerImp, impBottom),
      Offset(centerImp, h * 0.90),
      wickPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _BullishMitigationPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
  }
}

class _BearishMitigationPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _BearishMitigationPainter({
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
    final Paint zonePaint = Paint()
      ..color = bearColor.withOpacity(0.16)
      ..style = PaintingStyle.fill;

    // small bullish block (to be mitigated)
    final double blockTop = h * 0.25;
    final double blockBottom = h * 0.52;
    final double blockLeft = w * 0.18;
    final double blockRight = w * 0.48;
    final RRect block = RRect.fromRectAndRadius(
      Rect.fromLTRB(blockLeft, blockTop, blockRight, blockBottom),
      const Radius.circular(2),
    );
    canvas.drawRRect(block, bullPaint);

    // highlight zone
    final RRect zone = RRect.fromRectAndRadius(
      Rect.fromLTRB(blockLeft - 2, blockTop - 3, blockRight + 2, blockBottom + 3),
      const Radius.circular(3),
    );
    canvas.drawRRect(zone, zonePaint);

    // impulsive move down candle
    final double impLeft = w * 0.55;
    final double impRight = w * 0.85;
    final double impTop = h * 0.20;
    final double impBottom = h * 0.78;
    final RRect impulsive = RRect.fromRectAndRadius(
      Rect.fromLTRB(impLeft, impTop, impRight, impBottom),
      const Radius.circular(3),
    );
    canvas.drawRRect(impulsive, bearPaint);

    final double centerImp = (impLeft + impRight) / 2;
    final Paint wickPaint = Paint()
      ..color = bearColor.withOpacity(0.9)
      ..strokeWidth = 2;
    canvas.drawLine(
      Offset(centerImp, h * 0.10),
      Offset(centerImp, impTop),
      wickPaint,
    );
    canvas.drawLine(
      Offset(centerImp, impBottom),
      Offset(centerImp, h * 0.90),
      wickPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _BearishMitigationPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
  }
}

/// context chart card with many candles (20+)

class _MitigationContextChartCard extends StatelessWidget {
  const _MitigationContextChartCard();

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
        painter: _MitigationContextChartPainter(
          bullColor: Colors.greenAccent,
          bearColor: Colors.redAccent,
        ),
      ),
    );
  }
}

class _CtxCandle {
  final bool isBull;
  final double open;
  final double close;
  final double high;
  final double low;

  const _CtxCandle({
    required this.isBull,
    required this.open,
    required this.close,
    required this.high,
    required this.low,
  });
}

class _MitigationContextChartPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _MitigationContextChartPainter({
    required this.bullColor,
    required this.bearColor,
  });

  // 22 candles: some grind up, impulse, retest into mitigation block
  static const List<_CtxCandle> _candles = [
    _CtxCandle(isBull: true,  open: 0.84, close: 0.80, high: 0.78, low: 0.88),
    _CtxCandle(isBull: true,  open: 0.82, close: 0.78, high: 0.76, low: 0.86),
    _CtxCandle(isBull: false, open: 0.78, close: 0.81, high: 0.76, low: 0.83),
    _CtxCandle(isBull: true,  open: 0.82, close: 0.76, high: 0.74, low: 0.85),
    _CtxCandle(isBull: true,  open: 0.80, close: 0.72, high: 0.70, low: 0.83),
    _CtxCandle(isBull: false, open: 0.72, close: 0.76, high: 0.70, low: 0.79),
    _CtxCandle(isBull: true,  open: 0.76, close: 0.68, high: 0.66, low: 0.79),
    _CtxCandle(isBull: true,  open: 0.74, close: 0.64, high: 0.62, low: 0.77),

    // small block (mitigation zone)
    _CtxCandle(isBull: false, open: 0.64, close: 0.66, high: 0.62, low: 0.68),
    _CtxCandle(isBull: false, open: 0.66, close: 0.67, high: 0.63, low: 0.70),

    // strong impulse up leaving imbalance
    _CtxCandle(isBull: true,  open: 0.67, close: 0.52, high: 0.50, low: 0.70),
    _CtxCandle(isBull: true,  open: 0.54, close: 0.46, high: 0.44, low: 0.58),

    // follow through
    _CtxCandle(isBull: false, open: 0.46, close: 0.50, high: 0.44, low: 0.52),
    _CtxCandle(isBull: true,  open: 0.50, close: 0.42, high: 0.40, low: 0.53),

    // retrace down into block
    _CtxCandle(isBull: false, open: 0.42, close: 0.58, high: 0.40, low: 0.60),
    _CtxCandle(isBull: false, open: 0.58, close: 0.62, high: 0.56, low: 0.64),

    // touch inside mitigation block
    _CtxCandle(isBull: true,  open: 0.63, close: 0.55, high: 0.53, low: 0.66),

    // continuation away from block
    _CtxCandle(isBull: true,  open: 0.55, close: 0.48, high: 0.46, low: 0.58),
    _CtxCandle(isBull: true,  open: 0.50, close: 0.44, high: 0.42, low: 0.52),
    _CtxCandle(isBull: false, open: 0.44, close: 0.47, high: 0.42, low: 0.49),
    _CtxCandle(isBull: true,  open: 0.47, close: 0.40, high: 0.38, low: 0.49),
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
      ..strokeWidth = 1.1;

    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;

    final Paint bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;

    final Paint gridPaint = Paint()
      ..color = Colors.grey.shade400.withOpacity(0.35)
      ..strokeWidth = 0.7;

    // base line
    canvas.drawLine(
      Offset(0, h * 0.90),
      Offset(w, h * 0.90),
      gridPaint,
    );

    // mitigation block index range (two candles)
    const int blockStart = 8;
    const int blockEnd = 9;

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

    // mitigation zone rectangle (covering the two block candles)
    final double zoneLeft = (blockStart + 0.2) * gap;
    final double zoneRight = (blockEnd + 0.8) * gap;

    final double zoneTop = h * 0.60;
    final double zoneBottom = h * 0.70;

    final Paint zonePaint = Paint()
      ..color = bullColor.withOpacity(0.12)
      ..style = PaintingStyle.fill;
    final Paint zoneBorder = Paint()
      ..color = bullColor.withOpacity(0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3;

    final RRect zone = RRect.fromRectAndRadius(
      Rect.fromLTRB(zoneLeft, zoneTop, zoneRight, zoneBottom),
      const Radius.circular(3),
    );
    canvas.drawRRect(zone, zonePaint);
    canvas.drawRRect(zone, zoneBorder);

    // arrow from mitigation touch candle to label area
    final int touchIndex = 16;
    final double touchX = (touchIndex + 0.5) * gap;
    final double touchY = h * _candles[touchIndex].low;

    final Offset arrowStart = Offset(touchX, touchY);
    final Offset arrowEnd = Offset(w * 0.15, h * 0.30);

    final Paint arrowPaint = Paint()
      ..color = bullColor
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke;

    canvas.drawLine(arrowStart, arrowEnd, arrowPaint);

    final Path head = Path()
      ..moveTo(arrowEnd.dx, arrowEnd.dy)
      ..lineTo(arrowEnd.dx + 4, arrowEnd.dy + 6)
      ..lineTo(arrowEnd.dx - 4, arrowEnd.dy + 6)
      ..close();
    final Paint headFill = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(head, headFill);

    // label text in free space (top left, not over candles)
    final textSpan = TextSpan(
      text: 'Mitigation block\nprice retests zone\nthen continues higher',
      style: const TextStyle(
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
      maxWidth: size.width * 0.40,
    );
    final Offset labelOffset = Offset(
      w * 0.05,
      h * 0.10,
    );
    tp.paint(canvas, labelOffset);
  }

  @override
  bool shouldRepaint(covariant _MitigationContextChartPainter oldDelegate) {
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
