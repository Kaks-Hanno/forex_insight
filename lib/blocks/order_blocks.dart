import 'package:flutter/material.dart';
import '../quiz/order_blocks_quiz.dart';

class OrderBlocksPage extends StatelessWidget {
  const OrderBlocksPage({super.key});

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
          'Order Blocks',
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
                        const OrderBlocksQuizPage(),
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                      final curvedAnimation =
                          CurvedAnimation(parent: animation, curve: Curves.easeInOut);

                      final offsetTween = Tween<Offset>(
                        begin: const Offset(1.0, 0.0), // start from right
                        end: Offset.zero,
                      );

                      return SlideTransition(
                        position: offsetTween.animate(curvedAnimation),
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
                _OrderBlockHeaderCard(primary: primary),

                const SizedBox(height: 16),

                const _SectionTitle('1. What is an order block'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'An order block is a price zone where big players like banks and '
                      'institutions placed a lot of orders. It usually shows as a small '
                      'consolidation or a last push candle before a strong move away.\n\n'
                      'When price returns to that zone later, traders watch it as a possible '
                      'area where those large orders may react again.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. Types of order blocks'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Bullish order block: Often a last bearish candle or small base before a strong move up.',
                    'Bearish order block: Often a last bullish candle or small base before a strong move down.',
                    'The key element is an intense move away from the block, showing strong imbalance.',
                  ],
                ),

                const SizedBox(height: 20),

                const _SectionTitle('Illustrations'),
                const SizedBox(height: 8),
                Text(
                  'These small visuals show classic bullish and bearish order block ideas. '
                      'Focus on the base or last candle before the strong move away.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                _OrderBlockIllustrationRow(primary: primary),

                const SizedBox(height: 20),

                const _SectionTitle('3. Chart context example'),
                const SizedBox(height: 8),
                Text(
                  'Below is a simplified mini chart with many candles. The order block '
                      'zone is highlighted as a base. Price leaves strongly, then the label '
                      'shows where a trader might look for an entry if price returns to tap the block again.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                _OrderBlockContextChartCard(),

                const SizedBox(height: 20),

                const _SectionTitle('4. Market psychology'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Big players accumulate or distribute positions inside the block.',
                    'The strong move away shows that liquidity was consumed and price had to move to find new orders.',
                    'When price returns, some unfilled or reloaded orders may still be sitting in that zone.',
                    'Retail traders often chase the move, while smart money cares about the original block.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('5. How traders use order blocks'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Marking valid blocks that caused clear imbalances or breaks of structure.',
                    'Waiting for price to return to the block instead of entering in the middle of a move.',
                    'Combining blocks with confluences like higher timeframe direction, liquidity and timing.',
                    'Placing stop loss outside or beyond the block and targeting logical levels such as highs, lows or other zones.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('6. Mistakes to avoid'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Marking every candle as an order block without a strong move away.',
                    'Ignoring higher timeframe structure and using blocks against major trend.',
                    'Entering blindly on first touch with no confirmation or risk plan.',
                    'Expecting every block to hold. Even good zones can fail.',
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
                          'Treat order blocks as zones, not exact lines. The edge comes from '
                              'combining them with trend, liquidity, timing and solid risk management, '
                              'not from one candle alone.',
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

/// header card with small order block mini visual

class _OrderBlockHeaderCard extends StatelessWidget {
  final Color primary;

  const _OrderBlockHeaderCard({required this.primary});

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
              painter: _OrderBlockMiniPainter(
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
                  'Base zone before strong move',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Order blocks highlight areas where strong hands likely entered. '
                      'Price often respects them when it returns later.',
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

/// mini order block painter (small base + impulsive move)

class _OrderBlockMiniPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _OrderBlockMiniPainter({
    required this.bullColor,
    required this.bearColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final double bottom = h * 0.82;
    final double topSafe = h * 0.22;

    final Paint basePaint = Paint()
      ..color = Colors.blueAccent.withOpacity(0.22)
      ..style = PaintingStyle.fill;

    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;

    final Paint bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;

    final Paint wickPaint = Paint()
      ..color = Colors.grey.shade500
      ..strokeWidth = 1.1;

    // base block zone
    final Rect blockRect = Rect.fromLTRB(
      w * 0.18,
      h * 0.52,
      w * 0.55,
      h * 0.70,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(blockRect, const Radius.circular(4)),
      basePaint,
    );

    // small candles inside block
    void drawCandle(double centerX, double open, double close, double high,
        double low, bool bull) {
      final double openY = h * open;
      final double closeY = h * close;
      final double highY = h * high;
      final double lowY = h * low;

      final double topBody = openY < closeY ? openY : closeY;
      final double bottomBody = openY < closeY ? closeY : openY;

      final double bodyWidth = w * 0.09;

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
      canvas.drawRRect(body, bull ? bullPaint : bearPaint);
    }

    // candles in block
    drawCandle( w * 0.25, 0.68, 0.60, 0.56, 0.74, false);
    drawCandle( w * 0.35, 0.66, 0.62, 0.58, 0.72, true);
    drawCandle( w * 0.45, 0.67, 0.61, 0.57, 0.73, false);

    // impulsive bullish candles leaving the block
    drawCandle( w * 0.64, 0.62, 0.46, 0.42, 0.70, true);
    drawCandle( w * 0.76, 0.50, 0.32, 0.28, 0.60, true);

    // small baseline
    canvas.drawLine(
      Offset(w * 0.12, bottom),
      Offset(w * 0.90, bottom),
      Paint()
        ..color = Colors.grey.shade600
        ..strokeWidth = 1.1,
    );
  }

  @override
  bool shouldRepaint(covariant _OrderBlockMiniPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
  }
}

class _OrderBlockIllustrationRow extends StatelessWidget {
  final Color primary;

  const _OrderBlockIllustrationRow({required this.primary});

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
                  : Colors.white.withOpacity(0.96),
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
                    painter: _OrderBlockMiniPainter(
                      bullColor: Colors.greenAccent,
                      bearColor: Colors.redAccent,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Bullish order block idea',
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
                  : Colors.white.withOpacity(0.96),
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
                    painter: _BearishOrderBlockMiniPainter(
                      bullColor: Colors.greenAccent,
                      bearColor: Colors.redAccent,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Bearish order block idea',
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

class _BearishOrderBlockMiniPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _BearishOrderBlockMiniPainter({
    required this.bullColor,
    required this.bearColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint basePaint = Paint()
      ..color = Colors.deepOrangeAccent.withOpacity(0.22)
      ..style = PaintingStyle.fill;

    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;

    final Paint bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;

    final Paint wickPaint = Paint()
      ..color = Colors.grey.shade500
      ..strokeWidth = 1.1;

    final double bottom = h * 0.82;

    // block
    final Rect blockRect = Rect.fromLTRB(
      w * 0.40,
      h * 0.30,
      w * 0.82,
      h * 0.48,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(blockRect, const Radius.circular(4)),
      basePaint,
    );

    void drawCandle(double centerX, double open, double close, double high,
        double low, bool bull) {
      final double openY = h * open;
      final double closeY = h * close;
      final double highY = h * high;
      final double lowY = h * low;

      final double topBody = openY < closeY ? openY : closeY;
      final double bottomBody = openY < closeY ? closeY : openY;
      final double bodyWidth = w * 0.09;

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
      canvas.drawRRect(body, bull ? bullPaint : bearPaint);
    }

    // candles in block (bullish small bodies)
    drawCandle( w * 0.48, 0.40, 0.34, 0.30, 0.46, true);
    drawCandle( w * 0.60, 0.42, 0.36, 0.32, 0.48, true);
    drawCandle( w * 0.72, 0.41, 0.35, 0.31, 0.47, true);

    // impulsive bearish candles leaving down
    drawCandle( w * 0.30, 0.50, 0.66, 0.46, 0.72, false);
    drawCandle( w * 0.18, 0.60, 0.78, 0.56, 0.84, false);

    // baseline
    canvas.drawLine(
      Offset(w * 0.10, bottom),
      Offset(w * 0.92, bottom),
      Paint()
        ..color = Colors.grey.shade600
        ..strokeWidth = 1.1,
    );
  }

  @override
  bool shouldRepaint(covariant _BearishOrderBlockMiniPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
  }
}

/// context chart with many candles and highlighted order block zone

class _OrderBlockContextChartCard extends StatelessWidget {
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
        painter: _OrderBlockContextChartPainter(
          bullColor: Colors.greenAccent,
          bearColor: Colors.redAccent,
          isDark: isDark,
        ),
      ),
    );
  }
}

class _OBCandle {
  final bool isBull;
  final double open;
  final double close;
  final double high;
  final double low;

  const _OBCandle({
    required this.isBull,
    required this.open,
    required this.close,
    required this.high,
    required this.low,
  });
}

class _OrderBlockContextChartPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;
  final bool isDark;

  _OrderBlockContextChartPainter({
    required this.bullColor,
    required this.bearColor,
    required this.isDark,
  });

  // values 0-1 for vertical mapping, but kept away from top so labels have free space
  static const List<_OBCandle> _candles = [
    _OBCandle(isBull: true, open: 0.80, close: 0.76, high: 0.74, low: 0.84),
    _OBCandle(isBull: true, open: 0.78, close: 0.74, high: 0.72, low: 0.82),
    _OBCandle(isBull: false, open: 0.74, close: 0.78, high: 0.72, low: 0.82),
    _OBCandle(isBull: true, open: 0.79, close: 0.73, high: 0.71, low: 0.83),
    _OBCandle(isBull: true, open: 0.77, close: 0.70, high: 0.68, low: 0.81),
    _OBCandle(isBull: false, open: 0.70, close: 0.74, high: 0.68, low: 0.78),

    // order block base zone (indices 6-9)
    _OBCandle(isBull: false, open: 0.70, close: 0.68, high: 0.66, low: 0.74),
    _OBCandle(isBull: true, open: 0.69, close: 0.65, high: 0.63, low: 0.73),
    _OBCandle(isBull: false, open: 0.68, close: 0.66, high: 0.64, low: 0.72),
    _OBCandle(isBull: true, open: 0.67, close: 0.64, high: 0.62, low: 0.71),

    // impulsive move up (imbalanced leg)
    _OBCandle(isBull: true, open: 0.66, close: 0.56, high: 0.54, low: 0.68),
    _OBCandle(isBull: true, open: 0.58, close: 0.48, high: 0.46, low: 0.60),
    _OBCandle(isBull: true, open: 0.50, close: 0.40, high: 0.38, low: 0.52),
    _OBCandle(isBull: false, open: 0.40, close: 0.44, high: 0.38, low: 0.48),

    // pullback towards block
    _OBCandle(isBull: false, open: 0.44, close: 0.50, high: 0.42, low: 0.52),
    _OBCandle(isBull: false, open: 0.50, close: 0.56, high: 0.48, low: 0.58),
    _OBCandle(isBull: true, open: 0.56, close: 0.52, high: 0.50, low: 0.60),

    // reaction and continuation
    _OBCandle(isBull: true, open: 0.53, close: 0.45, high: 0.43, low: 0.57),
    _OBCandle(isBull: true, open: 0.47, close: 0.39, high: 0.37, low: 0.49),
    _OBCandle(isBull: false, open: 0.39, close: 0.42, high: 0.37, low: 0.45),
    _OBCandle(isBull: true, open: 0.42, close: 0.36, high: 0.34, low: 0.46),
    _OBCandle(isBull: true, open: 0.38, close: 0.32, high: 0.30, low: 0.42),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final int count = _candles.length;
    final double gap = w / count;
    final double bodyWidth = gap * 0.55;

    // light grid line at bottom
    final Paint gridPaint = Paint()
      ..color = (isDark
          ? Colors.white70
          : Colors.grey.shade500)
          .withOpacity(0.25)
      ..strokeWidth = 0.7;

    canvas.drawLine(
      Offset(0, h * 0.86),
      Offset(w, h * 0.86),
      gridPaint,
    );

    final Paint wickPaint = Paint()
      ..color = isDark ? Colors.white60 : Colors.grey.shade700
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
    }

    // highlight the block zone (candles 6-9)
    final int blockStartIndex = 6;
    final int blockEndIndex = 9;

    final double blockLeft =
        (blockStartIndex + 0.1) * gap;
    final double blockRight =
        (blockEndIndex + 0.9) * gap;

    // use heights from those candles
    double top = h;
    double bottom = 0;
    for (int i = blockStartIndex; i <= blockEndIndex; i++) {
      final c = _candles[i];
      final double highY = h * c.high;
      final double lowY = h * c.low;
      if (highY < top) top = highY;
      if (lowY > bottom) bottom = lowY;
    }

    final Paint zonePaint = Paint()
      ..color = bullColor.withOpacity(0.12)
      ..style = PaintingStyle.fill;

    final Paint zoneBorderPaint = Paint()
      ..color = bullColor.withOpacity(0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    final RRect zoneRRect = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        blockLeft,
        top - h * 0.01,
        blockRight,
        bottom + h * 0.01,
      ),
      const Radius.circular(4),
    );
    canvas.drawRRect(zoneRRect, zonePaint);
    canvas.drawRRect(zoneRRect, zoneBorderPaint);

    // label for zone (place in free top space, off candles)
    final TextSpan zoneSpan = TextSpan(
      text: 'Bullish order block zone',
      style: TextStyle(
        fontSize: 10,
        color: isDark ? Colors.white : Colors.black87,
      ),
    );
    final TextPainter zonePainter = TextPainter(
      text: zoneSpan,
      textAlign: TextAlign.left,
      textDirection: TextDirection.ltr,
    );
    zonePainter.layout(
      minWidth: 0,
      maxWidth: size.width * 0.5,
    );
    final Offset zoneLabelOffset = Offset(
      blockLeft,
      h * 0.08,
    );
    zonePainter.paint(canvas, zoneLabelOffset);

    // arrow and label for possible entry
    final double entryX = (blockStartIndex + blockEndIndex + 1) / 2 * gap;
    final double entryY = bottom + h * 0.02;

    final Paint arrowPaint = Paint()
      ..color = bullColor
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;

    final Offset arrowStart = Offset(entryX + 4, entryY + h * 0.10);
    final Offset arrowEnd = Offset(entryX + 4, entryY + h * 0.015);

    canvas.drawLine(arrowStart, arrowEnd, arrowPaint);

    final Path head = Path()
      ..moveTo(arrowEnd.dx, arrowEnd.dy)
      ..lineTo(arrowEnd.dx - 4, arrowEnd.dy + 7)
      ..lineTo(arrowEnd.dx + 4, arrowEnd.dy + 7)
      ..close();

    canvas.drawPath(
      head,
      Paint()
        ..color = bullColor
        ..style = PaintingStyle.fill,
    );

    final TextSpan entrySpan = TextSpan(
      text: 'Possible long entry\nwhen price taps block',
      style: TextStyle(
        fontSize: 10,
        color: isDark ? Colors.white : Colors.black87,
      ),
    );
    final TextPainter entryPainter = TextPainter(
      text: entrySpan,
      textAlign: TextAlign.left,
      textDirection: TextDirection.ltr,
    );
    entryPainter.layout(
      minWidth: 0,
      maxWidth: size.width * 0.42,
    );
    final Offset entryOffset = Offset(
      arrowStart.dx + 6,
      arrowStart.dy - entryPainter.height * 0.5,
    );
    entryPainter.paint(canvas, entryOffset);
  }

  @override
  bool shouldRepaint(covariant _OrderBlockContextChartPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor ||
        oldDelegate.isDark != isDark;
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
                style: theme.textTheme.bodyMedium?.copyWith(
                  height: 1.4,
                ),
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
