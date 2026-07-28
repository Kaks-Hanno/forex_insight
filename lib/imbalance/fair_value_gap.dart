import 'package:flutter/material.dart';
import '../quiz/fair_value_gap_quiz.dart';

class FairValueGapPage extends StatelessWidget {
  const FairValueGapPage({super.key});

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
          'Fair Value Gap',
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
  Navigator.push(
    context,
    PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const FairValueGapQuizPage(),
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
                _FvgHeaderCard(primary: primary),

                const SizedBox(height: 16),

                const _SectionTitle('1. What is a Fair Value Gap'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'A fair value gap (FVG) is an imbalance in price where the market moved so aggressively '
                      'that one side did not get a chance to trade fairly.\n\n'
                      'On a candlestick chart it usually appears as a three-candle pattern where there is a clean empty space '
                      'between the wicks of candle one and candle three. That space is the gap or imbalance.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. Basic structure of an FVG'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Often seen as a three-candle move after a strong impulse.',
                    'Bullish FVG: fast move up leaves an unfilled gap below price.',
                    'Bearish FVG: fast move down leaves an unfilled gap above price.',
                    'The gap marks an area where price might later return to rebalance and fill orders.',
                  ],
                ),

                const SizedBox(height: 20),

                const _SectionTitle('Visual example: bullish FVG in context'),
                const SizedBox(height: 8),
                Text(
                  'Below is a mini chart with many candles. A strong push up leaves a clean gap, which is highlighted. '
                      'Later candles tap into that gap before price continues higher.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                const _FvgContextChartCard(),

                const SizedBox(height: 20),

                const _SectionTitle('3. Market psychology behind an FVG'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'A strong move shows aggressive buying or selling that jumped through prices.',
                    'Not all resting orders were matched during the impulse, so an imbalance is left behind.',
                    'Price often revisits that area later to rebalance and fill remaining orders.',
                    'When price returns to the gap and then rejects, it can confirm that side is still in control.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('4. How traders commonly use FVGs'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Marking FVGs on higher timeframes like H1, H4, or daily as key zones.',
                    'Waiting for price to return into the gap and then looking for rejection or confirmation to enter.',
                    'Using FVGs together with structure, support and resistance, and liquidity pools.',
                    'Placing stops beyond the gap and targeting nearby highs or lows when the reaction confirms.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('5. Mistakes to avoid with FVGs'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Taking every FVG blindly without checking the overall trend.',
                    'Forcing trades on tiny gaps on very low timeframes with a lot of noise.',
                    'Ignoring where liquidity is resting around the FVG zone.',
                    'Using FVGs as a full strategy on their own with no risk management or structure.',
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
                        Icons.auto_graph_rounded,
                        size: 18,
                        color: primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Treat fair value gaps as zones of interest, not automatic entries. '
                              'The cleaner the structure around the gap and the more confluences you add, '
                              'the higher the quality of the setup.',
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

/// header card with small FVG sketch

class _FvgHeaderCard extends StatelessWidget {
  final Color primary;

  const _FvgHeaderCard({required this.primary});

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
              painter: _FvgMiniPainter(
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
                  'Imbalance left by a fast move',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Fair value gaps mark areas where price moved too quickly and may later return to rebalance before continuing.',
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

class _FvgMiniPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _FvgMiniPainter({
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
    final Paint wickPaint = Paint()
      ..color = Colors.grey.shade500
      ..strokeWidth = 1.4;

    final double baseBottom = h * 0.82;
    final double gap = w / 5;
    final double bodyWidth = gap * 0.55;

    List<double> opens = [
      0.78,
      0.72,
      0.68,
      0.63,
      0.60,
    ];
    List<double> closes = [
      0.74,
      0.68,
      0.58,
      0.52,
      0.50,
    ];
    List<bool> isBull = [true, true, true, true, true];

    for (int i = 0; i < 5; i++) {
      final double cx = (i + 0.8) * gap;
      final double openY = h * opens[i];
      final double closeY = h * closes[i];
      final double highY = openY - h * 0.04;
      final double lowY = baseBottom;

      canvas.drawLine(
        Offset(cx, highY),
        Offset(cx, lowY),
        wickPaint,
      );

      final double topBody = openY < closeY ? openY : closeY;
      final double bottomBody = openY < closeY ? closeY : openY;

      final RRect body = RRect.fromRectAndRadius(
        Rect.fromLTRB(
          cx - bodyWidth / 2,
          topBody,
          cx + bodyWidth / 2,
          bottomBody,
        ),
        const Radius.circular(3),
      );
      canvas.drawRRect(body, isBull[i] ? bullPaint : bearPaint);
    }

    final double fvgLeft = (2 + 0.5) * gap;
    final double fvgRight = (4 + 0.2) * gap;
    final double fvgTop = h * 0.60;
    final double fvgBottom = h * 0.72;

    final Paint boxPaint = Paint()
      ..color = bullColor.withOpacity(0.15)
      ..style = PaintingStyle.fill;
    final Paint borderPaint = Paint()
      ..color = bullColor.withOpacity(0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final RRect box = RRect.fromRectAndRadius(
      Rect.fromLTRB(fvgLeft, fvgTop, fvgRight, fvgBottom),
      const Radius.circular(3),
    );
    canvas.drawRRect(box, boxPaint);
    canvas.drawRRect(box, borderPaint);

    final textSpan = const TextSpan(
      text: 'Bullish FVG',
      style: TextStyle(
        fontSize: 9,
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
      maxWidth: size.width,
    );
    tp.paint(
      canvas,
      Offset(fvgLeft, fvgTop - tp.height - 2),
    );
  }

  @override
  bool shouldRepaint(covariant _FvgMiniPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
  }
}

/// big realistic chart with 20+ candles and FVG highlighted

class _FvgContextChartCard extends StatelessWidget {
  const _FvgContextChartCard();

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
        painter: _FvgContextChartPainter(
          bullColor: Colors.greenAccent,
          bearColor: Colors.redAccent,
        ),
      ),
    );
  }
}

class _FvgContextCandle {
  final bool isBull;
  final double open;
  final double close;
  final double high;
  final double low;

  const _FvgContextCandle({
    required this.isBull,
    required this.open,
    required this.close,
    required this.high,
    required this.low,
  });
}

class _FvgContextChartPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _FvgContextChartPainter({
    required this.bullColor,
    required this.bearColor,
  });

  // many candles to look realistic (24)
  static const List<_FvgContextCandle> _candles = [
    _FvgContextCandle(isBull: true, open: 0.84, close: 0.80, high: 0.79, low: 0.87),
    _FvgContextCandle(isBull: false, open: 0.80, close: 0.83, high: 0.79, low: 0.85),
    _FvgContextCandle(isBull: true, open: 0.82, close: 0.76, high: 0.75, low: 0.84),
    _FvgContextCandle(isBull: true, open: 0.77, close: 0.72, high: 0.71, low: 0.79),
    _FvgContextCandle(isBull: false, open: 0.72, close: 0.75, high: 0.71, low: 0.77),
    _FvgContextCandle(isBull: true, open: 0.76, close: 0.70, high: 0.69, low: 0.79),

    // impulse candle 1
    _FvgContextCandle(isBull: true, open: 0.72, close: 0.62, high: 0.61, low: 0.75),
    // impulse candle 2
    _FvgContextCandle(isBull: true, open: 0.64, close: 0.52, high: 0.51, low: 0.66),
    // impulse candle 3 – creates the FVG zone
    _FvgContextCandle(isBull: true, open: 0.56, close: 0.46, high: 0.45, low: 0.59),

    // after FVG, some consolidation and retest
    _FvgContextCandle(isBull: false, open: 0.47, close: 0.53, high: 0.45, low: 0.55),
    _FvgContextCandle(isBull: false, open: 0.52, close: 0.57, high: 0.50, low: 0.59),
    _FvgContextCandle(isBull: true, open: 0.58, close: 0.50, high: 0.48, low: 0.61), // tap into FVG
    _FvgContextCandle(isBull: true, open: 0.51, close: 0.44, high: 0.43, low: 0.54),
    _FvgContextCandle(isBull: true, open: 0.46, close: 0.40, high: 0.39, low: 0.49),

    _FvgContextCandle(isBull: false, open: 0.41, close: 0.45, high: 0.39, low: 0.47),
    _FvgContextCandle(isBull: true, open: 0.46, close: 0.38, high: 0.37, low: 0.49),
    _FvgContextCandle(isBull: true, open: 0.39, close: 0.33, high: 0.32, low: 0.42),
    _FvgContextCandle(isBull: false, open: 0.34, close: 0.37, high: 0.32, low: 0.39),
    _FvgContextCandle(isBull: true, open: 0.38, close: 0.30, high: 0.29, low: 0.41),
    _FvgContextCandle(isBull: true, open: 0.31, close: 0.27, high: 0.26, low: 0.34),
    _FvgContextCandle(isBull: false, open: 0.28, close: 0.30, high: 0.26, low: 0.32),
    _FvgContextCandle(isBull: true, open: 0.31, close: 0.25, high: 0.24, low: 0.34),
    _FvgContextCandle(isBull: true, open: 0.26, close: 0.22, high: 0.21, low: 0.29),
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

    canvas.drawLine(
      Offset(0, h * 0.88),
      Offset(w, h * 0.88),
      gridPaint,
    );

    for (int i = 0; i < count; i++) {
      final c = _candles[i];
      final double cx = (i + 0.5) * gap;

      final double openY = h * c.open;
      final double closeY = h * c.close;
      final double highY = h * c.high;
      final double lowY = h * c.low;

      final double topBody = openY < closeY ? openY : closeY;
      final double bottomBody = openY < closeY ? closeY : openY;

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

    // mark FVG zone between candle 6 and 8 (indexes)
    const int leftIndex = 6;
    const int rightIndex = 8;
    final _FvgContextCandle leftCandle = _candles[leftIndex];
    final _FvgContextCandle rightCandle = _candles[rightIndex];

    final double leftX = (leftIndex + 0.5) * gap;
    final double rightX = (rightIndex + 0.5) * gap;

    final double upper = h * leftCandle.low;
    final double lower = h * rightCandle.high;

    final double zoneTop = lower;
    final double zoneBottom = upper;

    final Paint zoneFill = Paint()
      ..color = bullColor.withOpacity(0.12)
      ..style = PaintingStyle.fill;
    final Paint zoneBorder = Paint()
      ..color = bullColor.withOpacity(0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    final Rect zoneRect = Rect.fromLTRB(
      leftX + bodyWidth * 0.1,
      zoneTop,
      rightX + gap * 1.2,
      zoneBottom,
    );
    final RRect zoneRRect = RRect.fromRectAndRadius(
      zoneRect,
      const Radius.circular(4),
    );
    canvas.drawRRect(zoneRRect, zoneFill);
    canvas.drawRRect(zoneRRect, zoneBorder);

    final Paint arrowPaint = Paint()
      ..color = bullColor
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke;

    final Offset arrowStart = Offset(
      rightX + gap * 0.3,
      zoneBottom + h * 0.04,
    );
    final Offset arrowEnd = Offset(
      rightX + gap * 0.3,
      zoneBottom + h * 0.12,
    );
    canvas.drawLine(arrowStart, arrowEnd, arrowPaint);

    final Path head = Path()
      ..moveTo(arrowEnd.dx, arrowEnd.dy)
      ..lineTo(arrowEnd.dx - 4, arrowEnd.dy - 7)
      ..lineTo(arrowEnd.dx + 4, arrowEnd.dy - 7)
      ..close();
    final Paint headFill = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(head, headFill);

    final textSpan = const TextSpan(
      text: 'Bullish fair value gap\nPrice returns here,\nthen continues up',
      style: TextStyle(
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
      maxWidth: size.width * 0.55,
    );
    final double labelX = zoneRect.left;
    final double labelY = h * 0.08;
    tp.paint(canvas, Offset(labelX, labelY));
  }

  @override
  bool shouldRepaint(covariant _FvgContextChartPainter oldDelegate) {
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
