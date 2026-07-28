import 'package:flutter/material.dart';
import '../quiz/morning_star_quiz.dart';

class MorningStarPage extends StatelessWidget {
  const MorningStarPage({Key? key}) : super(key: key);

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
          'Morning Star',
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
          const MorningStarQuizPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeInOut,
        );
        final offsetTween = Tween<Offset>(
          begin: const Offset(1.0, 0.0), // slide in from right
          end: Offset.zero,
        );
        return SlideTransition(
          position: offsetTween.animate(curved),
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
                _MorningStarHeaderCard(primary: primary),

                const SizedBox(height: 16),

                const _SectionTitle('1. What is a Morning Star'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'A Morning Star is a three-candle bullish reversal pattern that forms after a down move.\n\n'
                      'It shows strong selling, then hesitation or a pause, followed by strong buying that pushes price '
                      'back up into the previous candle range. It is most meaningful near support or demand zones.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. Candle structure'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Candle 1: Strong bearish candle in the existing down move.',
                    'Candle 2: Small candle (can be bullish, bearish or a doji) that sits below or around the close of candle 1, showing hesitation.',
                    'Candle 3: Strong bullish candle that closes well into the body of candle 1, showing buyers stepping back in.',
                  ],
                ),

                const SizedBox(height: 20),

                const _SectionTitle('Illustrations'),
                const SizedBox(height: 8),
                Text(
                  'Simple visuals of a classic Morning Star and a slightly deeper version. Focus on how the third candle '
                      'pushes back into the first candle body after the small middle candle.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 12),
                const _MorningStarIllustrationRow(),

                const SizedBox(height: 20),

                const _SectionTitle('Chart context example'),
                const SizedBox(height: 8),
                Text(
                  'Below is a mini chart. Price is in a down move, prints a strong bearish candle, then a small candle, '
                      'then a strong bullish candle. The cluster is highlighted to show where a trader might pay attention for '
                      'a possible shift in direction after confirmation.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                const _MorningStarContextChartCard(),

                const SizedBox(height: 20),

                const _SectionTitle('3. Market psychology'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Candle 1: Sellers are clearly in control and push price down strongly.',
                    'Candle 2: The market pauses. Neither side is able to extend the move aggressively.',
                    'Candle 3: Buyers step in strongly, rejecting the lower prices and closing back into the prior range.',
                    'Together this shows selling pressure fading and buyers willing to take control around that area.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('4. Common trading context'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'Morning Stars are more powerful at meaningful locations on the chart instead of random spots in the middle of a range.',
                ),
                const SizedBox(height: 6),
                const _BulletList(
                  bullets: [
                    'At a clear demand zone or support after a sustained down move.',
                    'At previous swing lows, higher timeframe levels or liquidity areas.',
                    'In line with a higher timeframe bullish structure, for example a retest in an overall uptrend.',
                    'As part of a confluence with volume, liquidity sweeps or strong rejection wicks.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('5. Mistakes to avoid'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Using the Morning Star without checking where it is forming on the chart.',
                    'Forcing the pattern when the third candle does not close back into the first candle body.',
                    'Ignoring the higher timeframe trend and trading it against a very strong bearish environment.',
                    'Entering without a defined stop loss under the pattern and realistic targets around structure.',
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
                          'Use Morning Stars as part of a story: down move into a key area, loss of momentum, then buyers stepping in. '
                              'The edge comes from combining the pattern with levels, liquidity and solid risk management, not from the pattern alone.',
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

/// Header card with compact Morning Star icon

class _MorningStarHeaderCard extends StatelessWidget {
  final Color primary;

  const _MorningStarHeaderCard({required this.primary});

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
              painter: _MorningStarIconPainter(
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
                  'Three-candle bullish reversal',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Morning Stars show selling pressure slowing down and buyers stepping back in after a short pause at lower prices.',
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

/// Row with two Morning Star variations

class _MorningStarIllustrationRow extends StatelessWidget {
  const _MorningStarIllustrationRow();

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
                    painter: _ClassicMorningStarPainter(
                      bullColor: Colors.greenAccent,
                      bearColor: Colors.redAccent,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Classic Morning Star',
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
                    painter: _DeeperMorningStarPainter(
                      bullColor: Colors.greenAccent,
                      bearColor: Colors.redAccent,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Deeper pullback version',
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

/// Context chart card

class _MorningStarContextChartCard extends StatelessWidget {
  const _MorningStarContextChartCard();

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
        painter: _MorningStarContextChartPainter(
          bullColor: Colors.greenAccent,
          bearColor: Colors.redAccent,
        ),
      ),
    );
  }
}

/// Icon painter: tiny Morning Star in header

class _MorningStarIconPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _MorningStarIconPainter({
    required this.bullColor,
    required this.bearColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;
    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    final Paint wickPaint = Paint()
      ..color = Colors.grey.shade600
      ..strokeWidth = 2;

    final double gap = w / 4;
    final double bodyWidth = gap * 0.6;

    // Candle 1: bearish
    final double c1x = gap * 1;
    final double c1open = h * 0.30;
    final double c1close = h * 0.70;
    final RRect r1 = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        c1x - bodyWidth / 2,
        c1open,
        c1x + bodyWidth / 2,
        c1close,
      ),
      const Radius.circular(3),
    );
    canvas.drawRRect(r1, bearPaint);
    canvas.drawLine(
      Offset(c1x, h * 0.24),
      Offset(c1x, c1open),
      wickPaint,
    );
    canvas.drawLine(
      Offset(c1x, c1close),
      Offset(c1x, h * 0.78),
      wickPaint,
    );

    // Candle 2: small middle
    final double c2x = gap * 2;
    final double c2open = h * 0.58;
    final double c2close = h * 0.62;
    final RRect r2 = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        c2x - bodyWidth / 3,
        c2open,
        c2x + bodyWidth / 3,
        c2close,
      ),
      const Radius.circular(2),
    );
    final Paint midPaint = Paint()
      ..color = Colors.grey.shade500
      ..style = PaintingStyle.fill;
    canvas.drawRRect(r2, midPaint);
    canvas.drawLine(
      Offset(c2x, h * 0.54),
      Offset(c2x, c2open),
      wickPaint,
    );
    canvas.drawLine(
      Offset(c2x, c2close),
      Offset(c2x, h * 0.70),
      wickPaint,
    );

    // Candle 3: bullish
    final double c3x = gap * 3;
    final double c3open = h * 0.65;
    final double c3close = h * 0.35;
    final RRect r3 = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        c3x - bodyWidth / 2,
        c3close,
        c3x + bodyWidth / 2,
        c3open,
      ),
      const Radius.circular(3),
    );
    canvas.drawRRect(r3, bullPaint);
    canvas.drawLine(
      Offset(c3x, h * 0.30),
      Offset(c3x, c3close),
      wickPaint,
    );
    canvas.drawLine(
      Offset(c3x, c3open),
      Offset(c3x, h * 0.76),
      wickPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _MorningStarIconPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
  }
}

/// Classic Morning Star illustration

class _ClassicMorningStarPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _ClassicMorningStarPainter({
    required this.bullColor,
    required this.bearColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;
    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    final Paint wickPaint = Paint()
      ..color = Colors.grey.shade600
      ..strokeWidth = 1.6;

    final double gap = w / 4;
    final double bodyWidth = gap * 0.7;

    // Candle 1: strong bearish
    final double c1x = gap * 0.9;
    final double c1open = h * 0.18;
    final double c1close = h * 0.74;
    final RRect r1 = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        c1x - bodyWidth / 2,
        c1open,
        c1x + bodyWidth / 2,
        c1close,
      ),
      const Radius.circular(3),
    );
    canvas.drawRRect(r1, bearPaint);
    canvas.drawLine(
      Offset(c1x, h * 0.12),
      Offset(c1x, c1open),
      wickPaint,
    );
    canvas.drawLine(
      Offset(c1x, c1close),
      Offset(c1x, h * 0.80),
      wickPaint,
    );

    // Candle 2: small body (indecision)
    final double c2x = gap * 2;
    final double c2open = h * 0.68;
    final double c2close = h * 0.64;
    final RRect r2 = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        c2x - bodyWidth / 3,
        c2close,
        c2x + bodyWidth / 3,
        c2open,
      ),
      const Radius.circular(2),
    );
    final Paint midPaint = Paint()
      ..color = Colors.grey.shade500
      ..style = PaintingStyle.fill;
    canvas.drawRRect(r2, midPaint);
    canvas.drawLine(
      Offset(c2x, h * 0.60),
      Offset(c2x, c2close),
      wickPaint,
    );
    canvas.drawLine(
      Offset(c2x, c2open),
      Offset(c2x, h * 0.76),
      wickPaint,
    );

    // Candle 3: strong bullish
    final double c3x = gap * 3.1;
    final double c3open = h * 0.70;
    final double c3close = h * 0.32;
    final RRect r3 = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        c3x - bodyWidth / 2,
        c3close,
        c3x + bodyWidth / 2,
        c3open,
      ),
      const Radius.circular(3),
    );
    canvas.drawRRect(r3, bullPaint);
    canvas.drawLine(
      Offset(c3x, h * 0.26),
      Offset(c3x, c3close),
      wickPaint,
    );
    canvas.drawLine(
      Offset(c3x, c3open),
      Offset(c3x, h * 0.80),
      wickPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _ClassicMorningStarPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
  }
}

/// Deeper pullback Morning Star illustration

class _DeeperMorningStarPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _DeeperMorningStarPainter({
    required this.bullColor,
    required this.bearColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;
    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    final Paint wickPaint = Paint()
      ..color = Colors.grey.shade600
      ..strokeWidth = 1.6;

    final double gap = w / 4;
    final double bodyWidth = gap * 0.7;

    // Candle 1: long bearish into a lower area
    final double c1x = gap * 0.9;
    final double c1open = h * 0.22;
    final double c1close = h * 0.80;
    final RRect r1 = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        c1x - bodyWidth / 2,
        c1open,
        c1x + bodyWidth / 2,
        c1close,
      ),
      const Radius.circular(3),
    );
    canvas.drawRRect(r1, bearPaint);
    canvas.drawLine(
      Offset(c1x, h * 0.16),
      Offset(c1x, c1open),
      wickPaint,
    );
    canvas.drawLine(
      Offset(c1x, c1close),
      Offset(c1x, h * 0.86),
      wickPaint,
    );

    // Candle 2: small candle slightly lower
    final double c2x = gap * 2;
    final double c2open = h * 0.82;
    final double c2close = h * 0.78;
    final RRect r2 = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        c2x - bodyWidth / 3,
        c2close,
        c2x + bodyWidth / 3,
        c2open,
      ),
      const Radius.circular(2),
    );
    final Paint midPaint = Paint()
      ..color = Colors.grey.shade500
      ..style = PaintingStyle.fill;
    canvas.drawRRect(r2, midPaint);
    canvas.drawLine(
      Offset(c2x, h * 0.74),
      Offset(c2x, c2close),
      wickPaint,
    );
    canvas.drawLine(
      Offset(c2x, c2open),
      Offset(c2x, h * 0.88),
      wickPaint,
    );

    // Candle 3: strong bullish reclaim
    final double c3x = gap * 3.1;
    final double c3open = h * 0.82;
    final double c3close = h * 0.38;
    final RRect r3 = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        c3x - bodyWidth / 2,
        c3close,
        c3x + bodyWidth / 2,
        c3open,
      ),
      const Radius.circular(3),
    );
    canvas.drawRRect(r3, bullPaint);
    canvas.drawLine(
      Offset(c3x, h * 0.32),
      Offset(c3x, c3close),
      wickPaint,
    );
    canvas.drawLine(
      Offset(c3x, c3open),
      Offset(c3x, h * 0.88),
      wickPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _DeeperMorningStarPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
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

/// Context chart painter: down move into Morning Star then bounce

class _MorningStarContextChartPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _MorningStarContextChartPainter({
    required this.bullColor,
    required this.bearColor,
  });

  static const List<_ContextCandle> _candles = [
    // Left side: down move
    _ContextCandle(isBull: false, open: 0.30, close: 0.42, high: 0.26, low: 0.46),
    _ContextCandle(isBull: false, open: 0.42, close: 0.52, high: 0.38, low: 0.56),
    _ContextCandle(isBull: true,  open: 0.52, close: 0.48, high: 0.46, low: 0.58),
    _ContextCandle(isBull: false, open: 0.48, close: 0.60, high: 0.44, low: 0.64),
    _ContextCandle(isBull: false, open: 0.60, close: 0.72, high: 0.56, low: 0.78),

    // Candle 5: strong bearish leg into potential demand
    _ContextCandle(isBull: false, open: 0.58, close: 0.80, high: 0.54, low: 0.86),

    // Candle 6: small middle candle (indecision)
    _ContextCandle(isBull: true,  open: 0.82, close: 0.78, high: 0.76, low: 0.86),

    // Candle 7: strong bullish reversal candle
    _ContextCandle(isBull: true,  open: 0.84, close: 0.52, high: 0.48, low: 0.88),

    // Right side: bounce and follow-through
    _ContextCandle(isBull: true,  open: 0.54, close: 0.46, high: 0.44, low: 0.60),
    _ContextCandle(isBull: true,  open: 0.46, close: 0.40, high: 0.38, low: 0.52),
    _ContextCandle(isBull: false, open: 0.40, close: 0.44, high: 0.36, low: 0.48),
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
      ..strokeWidth = 1.2;

    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    final Paint bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;

    const int firstIndex = 5;
    const int midIndex = 6;
    const int thirdIndex = 7;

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

    // Highlight rectangle around the three Morning Star candles
    final double leftX = (firstIndex + 0.5) * gap - bodyWidth;
    final double rightX = (thirdIndex + 0.5) * gap + bodyWidth;
    final double top = h * 0.40;
    final double bottom = h * 0.90;

    final Paint highlightPaint = Paint()
      ..color = bullColor.withOpacity(0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawRect(
      Rect.fromLTRB(leftX, top, rightX, bottom),
      highlightPaint,
    );

    // Arrow and label (label text in white for visibility)
    final double midX = (leftX + rightX) / 2;
    final Offset arrowStart = Offset(midX, top - h * 0.03);
    final Offset arrowEnd =
    Offset(midX + bodyWidth * 2.4, top - h * 0.18);

    final Paint arrowPaint = Paint()
      ..color = bullColor
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    canvas.drawLine(arrowStart, arrowEnd, arrowPaint);

    final double headSize = 6;
    final Path head = Path()
      ..moveTo(arrowEnd.dx, arrowEnd.dy)
      ..lineTo(arrowEnd.dx - headSize, arrowEnd.dy + headSize)
      ..lineTo(arrowEnd.dx + headSize, arrowEnd.dy + headSize)
      ..close();
    final Paint headFill = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(head, headFill);

    final textSpan = const TextSpan(
      text: 'Morning Star at support\npossible bullish shift',
      style: TextStyle(
        fontSize: 10,
        color: Colors.white,
      ),
    );
    final TextPainter textPainter = TextPainter(
      text: textSpan,
      textAlign: TextAlign.left,
      textDirection: TextDirection.ltr,
    );
    textPainter.layout(
      minWidth: 0,
      maxWidth: size.width * 0.6,
    );
    final Offset labelOffset = Offset(
      arrowEnd.dx - 4,
      arrowEnd.dy - 2,
    );
    textPainter.paint(canvas, labelOffset);
  }

  @override
  bool shouldRepaint(covariant _MorningStarContextChartPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.bearColor != bearColor;
  }
}

/// Small helper widgets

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
