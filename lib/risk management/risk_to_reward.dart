import 'package:flutter/material.dart';
import '../quiz/risk_to_reward_quiz.dart'; // Import the quiz page

class RiskToRewardPage extends StatelessWidget {
  const RiskToRewardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = true; // this screen is always dark themed
    final primary = Colors.greenAccent;

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          'Risk to Reward',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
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
  Navigator.of(context).push(
    PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const RiskToRewardQuizPage(),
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
              _HeaderCard(primary: primary),

              const SizedBox(height: 16),

              const _SectionTitle('1. What is risk to reward'),
              const SizedBox(height: 8),
              const _TextBlock(
                'Risk to reward (R:R) tells you how much you are risking '
                    'compared to how much you can potentially make from a trade.\n\n'
                    'Example: if you risk 10 dollars to make 30 dollars, your ratio is 1:3. '
                    'This means for every 1 unit of loss, you are aiming for 3 units of profit.',
              ),

              const SizedBox(height: 16),

              const _SectionTitle('2. Why it matters'),
              const SizedBox(height: 8),
              const _BulletList(
                bullets: [
                  'You can be wrong many times and still be profitable if your winners are larger than your losers.',
                  'It forces you to think about where your stop loss and take profit should be before entering.',
                  'It protects your account from death by many small bad trades with huge stops and tiny targets.',
                  'It helps you build a rule based system instead of entering randomly.',
                ],
              ),

              const SizedBox(height: 20),

              const _SectionTitle('Visual example'),
              const SizedBox(height: 8),
              Text(
                'Below is a simple bar showing 1R risk versus different reward targets. '
                    'You can quickly see how much more upside you are aiming for compared to your downside.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: Colors.white.withOpacity(0.8),
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 12),
              const _RiskRewardIllustration(),

              const SizedBox(height: 20),

              const _SectionTitle('3. Common risk to reward setups'),
              const SizedBox(height: 8),
              const _BulletList(
                bullets: [
                  '1:1   You risk 10 to make 10. Needs high win rate to make sense.',
                  '1:2   You risk 10 to make 20. Many swing traders use this as a minimum.',
                  '1:3   You risk 10 to make 30. You can be wrong more often and still grow.',
                  '1:4+  Used when the setup is very clean with strong confluence and clear targets.',
                ],
              ),

              const SizedBox(height: 16),

              const _SectionTitle('4. Simple number example'),
              const SizedBox(height: 8),
              const _TextBlock(
                'Imagine you risk 20 dollars per trade with a 1:3 ratio.\n\n'
                    'If you lose 3 trades in a row you are down 60.\n'
                    'If the next trade is a clean winner, you make 60.\n\n'
                    'You lost three times and won once, but you are back to break even. '
                    'With a higher win rate or better management you can be profitable.',
              ),

              const SizedBox(height: 16),

              const _SectionTitle('5. Checklist before entering a trade'),
              const SizedBox(height: 8),
              const _BulletList(
                bullets: [
                  'Is my stop loss in a logical place, not just a random distance.',
                  'Is my target realistic based on structure, not only greed.',
                  'Is my risk to reward at least 1:2 or whatever minimum rule I follow.',
                  'Does this trade still make sense if I lose it and move to the next opportunity.',
                ],
              ),

              const SizedBox(height: 16),

              const _SectionTitle('6. Mistakes to avoid'),
              const SizedBox(height: 8),
              const _BulletList(
                bullets: [
                  'Entering trades where you risk a lot of pips but aim for tiny rewards.',
                  'Moving the stop loss further away but not adjusting the target.',
                  'Taking random profits early and breaking the planned ratio every time.',
                  'Only focusing on reward and forgetting that risk comes first.',
                ],
              ),

              const SizedBox(height: 24),

              Center(
                child: Text(
                  'When you are ready, tap the Attempt Quiz button in the top right.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white.withOpacity(0.75),
                    height: 1.4,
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

/// header card

class _HeaderCard extends StatelessWidget {
  final Color primary;

  const _HeaderCard({required this.primary});

  @override
  Widget build(BuildContext context) {
    final isDark = true;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF1E293B),
            Color(0xFF020617),
          ],
        ),
        border: Border.all(
          color: Colors.white12,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.55),
            blurRadius: 20,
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
                  ? Colors.white.withOpacity(0.05)
                  : primary.withOpacity(0.08),
            ),
            child: CustomPaint(
              painter: _RiskBoxPainter(
                riskColor: Colors.redAccent,
                rewardColor: primary,
              ),
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Protect first, then grow',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Risk to reward helps you build trades where the potential upside is worth '
                      'the downside you are accepting.',
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.4,
                    color: Colors.white70,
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

/// simple small visual for header

class _RiskBoxPainter extends CustomPainter {
  final Color riskColor;
  final Color rewardColor;

  _RiskBoxPainter({
    required this.riskColor,
    required this.rewardColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final riskPaint = Paint()
      ..color = riskColor
      ..style = PaintingStyle.fill;
    final rewardPaint = Paint()
      ..color = rewardColor
      ..style = PaintingStyle.fill;

    final double totalWidth = w * 0.70;
    final double riskWidth = totalWidth * 0.25;
    final double rewardWidth = totalWidth * 0.75;

    final double top = h * 0.35;
    final double bottom = h * 0.80;
    final double left = (w - totalWidth) / 2;

    final Rect riskRect = Rect.fromLTRB(left, top, left + riskWidth, bottom);
    final Rect rewardRect = Rect.fromLTRB(
        left + riskWidth + 2, top, left + riskWidth + 2 + rewardWidth, bottom);

    canvas.drawRRect(
      RRect.fromRectAndRadius(riskRect, const Radius.circular(4)),
      riskPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(rewardRect, const Radius.circular(4)),
      rewardPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _RiskBoxPainter oldDelegate) {
    return oldDelegate.riskColor != riskColor ||
        oldDelegate.rewardColor != rewardColor;
  }
}

/// bigger visual card

class _RiskRewardIllustration extends StatelessWidget {
  const _RiskRewardIllustration();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.white.withOpacity(0.02),
        border: Border.all(
          color: Colors.white.withOpacity(0.10),
          width: 0.9,
        ),
      ),
      child: CustomPaint(
        painter: _RiskRewardPainter(
          riskColor: Colors.redAccent,
          rewardColor: Colors.greenAccent,
        ),
      ),
    );
  }
}

class _RiskRewardPainter extends CustomPainter {
  final Color riskColor;
  final Color rewardColor;

  _RiskRewardPainter({
    required this.riskColor,
    required this.rewardColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint axisPaint = Paint()
      ..color = Colors.white.withOpacity(0.25)
      ..strokeWidth = 1.0;

    canvas.drawLine(
      Offset(w * 0.08, h * 0.75),
      Offset(w * 0.92, h * 0.75),
      axisPaint,
    );

    final int bars = 3;
    final double gap = (w * 0.80) / bars;
    final double startX = w * 0.12;
    final double maxHeight = h * 0.45;

    final List<double> rrValues = [1, 2, 3];

    for (int i = 0; i < bars; i++) {
      final double x = startX + i * gap;
      final double riskHeight = maxHeight * 0.4;
      final double rewardHeight = maxHeight * (rrValues[i] / 3.0);

      final double barWidth = gap * 0.20;
      final double riskTop = h * 0.75 - riskHeight;
      final double rewardTop = h * 0.75 - rewardHeight;

      final Rect riskRect = Rect.fromLTRB(
        x - barWidth,
        riskTop,
        x,
        h * 0.75,
      );
      final Rect rewardRect = Rect.fromLTRB(
        x + 2,
        rewardTop,
        x + barWidth + 2,
        h * 0.75,
      );

      canvas.drawRRect(
        RRect.fromRectAndRadius(riskRect, const Radius.circular(3)),
        Paint()..color = riskColor,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(rewardRect, const Radius.circular(3)),
        Paint()..color = rewardColor,
      );

      final TextSpan labelSpan = TextSpan(
        text: '1:${rrValues[i].toInt()}',
        style: const TextStyle(
          fontSize: 10,
          color: Colors.white,
        ),
      );
      final TextPainter labelPainter = TextPainter(
        text: labelSpan,
        textDirection: TextDirection.ltr,
      );
      labelPainter.layout();
      labelPainter.paint(
        canvas,
        Offset(x - labelPainter.width / 2, h * 0.78),
      );
    }

    final TextSpan riskSpan = const TextSpan(
      text: 'Risk (1R)',
      style: TextStyle(
        fontSize: 10,
        color: Colors.white70,
      ),
    );
    final TextPainter riskPainter = TextPainter(
      text: riskSpan,
      textDirection: TextDirection.ltr,
    );
    riskPainter.layout();
    riskPainter.paint(
      canvas,
      Offset(w * 0.08, h * 0.10),
    );

    final TextSpan rewardSpan = const TextSpan(
      text: 'Reward grows as R increases',
      style: TextStyle(
        fontSize: 10,
        color: Colors.white70,
      ),
    );
    final TextPainter rewardPainter = TextPainter(
      text: rewardSpan,
      textDirection: TextDirection.ltr,
    );
    rewardPainter.layout(
      maxWidth: w * 0.60,
    );
    rewardPainter.paint(
      canvas,
      Offset(w * 0.30, h * 0.10),
    );
  }

  @override
  bool shouldRepaint(covariant _RiskRewardPainter oldDelegate) {
    return oldDelegate.riskColor != riskColor ||
        oldDelegate.rewardColor != rewardColor;
  }
}

/// text helpers

class _SectionTitle extends StatelessWidget {
  final String text;

  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
    );
  }
}

class _TextBlock extends StatelessWidget {
  final String text;

  const _TextBlock(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 14,
        height: 1.4,
        color: Colors.white70,
      ),
    );
  }
}

class _BulletList extends StatelessWidget {
  final List<String> bullets;

  const _BulletList({required this.bullets});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: bullets.map((b) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '• ',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
              Expanded(
                child: Text(
                  b,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.4,
                    color: Colors.white70,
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
