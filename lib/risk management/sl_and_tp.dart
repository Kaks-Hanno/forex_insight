import 'package:flutter/material.dart';
import '../quiz/sl_and_tp_quiz.dart'; // Import the quiz page

class SLAndTPPage extends StatelessWidget {
  const SLAndTPPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primary = Colors.greenAccent;

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          'Stop Loss & Take Profit',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.greenAccent,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
             onPressed: () {
  Navigator.of(context).push(
    PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const SLAndTPQuizPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final tween = Tween<Offset>(
          begin: const Offset(1.0, 0.0), // start from right
          end: Offset.zero,
        );
        final curvedAnimation =
            CurvedAnimation(parent: animation, curve: Curves.easeInOut);
        return SlideTransition(
          position: tween.animate(curvedAnimation),
          child: child,
        );
      },
    ),
  );
},

              child: const Text(
                'Attempt Quiz',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SLTPHeaderCard(primary: primary),

              const SizedBox(height: 16),

              const _SectionTitle('1. What is a Stop Loss (SL)?'),
              const SizedBox(height: 8),
              const _TextBlock(
                'A stop loss is a pre-set price where you are willing to close a losing trade.\n\n'
                    'It protects your capital when the market moves against you. Instead of holding and hoping, '
                    'the trade exits automatically once price hits that level.',
              ),

              const SizedBox(height: 16),

              const _SectionTitle('2. What is a Take Profit (TP)?'),
              const SizedBox(height: 8),
              const _TextBlock(
                'A take profit is a pre-set price where you close the trade in profit.\n\n'
                    'It helps you lock in gains without being greedy. When price reaches your target, '
                    'the trade closes automatically and you secure that profit.',
              ),

              const SizedBox(height: 16),

              const _SectionTitle('3. Basic example'),
              const SizedBox(height: 8),
              const _TextBlock(
                'Imagine you buy at 1.2000 with a stop loss at 1.1970 and a take profit at 1.2060.\n\n'
                    'You are risking 30 pips to potentially make 60 pips. That is a 1 to 2 risk to reward setup. '
                    'If you repeat good setups like this with discipline, one win can pay for two small losses.',
              ),

              const SizedBox(height: 20),

              const _SectionTitle('Visual example on a mini chart'),
              const SizedBox(height: 8),
              Text(
                'Below is a simple chart with many candles. The entry, stop loss and take profit '
                    'levels are marked clearly on the side so labels do not sit on top of the candles.',
                style: theme.textTheme.bodySmall?.copyWith(
                  height: 1.4,
                  color: theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                ),
              ),
              const SizedBox(height: 10),
              const _SLTPContextChartCard(),

              const SizedBox(height: 20),

              const _SectionTitle('4. Why SL and TP matter'),
              const SizedBox(height: 8),
              const _BulletList(
                bullets: [
                  'They remove a lot of emotional decisions in the middle of a trade.',
                  'You define risk in advance instead of reacting in panic.',
                  'You can build a clear risk to reward plan for each setup.',
                  'They make it easier to manage many trades with a consistent process.',
                ],
              ),

              const SizedBox(height: 16),

              const _SectionTitle('5. Common mistakes to avoid'),
              const SizedBox(height: 8),
              const _BulletList(
                bullets: [
                  'Moving your stop loss further away when price starts going against you.',
                  'Closing trades early in fear before price reaches your take profit.',
                  'Setting stop loss directly on obvious liquidity levels that get hunted easily.',
                  'Using random pip distances instead of linking SL and TP to structure.',
                ],
              ),

              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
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
                      Icons.shield_moon_outlined,
                      size: 18,
                      color: primary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Your stop loss is your protection, not an enemy. A clean small loss is better '
                            'than holding a bad trade that grows into account damage.',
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
                    color: theme.textTheme.bodySmall?.color?.withOpacity(0.75),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Header card with mini SL/TP visual

class _SLTPHeaderCard extends StatelessWidget {
  final Color primary;

  const _SLTPHeaderCard({required this.primary});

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
              painter: _SLTPMiniPainter(
                bullColor: Colors.greenAccent,
                slColor: Colors.redAccent,
                tpColor: Colors.blueAccent,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Define your risk and lock in profits',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Stop loss and take profit levels turn a random trade into a planned setup. '
                      'You know what you risk and what you aim to gain before you click buy or sell.',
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

class _SLTPMiniPainter extends CustomPainter {
  final Color bullColor;
  final Color slColor;
  final Color tpColor;

  _SLTPMiniPainter({
    required this.bullColor,
    required this.slColor,
    required this.tpColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint axisPaint = Paint()
      ..color = Colors.grey.shade500
      ..strokeWidth = 1;

    final double left = w * 0.18;
    final double right = w * 0.94;
    final double bottom = h * 0.84;

    canvas.drawLine(
      Offset(left, bottom),
      Offset(right, bottom),
      axisPaint,
    );

    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;

    final int candles = 6;
    final double gap = (right - left) / candles;
    final double bodyWidth = gap * 0.55;

    for (int i = 0; i < candles; i++) {
      final double centerX = left + (i + 0.5) * gap;
      final double topY = h * (0.80 - 0.08 * i);
      final double bottomY = bottom;

      final RRect body = RRect.fromRectAndRadius(
        Rect.fromLTRB(
          centerX - bodyWidth / 2,
          topY,
          centerX + bodyWidth / 2,
          bottomY,
        ),
        const Radius.circular(3),
      );
      canvas.drawRRect(body, bullPaint);
    }

    final double slY = h * 0.78;
    final double entryY = h * 0.64;
    final double tpY = h * 0.46;

    final Paint slPaint = Paint()
      ..color = slColor
      ..strokeWidth = 1.2;
    final Paint tpPaint = Paint()
      ..color = tpColor
      ..strokeWidth = 1.2;
    final Paint entryPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 1.2;

    canvas.drawLine(Offset(left, slY), Offset(right, slY), slPaint);
    canvas.drawLine(Offset(left, entryY), Offset(right, entryY), entryPaint);
    canvas.drawLine(Offset(left, tpY), Offset(right, tpY), tpPaint);
  }

  @override
  bool shouldRepaint(covariant _SLTPMiniPainter oldDelegate) {
    return oldDelegate.bullColor != bullColor ||
        oldDelegate.slColor != slColor ||
        oldDelegate.tpColor != tpColor;
  }
}

/// Big context chart with many candles and SL / Entry / TP

class _SLTPContextChartCard extends StatelessWidget {
  const _SLTPContextChartCard();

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
        painter: _SLTPContextChartPainter(
          bullColor: Colors.greenAccent,
          bearColor: Colors.redAccent,
        ),
      ),
    );
  }
}

class _SLTPContextChartPainter extends CustomPainter {
  final Color bullColor;
  final Color bearColor;

  _SLTPContextChartPainter({
    required this.bullColor,
    required this.bearColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final int count = 24; // many candles
    final double leftArea = w * 0.25; // left side kept free for labels
    final double gap = (w - leftArea) / count;
    final double bodyWidth = gap * 0.55;

    final Paint wickPaint = Paint()
      ..color = Colors.grey.shade600
      ..strokeWidth = 1.0;

    final Paint bullPaint = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;

    final Paint bearPaint = Paint()
      ..color = bearColor
      ..style = PaintingStyle.fill;

    final double midBase = 0.72;
    final double trendSlope = -0.015;

    for (int i = 0; i < count; i++) {
      final double centerX = leftArea + (i + 0.5) * gap;

      final bool isBull = i % 4 != 1; // mostly bullish
      final double base = midBase + trendSlope * i;
      final double range = 0.10 + 0.04 * ((i % 5) / 4.0);

      double openY, closeY;
      if (isBull) {
        closeY = h * (base - range * 0.6);
        openY = h * (base + range * 0.4);
      } else {
        openY = h * (base - range * 0.4);
        closeY = h * (base + range * 0.4);
      }

      final double highY = openY < closeY ? openY - h * 0.03 : closeY - h * 0.03;
      final double lowY = openY < closeY ? closeY + h * 0.03 : openY + h * 0.03;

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

    final double slY = h * 0.78;
    final double entryY = h * 0.64;
    final double tpY = h * 0.46;

    final Paint slPaint = Paint()
      ..color = bearColor
      ..strokeWidth = 1.3;
    final Paint entryPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 1.1;
    final Paint tpPaint = Paint()
      ..color = Colors.blueAccent
      ..strokeWidth = 1.3;

    canvas.drawLine(
      Offset(leftArea, slY),
      Offset(w, slY),
      slPaint,
    );
    canvas.drawLine(
      Offset(leftArea, entryY),
      Offset(w, entryY),
      entryPaint,
    );
    canvas.drawLine(
      Offset(leftArea, tpY),
      Offset(w, tpY),
      tpPaint,
    );

    final TextPainter slText = TextPainter(
      text: const TextSpan(
        text: 'SL',
        style: TextStyle(
          fontSize: 11,
          color: Colors.white,
        ),
      ),
      textAlign: TextAlign.left,
      textDirection: TextDirection.ltr,
    )..layout();

    final TextPainter entryText = TextPainter(
      text: const TextSpan(
        text: 'Entry',
        style: TextStyle(
          fontSize: 11,
          color: Colors.white,
        ),
      ),
      textAlign: TextAlign.left,
      textDirection: TextDirection.ltr,
    )..layout();

    final TextPainter tpText = TextPainter(
      text: const TextSpan(
        text: 'TP',
        style: TextStyle(
          fontSize: 11,
          color: Colors.white,
        ),
      ),
      textAlign: TextAlign.left,
      textDirection: TextDirection.ltr,
    )..layout();

    const double labelX = 4;

    slText.paint(
      canvas,
      Offset(labelX, slY - slText.height / 2),
    );
    entryText.paint(
      canvas,
      Offset(labelX, entryY - entryText.height / 2),
    );
    tpText.paint(
      canvas,
      Offset(labelX, tpY - tpText.height / 2),
    );

    final Offset arrowStart = Offset(leftArea + (w - leftArea) * 0.35, entryY);
    final Offset arrowEnd = Offset(leftArea + (w - leftArea) * 0.80, tpY);

    final Paint arrowPaint = Paint()
      ..color = bullColor
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    canvas.drawLine(arrowStart, arrowEnd, arrowPaint);

    final Path head = Path()
      ..moveTo(arrowEnd.dx, arrowEnd.dy)
      ..lineTo(arrowEnd.dx - 5, arrowEnd.dy + 7)
      ..lineTo(arrowEnd.dx + 5, arrowEnd.dy + 3)
      ..close();
    final Paint headFill = Paint()
      ..color = bullColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(head, headFill);
  }

  @override
  bool shouldRepaint(covariant _SLTPContextChartPainter oldDelegate) {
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
