import 'package:flutter/material.dart';
import '../quiz/hammer_quiz.dart';

class HammerPage extends StatelessWidget {
  const HammerPage({Key? key}) : super(key: key);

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
          'Hammer',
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
                padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              onPressed: () {
  Navigator.of(context).push(
    PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const HammerQuizPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final offsetAnimation = Tween<Offset>(
          begin: const Offset(1.0, 0.0), // start from right
          end: Offset.zero,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: Curves.easeInOut,
        ));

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
                _HammerHeaderCard(primary: primary),

                const SizedBox(height: 16),

                const _SectionTitle('1. What is a Hammer'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'A Hammer is a single candlestick pattern that forms after a down move. '
                      'It has a small real body near the top of the candle and a long lower wick, '
                      'with little to no upper wick.\n\n'
                      'The long lower wick shows that sellers pushed price down strongly, but buyers '
                      'stepped in and forced price back up near the highs of the session.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. Typical meaning'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Usually signals rejection of lower prices after a decline.',
                    'Shows buyers absorbing selling pressure and defending a level.',
                    'Is most relevant at or near support, demand zones or prior lows.',
                  ],
                ),

                const SizedBox(height: 20),

                const _SectionTitle('Illustration'),
                const SizedBox(height: 8),
                Text(
                  'Focus on the shape: small body near the top, long lower shadow, almost no upper shadow. '
                      'That structure is what gives the pattern its name.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 12),
                const _HammerIllustrationCard(),

                const SizedBox(height: 20),

                const _SectionTitle('Chart context example'),
                const SizedBox(height: 8),
                Text(
                  'Here the Hammer is placed inside a small chart. Price is trending down into a support area, '
                      'prints a Hammer, and then rotates higher. The highlighted area and label show where a trader '
                      'might pay attention for potential long setups.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                const _HammerContextChartCard(),

                const SizedBox(height: 20),

                const _SectionTitle('3. Market psychology'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Sellers push price down aggressively during the candle.',
                    'At the lows, buyers step in and absorb that selling.',
                    'By the close, price is back near the highs of the session, forming the small body.',
                    'This flip from heavy selling to buying interest is what makes the Hammer powerful in the right place.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('4. How traders use it'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Look for Hammers after a down move, ideally at support, demand zones or liquidity pools below prior lows.',
                    'Combine with structure, trend, liquidity and confirmation candle after the Hammer.',
                    'Some traders place stops below the low of the Hammer and aim for logical upside targets.',
                    'Higher timeframe Hammers can be more meaningful than random low timeframe ones.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('5. Mistakes to avoid'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Calling every long lower wick a Hammer without checking the body position.',
                    'Trading Hammers that appear in the middle of a range with no clear context.',
                    'Ignoring volume, market conditions and higher timeframe structure.',
                    'Entering with no risk plan or fixed stop below the pattern.',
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
                          'Use the Hammer as a sign of rejection and possible shift in short term sentiment. '
                              'The edge comes from combining it with strong levels, liquidity and risk management, '
                              'rather than trading it in isolation.',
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

/// Header card with mini Hammer illustration

class _HammerHeaderCard extends StatelessWidget {
  final Color primary;

  const _HammerHeaderCard({required this.primary});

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
              painter: _HammerMiniPainter(
                bullColor: Colors.greenAccent,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Rejection from the lows',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'The Hammer shows sellers driving price down, but buyers stepping in and forcing '
                      'price back up near the highs of the candle.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color: theme.textTheme.bodySmall?.color
                        ?.withOpacity(0.8),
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

/// Main Hammer illustration card

class _HammerIllustrationCard extends StatelessWidget {
  const _HammerIllustrationCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(12),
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
            height: 110,
            child: CustomPaint(
              painter: _HammerMiniPainter(
                bullColor: Colors.greenAccent,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Classic Hammer',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// Context chart card

class _HammerContextChartCard extends StatelessWidget {
  const _HammerContextChartCard();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: 160,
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
        painter: _HammerContextChartPainter(
          bullColor: Colors.greenAccent,
          bearColor: Colors.redAccent,
        ),
      ),
    );
  }
}

/// Mini Hammer painter (single candle)

class _HammerMiniPainter extends CustomPainter {
  final Color bullColor;

  _HammerMiniPainter({
    required this.bullColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final wickPaint = Paint()
      ..color = bullColor
      ..strokeWidth = 2;

    final bodyPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;

    final double centerX = w * 0.5;

    final double bodyTop = h * 0.32;
    final double bodyBottom = h * 0.38;
    final double highY = h * 0.30;
    final double lowY = h * 0.82;

    // wick
    canvas.drawLine(
      Offset(centerX, highY),
      Offset(centerX, lowY),
      wickPaint,
    );

    // body near the top
    final RRect r = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        centerX - w * 0.13,
        bodyTop,
        centerX + w * 0.13,
        bodyBottom,
      ),
      const Radius.circular(2),
    );
    canvas.drawRRect(r, bodyPaint);
  }

  @override
  bool shouldRepaint(covariant _HammerMiniPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor;
  }
}

/// Candle model for context chart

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

/// Context painter: downtrend into Hammer then bounce

class _HammerContextChartPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _HammerContextChartPainter({
    required this.bullColor,
    required this.bearColor,
  });

  // Values are relative (0–1) of height
  static const List<_ContextCandle> _candles = [
    // Left: drift down
    _ContextCandle(isBull: false, open: 0.30, close: 0.40, high: 0.28, low: 0.44),
    _ContextCandle(isBull: false, open: 0.40, close: 0.48, high: 0.36, low: 0.52),
    _ContextCandle(isBull: true,  open: 0.48, close: 0.44, high: 0.40, low: 0.52),
    _ContextCandle(isBull: false, open: 0.44, close: 0.58, high: 0.42, low: 0.62),
    _ContextCandle(isBull: false, open: 0.56, close: 0.66, high: 0.54, low: 0.70),
    _ContextCandle(isBull: true,  open: 0.64, close: 0.60, high: 0.56, low: 0.68),
    _ContextCandle(isBull: false, open: 0.60, close: 0.72, high: 0.58, low: 0.76),

    // Hammer candle at the low
    _ContextCandle(isBull: true, open: 0.70, close: 0.64, high: 0.62, low: 0.86),

    // Right: bounce up
    _ContextCandle(isBull: true,  open: 0.64, close: 0.54, high: 0.50, low: 0.68),
    _ContextCandle(isBull: false, open: 0.54, close: 0.58, high: 0.50, low: 0.62),
    _ContextCandle(isBull: true,  open: 0.58, close: 0.48, high: 0.44, low: 0.62),
    _ContextCandle(isBull: true,  open: 0.50, close: 0.42, high: 0.38, low: 0.54),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final int count = _candles.length;
    final double gap = w / count;
    final double bodyWidth = gap * 0.55;

    final wickPaint = Paint()
      ..color = Colors.grey.shade600
      ..strokeWidth = 1.2;

    final bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    final bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;

    const int hammerIndex = 7;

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
      final RRect r = RRect.fromRectAndRadius(
        Rect.fromLTRB(
          centerX - bodyWidth / 2,
          topBody,
          centerX + bodyWidth / 2,
          bottomBody,
        ),
        const Radius.circular(2),
      );
      canvas.drawRRect(r, c.isBull ? bullPaint : bearPaint);
    }

    // Highlight Hammer candle area
    final double xHammer = (hammerIndex + 0.5) * gap;
    final double rectLeft = xHammer - bodyWidth * 1.3;
    final double rectRight = xHammer + bodyWidth * 1.3;
    final double rectTop = h * 0.48;
    final double rectBottom = h * 0.92;

    final highlightPaint = Paint()
      ..color = bullColor.withOpacity(0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawRect(
      Rect.fromLTRB(rectLeft, rectTop, rectRight, rectBottom),
      highlightPaint,
    );

    // Arrow and label (label in white for visibility)
    final Offset arrowStart = Offset(xHammer, rectTop - h * 0.03);
    final Offset arrowEnd =
    Offset(xHammer - bodyWidth * 2.2, rectTop - h * 0.18);

    final arrowPaint = Paint()
      ..color = bullColor
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    canvas.drawLine(arrowStart, arrowEnd, arrowPaint);

    final double ahSize = 6;
    final Path head = Path()
      ..moveTo(arrowEnd.dx, arrowEnd.dy)
      ..lineTo(arrowEnd.dx + ahSize, arrowEnd.dy + ahSize)
      ..lineTo(arrowEnd.dx - ahSize, arrowEnd.dy + ahSize)
      ..close();
    final Paint headFill = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(head, headFill);

    final textSpan = const TextSpan(
      text: 'Hammer at support\npossible long interest',
      style: TextStyle(
        fontSize: 10,
        color: Colors.white, // white label so it pops on dark chart
      ),
    );
    final textPainter = TextPainter(
      text: textSpan,
      textAlign: TextAlign.left,
      textDirection: TextDirection.ltr,
    );
    textPainter.layout(
      minWidth: 0,
      maxWidth: size.width * 0.7,
    );
    final Offset labelOffset = Offset(
      arrowEnd.dx - 4,
      arrowEnd.dy - 2,
    );
    textPainter.paint(canvas, labelOffset);
  }

  @override
  bool shouldRepaint(covariant _HammerContextChartPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
  }
}

/// Small helpers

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
