import 'package:flutter/material.dart';
import '../quiz/liquidity_void_quiz.dart';

class LiquidityVoidPage extends StatelessWidget {
  const LiquidityVoidPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primary = theme.colorScheme.primary;

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          'Liquidity Void',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.greenAccent,
                foregroundColor: Colors.black,
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
             onPressed: () {
  Navigator.push(
    context,
    PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const LiquidityVoidQuizPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0); // slide from right
        const end = Offset.zero;
        const curve = Curves.easeInOut;

        final tween = Tween(begin: begin, end: end)
            .chain(CurveTween(curve: curve));
        final offsetAnimation = animation.drive(tween);

        return SlideTransition(
          position: offsetAnimation,
          child: child,
        );
      },
    ),
  );
},

              child: const Text(
                'Attempt Quiz',
                style: TextStyle(fontWeight: FontWeight.bold),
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
                _LiquidityVoidHeaderCard(primary: primary),

                const SizedBox(height: 16),

                const _SectionTitle('1. What is a liquidity void'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'A liquidity void is an area on the chart where price moved away '
                      'very quickly, leaving little to no trading in between.\n\n'
                      'On candles, it looks like a fast move with long bodies and very '
                      'little overlap between the candles. That “empty space” is an '
                      'imbalance where orders were skipped.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. How a liquidity void forms'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'A strong impulsive move blasts through price levels with speed.',
                    'Very few trades happen in the middle of that move.',
                    'The candles often show big bodies and small or no wicks inside the zone.',
                    'This leaves an “air pocket” where price is not balanced.',
                  ],
                ),

                const SizedBox(height: 20),

                const _SectionTitle('Visual example'),
                const SizedBox(height: 8),
                Text(
                  'Below is a mini chart with many candles. The highlighted rectangle '
                      'shows a bearish liquidity void where price dropped quickly, leaving '
                      'a clean imbalance between candles.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                const _LiquidityVoidContextChartCard(),

                const SizedBox(height: 20),

                const _SectionTitle('3. Market psychology'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Smart money or aggressive players hit the market with strong orders.',
                    'Price rushes away, leaving behind levels with poor trading activity.',
                    'Later, price can come back into that void to rebalance orders.',
                    'The reaction when price revisits the void shows whether the move is still supported.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('4. How traders use liquidity voids'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Marking the void as a zone of interest for future reactions.',
                    'Waiting for price to trade back into the void and looking for confirmation setups.',
                    'Combining the void with higher timeframe structure, levels and confluences.',
                    'Using it to frame entries, stop loss and take profit around the edges of the zone.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('5. Mistakes to avoid'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Assuming every void must be filled immediately.',
                    'Trading the zone blindly without confirmation or structure.',
                    'Ignoring the overall trend and higher timeframe context.',
                    'Over leveraging just because price has “to come back and fill”.',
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
                        Icons.tips_and_updates_outlined,
                        size: 18,
                        color: primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'A liquidity void is a clue, not a signal by itself. The real edge '
                              'comes when you combine it with structure, confluences and solid '
                              'risk management.',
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

/// Header card with small liquidity void mini visual

class _LiquidityVoidHeaderCard extends StatelessWidget {
  final Color primary;

  const _LiquidityVoidHeaderCard({required this.primary});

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
              painter: _LiquidityVoidMiniPainter(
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
                  'Fast move, thin traded area',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'A liquidity void is an area where price rushed through levels, '
                      'leaving a thin or empty space that can act as a point of interest later.',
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

/// small mini illustration

class _LiquidityVoidMiniPainter extends CustomPainter {
  final Color bearColor;
  final Color neutralColor;

  _LiquidityVoidMiniPainter({
    required this.bearColor,
    required this.neutralColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint axisPaint = Paint()
      ..color = neutralColor.withOpacity(0.6)
      ..strokeWidth = 1.2;

    final Paint bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;

    final Paint neutralPaint = Paint()
      ..color = neutralColor.withOpacity(0.9)
      ..style = PaintingStyle.fill;

    final double bottom = h * 0.82;
    final double left = w * 0.10;
    final double right = w * 0.92;

    canvas.drawLine(
      Offset(left, bottom),
      Offset(right, bottom),
      axisPaint,
    );

    final int count = 9;
    final double gap = (right - left) / count;
    final double bodyWidth = gap * 0.55;

    for (int i = 0; i < count; i++) {
      final double centerX = left + (i + 0.5) * gap;

      late double openY;
      late double closeY;
      late double highY;
      late double lowY;
      late Paint bodyPaint;

      if (i == 4 || i == 5) {
        // two strong bearish candles making the void
        bodyPaint = bearPaint;
        openY = h * (0.36 + i * 0.02);
        closeY = h * (0.72 + i * 0.02);
        highY = openY - h * 0.03;
        lowY = closeY + h * 0.03;
      } else {
        bodyPaint = neutralPaint;
        final double base = 0.40 + 0.08 * (i % 3);
        final double range = 0.12;
        final bool isDown = i % 2 == 0;

        if (isDown) {
          openY = h * base;
          closeY = h * (base + range);
        } else {
          openY = h * (base + range);
          closeY = h * base;
        }
        highY = openY - h * 0.03;
        lowY = closeY + h * 0.03;
      }

      final double topBody = openY < closeY ? openY : closeY;
      final double bottomBody = openY < closeY ? closeY : openY;

      final Paint wickPaint = Paint()
        ..color = neutralColor.withOpacity(0.8)
        ..strokeWidth = 1.1;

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

    // small highlighted band showing "void"
    final Paint bandPaint = Paint()
      ..color = bearColor.withOpacity(0.15)
      ..style = PaintingStyle.fill;

    final Rect bandRect = Rect.fromLTRB(
      left + gap * 3.2,
      h * 0.40,
      left + gap * 6.0,
      h * 0.70,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(bandRect, const Radius.circular(4)),
      bandPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _LiquidityVoidMiniPainter oldDelegate) {
    return oldDelegate.bearColor != bearColor ||
        oldDelegate.neutralColor != neutralColor;
  }
}

/// big context chart card

class _LiquidityVoidContextChartCard extends StatelessWidget {
  const _LiquidityVoidContextChartCard();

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
        painter: _LiquidityVoidContextChartPainter(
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

class _LiquidityVoidContextChartPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _LiquidityVoidContextChartPainter({
    required this.bullColor,
    required this.bearColor,
  });

  // relative values 0 to 1 for height mapping
  static const List<_ContextCandle> _candles = [
    _ContextCandle(isBull: true, open: 0.70, close: 0.66, high: 0.64, low: 0.74),
    _ContextCandle(isBull: false, open: 0.66, close: 0.72, high: 0.64, low: 0.74),
    _ContextCandle(isBull: true, open: 0.71, close: 0.67, high: 0.65, low: 0.75),
    _ContextCandle(isBull: false, open: 0.68, close: 0.76, high: 0.66, low: 0.78),

    // start of aggressive drop (liquidity void zone)
    _ContextCandle(isBull: false, open: 0.68, close: 0.82, high: 0.66, low: 0.86),
    _ContextCandle(isBull: false, open: 0.80, close: 0.90, high: 0.78, low: 0.94),
    _ContextCandle(isBull: false, open: 0.88, close: 0.96, high: 0.86, low: 0.99),

    // after drop, small pauses below
    _ContextCandle(isBull: true, open: 0.95, close: 0.91, high: 0.89, low: 0.97),
    _ContextCandle(isBull: false, open: 0.92, close: 0.98, high: 0.90, low: 1.00),
    _ContextCandle(isBull: true, open: 0.97, close: 0.93, high: 0.91, low: 0.99),
    _ContextCandle(isBull: false, open: 0.94, close: 1.00, high: 0.92, low: 1.02),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    // background grid line
    final Paint gridPaint = Paint()
      ..color = Colors.grey.shade400.withOpacity(0.35)
      ..strokeWidth = 0.7;

    canvas.drawLine(
      Offset(0, h * 0.88),
      Offset(w, h * 0.88),
      gridPaint,
    );

    final int count = _candles.length;
    final double gap = w / count;
    final double bodyWidth = gap * 0.55;

    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    final Paint bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;
    final Paint wickPaint = Paint()
      ..color = Colors.grey.shade600
      ..strokeWidth = 1.1;

    // draw candles first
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

    // highlight liquidity void zone (around the long drop candles)
    final int startIndex = 4;
    final int endIndex = 6;

    final double voidLeft = (startIndex + 0.15) * gap;
    final double voidRight = (endIndex + 0.85) * gap;
    final double voidTop = h * 0.72;
    final double voidBottom = h * 0.96;

    final Paint zonePaint = Paint()
      ..color = bearColor.withOpacity(0.15)
      ..style = PaintingStyle.fill;
    final Paint zoneBorderPaint = Paint()
      ..color = bearColor.withOpacity(0.7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final RRect zone = RRect.fromRectAndRadius(
      Rect.fromLTRB(voidLeft, voidTop, voidRight, voidBottom),
      const Radius.circular(6),
    );
    canvas.drawRRect(zone, zonePaint);
    canvas.drawRRect(zone, zoneBorderPaint);

    // arrow pointing to the void from below
    final double arrowX = voidLeft + (voidRight - voidLeft) * 0.25;
    final Offset arrowStart = Offset(arrowX, h * 0.92);
    final Offset arrowEnd = Offset(arrowX, voidBottom + 4);

    final Paint arrowPaint = Paint()
      ..color = bearColor
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke;

    canvas.drawLine(arrowStart, arrowEnd, arrowPaint);

    final Path head = Path()
      ..moveTo(arrowEnd.dx, arrowEnd.dy)
      ..lineTo(arrowEnd.dx - 4, arrowEnd.dy + 7)
      ..lineTo(arrowEnd.dx + 4, arrowEnd.dy + 7)
      ..close();
    final Paint headFill = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(head, headFill);

    // label in free space, not on top of candles (use white for visibility on dark)
    final TextSpan span = const TextSpan(
      text: 'Liquidity void area\nfast move with thin trading',
      style: TextStyle(
        fontSize: 10,
        color: Colors.white,
      ),
    );
    final TextPainter tp = TextPainter(
      text: span,
      textAlign: TextAlign.left,
      textDirection: TextDirection.ltr,
    );
    tp.layout(
      minWidth: 0,
      maxWidth: size.width * 0.55,
    );
    final Offset labelOffset = Offset(
      voidRight + 6 <= w ? voidRight + 6 : w * 0.05,
      voidTop - tp.height - 4,
    );
    tp.paint(canvas, labelOffset);
  }

  @override
  bool shouldRepaint(
      covariant _LiquidityVoidContextChartPainter oldDelegate,
      ) {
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
