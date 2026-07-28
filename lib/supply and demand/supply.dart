import 'package:flutter/material.dart';
import '../quiz/supply_quiz.dart';

class SupplyPage extends StatelessWidget {
  const SupplyPage({super.key});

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
          'Supply',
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
                    const SupplyQuizPage(),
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
                _SupplyHeaderCard(primary: primary),

                const SizedBox(height: 16),

                const _SectionTitle('1. What is a supply zone'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'A supply zone is an area on the chart where sellers previously stepped in '
                      'aggressively and pushed price down.\n\n'
                      'When price returns to this zone later, many traders expect that some of those '
                      'sellers or new participants may defend the level again and create resistance.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. What a strong supply zone often looks like'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Price pauses or forms a tight base, then drops away with strong bearish candles.',
                    'The move away from the zone is clean, with little overlap between candles.',
                    'The zone has not been retested many times. Fresh levels usually react better.',
                    'The zone lines up with a higher timeframe resistance or previous swing high.',
                  ],
                ),

                const SizedBox(height: 20),

                const _SectionTitle('Visual example'),
                const SizedBox(height: 8),
                Builder(
                  builder: (context) {
                    return Text(
                      'Below is a mini chart with many candles. '
                          'You can see price rallying into a supply area, reacting from it, '
                          'and then starting a push lower. The label sits in free space so it does '
                          'not cover candles.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        height: 1.4,
                        color:
                        theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 10),
                const _SupplyContextChartCard(),

                const SizedBox(height: 20),

                const _SectionTitle('3. Market psychology behind supply'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'At supply, there were previously more willing sellers than buyers.',
                    'Large players may have sold or taken profit there and could defend it again.',
                    'Late buyers who got trapped near the top may close their trades when price returns, adding extra selling pressure.',
                    'As price rejects the zone, more traders jump in short, adding to the move.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('4. Common ways traders use supply zones'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Waiting for price to return to a clear supply zone and then watching for confirmation to enter short.',
                    'Using supply zones together with trend direction from a higher timeframe.',
                    'Placing stop losses above the zone or above the recent swing high.',
                    'Taking partial profits as price moves into nearby support or demand areas.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('5. Mistakes to avoid'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Selling every tiny reaction without checking higher timeframe bias.',
                    'Using old, over-tapped zones that price has already traded through many times.',
                    'Ignoring liquidity above the zone where price might grab stops before reversing.',
                    'Trading large size just because the zone reacted once in the past.',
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
                        Icons.trending_down_rounded,
                        size: 18,
                        color: primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Supply zones work best as part of a complete plan. '
                              'Combine them with structure, trend, liquidity and strict risk management '
                              'instead of treating them as magic reversal lines.',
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

/// Header card with small supply mini chart

class _SupplyHeaderCard extends StatelessWidget {
  final Color primary;

  const _SupplyHeaderCard({required this.primary});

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
              painter: _SupplyMiniPainter(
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
                  'Area where sellers took control',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Supply zones mark regions where price could not continue higher before, '
                      'and where a new wave of selling may appear again when price revisits.',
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

class _SupplyMiniPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _SupplyMiniPainter({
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
      ..color = bearColor.withOpacity(0.12)
      ..style = PaintingStyle.fill;
    final Paint zoneBorder = Paint()
      ..color = bearColor.withOpacity(0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    final double zoneTop = h * 0.15;
    final double zoneBottom = h * 0.32;
    final Rect zoneRect = Rect.fromLTRB(
      w * 0.10,
      zoneTop,
      w * 0.90,
      zoneBottom,
    );
    canvas.drawRect(zoneRect, zonePaint);
    canvas.drawRect(zoneRect, zoneBorder);

    final double bottom = h * 0.86;
    final double gap = (w * 0.8) / 4;
    final double bodyWidth = gap * 0.6;

    for (int i = 0; i < 4; i++) {
      final double centerX = w * 0.15 + i * gap;

      final bool isBear = i >= 2;
      final Paint bodyPaint = isBear ? bearPaint : bullPaint;

      final double topBody =
      isBear ? zoneTop + 2 : zoneBottom + (i == 0 ? 4 : -2);
      final double bottomBody = bottom - (i * 5);

      final RRect body = RRect.fromRectAndRadius(
        Rect.fromLTRB(
          centerX - bodyWidth / 2,
          topBody,
          centerX + bodyWidth / 2,
          bottomBody,
        ),
        const Radius.circular(3),
      );
      canvas.drawRRect(body, bodyPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _SupplyMiniPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
  }
}

/// context chart card with many candles and a clear supply zone

class _SupplyContextChartCard extends StatelessWidget {
  const _SupplyContextChartCard();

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
        painter: _SupplyContextChartPainter(
          bullColor: Colors.greenAccent,
          bearColor: Colors.redAccent,
          darkBackground: isDark,
        ),
      ),
    );
  }
}

class _SupplyContextCandle {
  final bool isBull;
  final double open;
  final double close;
  final double high;
  final double low;

  const _SupplyContextCandle({
    required this.isBull,
    required this.open,
    required this.close,
    required this.high,
    required this.low,
  });
}

class _SupplyContextChartPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;
  final bool darkBackground;

  _SupplyContextChartPainter({
    required this.bullColor,
    required this.bearColor,
    required this.darkBackground,
  });

  // 24 candles to give a real chart feel
  static const List<_SupplyContextCandle> _candles = [
    _SupplyContextCandle(isBull: true, open: 0.78, close: 0.74, high: 0.72, low: 0.82),
    _SupplyContextCandle(isBull: true, open: 0.76, close: 0.70, high: 0.68, low: 0.80),
    _SupplyContextCandle(isBull: true, open: 0.74, close: 0.66, high: 0.64, low: 0.78),
    _SupplyContextCandle(isBull: false, open: 0.66, close: 0.69, high: 0.63, low: 0.72),
    _SupplyContextCandle(isBull: true, open: 0.70, close: 0.64, high: 0.62, low: 0.74),
    _SupplyContextCandle(isBull: true, open: 0.68, close: 0.60, high: 0.58, low: 0.72),
    _SupplyContextCandle(isBull: true, open: 0.66, close: 0.56, high: 0.54, low: 0.70),
    _SupplyContextCandle(isBull: false, open: 0.56, close: 0.60, high: 0.54, low: 0.62),
    _SupplyContextCandle(isBull: true, open: 0.61, close: 0.55, high: 0.53, low: 0.64),
    _SupplyContextCandle(isBull: true, open: 0.59, close: 0.51, high: 0.49, low: 0.62),

    // approach into supply
    _SupplyContextCandle(isBull: true, open: 0.54, close: 0.46, high: 0.44, low: 0.58),
    _SupplyContextCandle(isBull: true, open: 0.50, close: 0.42, high: 0.40, low: 0.54),
    _SupplyContextCandle(isBull: true, open: 0.47, close: 0.38, high: 0.36, low: 0.50),
    _SupplyContextCandle(isBull: true, open: 0.45, close: 0.34, high: 0.32, low: 0.48),

    // inside supply and rejection
    _SupplyContextCandle(isBull: true, open: 0.38, close: 0.30, high: 0.28, low: 0.40),
    _SupplyContextCandle(isBull: false, open: 0.30, close: 0.36, high: 0.28, low: 0.38),
    _SupplyContextCandle(isBull: false, open: 0.34, close: 0.44, high: 0.30, low: 0.46),

    // drop away from supply
    _SupplyContextCandle(isBull: false, open: 0.44, close: 0.60, high: 0.42, low: 0.62),
    _SupplyContextCandle(isBull: false, open: 0.60, close: 0.70, high: 0.58, low: 0.72),
    _SupplyContextCandle(isBull: false, open: 0.69, close: 0.77, high: 0.67, low: 0.80),
    _SupplyContextCandle(isBull: false, open: 0.76, close: 0.84, high: 0.72, low: 0.86),
    _SupplyContextCandle(isBull: false, open: 0.84, close: 0.90, high: 0.80, low: 0.93),
    _SupplyContextCandle(isBull: false, open: 0.89, close: 0.96, high: 0.86, low: 0.99),
    _SupplyContextCandle(isBull: false, open: 0.95, close: 1.02, high: 0.92, low: 1.05),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final int count = _candles.length;
    final double gap = w / count;
    final double bodyWidth = gap * 0.55;

    final Paint gridPaint = Paint()
      ..color = (darkBackground ? Colors.white : Colors.black)
          .withOpacity(0.22)
      ..strokeWidth = 0.7;

    // bottom guide line
    canvas.drawLine(
      Offset(0, h * 0.90),
      Offset(w, h * 0.90),
      gridPaint,
    );

    final Paint wickPaint = Paint()
      ..color = (darkBackground ? Colors.white70 : Colors.grey.shade600)
      ..strokeWidth = 1.1;

    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    final Paint bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;

    // supply zone rectangle
    final double zoneTop = h * 0.28;
    final double zoneBottom = h * 0.43;
    final double zoneLeft = gap * 9.8;
    final double zoneRight = gap * 16.2;

    final Paint zoneFill = Paint()
      ..color = bearColor.withOpacity(0.10)
      ..style = PaintingStyle.fill;
    final Paint zoneBorder = Paint()
      ..color = bearColor.withOpacity(0.85)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    final Rect zoneRect = Rect.fromLTRB(
      zoneLeft,
      zoneTop,
      zoneRight,
      zoneBottom,
    );
    canvas.drawRect(zoneRect, zoneFill);
    canvas.drawRect(zoneRect, zoneBorder);

    // candles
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

    // arrow from zone to the downside
    final Paint arrowPaint = Paint()
      ..color = bearColor
      ..strokeWidth = 1.8
      ..style = PaintingStyle.stroke;

    final Offset arrowStart = Offset(
      (zoneLeft + zoneRight) / 2,
      zoneBottom + 4,
    );
    final Offset arrowEnd = Offset(
      arrowStart.dx + w * 0.08,
      h * 0.80,
    );
    canvas.drawLine(arrowStart, arrowEnd, arrowPaint);

    final Path head = Path()
      ..moveTo(arrowEnd.dx, arrowEnd.dy)
      ..lineTo(arrowEnd.dx - 5, arrowEnd.dy - 7)
      ..lineTo(arrowEnd.dx + 5, arrowEnd.dy - 3)
      ..close();
    final Paint headFill = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(head, headFill);

    // label in free space on the top right, not over candles
    final Color labelColor =
    darkBackground ? Colors.white : Colors.black87;

    final TextSpan labelSpan = TextSpan(
      text: 'Supply zone where\nsellers previously\npushed price down',
      style: TextStyle(
        fontSize: 10,
        color: labelColor,
      ),
    );
    final TextPainter labelPainter = TextPainter(
      text: labelSpan,
      textAlign: TextAlign.left,
      textDirection: TextDirection.ltr,
    );
    labelPainter.layout(
      minWidth: 0,
      maxWidth: size.width * 0.45,
    );

    final Offset labelOffset = Offset(
      w * 0.52,
      h * 0.08,
    );
    labelPainter.paint(canvas, labelOffset);
  }

  @override
  bool shouldRepaint(covariant _SupplyContextChartPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor ||
        oldDelegate.darkBackground != darkBackground;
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
