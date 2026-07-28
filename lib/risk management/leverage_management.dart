import 'package:flutter/material.dart';
import '../quiz/leverage_management_quiz.dart'; // Import the quiz page

class LeverageManagementPage extends StatelessWidget {
  const LeverageManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          'Leverage Management',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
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
          const LeverageManagementQuizPage(),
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
              _LeverageHeaderCard(),

              const SizedBox(height: 16),

              const _SectionTitle('1. What is leverage'),
              const SizedBox(height: 8),
              const _TextBlock(
                'Leverage lets you control a bigger position size with a smaller '
                    'account balance. For example, with 1:100 leverage, a 100 dollar '
                    'account can control a position worth 10,000 dollars.\n\n'
                    'Leverage itself is not good or bad. It is a tool. The danger '
                    'comes when you combine high leverage with poor risk management.',
              ),

              const SizedBox(height: 16),

              const _SectionTitle('2. How leverage magnifies risk'),
              const SizedBox(height: 8),
              const _BulletList(
                bullets: [
                  'Small price moves become large percentage changes on your account.',
                  'A move of 1 percent on price can be 10 percent, 20 percent or more on equity if the position is too big.',
                  'The higher the leverage and lot size, the less room you have before a margin call.',
                  'Using leverage without a planned stop loss is the fastest way to blow accounts.',
                ],
              ),

              const SizedBox(height: 20),

              const _SectionTitle('Example: same setup, different leverage'),
              const SizedBox(height: 8),
              Text(
                'Below is a simple example of how the same 1 percent move on price '
                    'can hit your account differently depending on how aggressive your '
                    'position size and leverage are.',
                style: theme.textTheme.bodySmall?.copyWith(
                  height: 1.4,
                  color: theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                ),
              ),
              const SizedBox(height: 10),
              const _LeverageComparisonCard(),

              const SizedBox(height: 20),

              const _SectionTitle('3. Simple leverage rules'),
              const SizedBox(height: 8),
              const _BulletList(
                bullets: [
                  'Decide your risk in money or account percent first, before thinking of leverage.',
                  'Link lot size to your stop loss distance so that a full loss is still inside your risk plan.',
                  'Use lower effective leverage when you are still learning or trading a new setup.',
                  'Keep your account alive first. Growth comes from survival and consistency.',
                ],
              ),

              const SizedBox(height: 16),

              const _SectionTitle('4. Common mistakes to avoid'),
              const SizedBox(height: 8),
              const _BulletList(
                bullets: [
                  'Increasing leverage after a loss to try to recover fast.',
                  'Opening trades just because high leverage is available on the broker.',
                  'Ignoring higher timeframe volatility when choosing position size.',
                  'Risking random amounts instead of a fixed, planned percentage per trade.',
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
                    const Icon(
                      Icons.shield_moon_outlined,
                      size: 18,
                      color: Colors.greenAccent,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Professional traders think in risk per trade, not in leverage only. '
                            'Your edge comes from combining clear setups with controlled position '
                            'size, not from maxing out the leverage slider.',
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
                  'When you are done reading, tap the Attempt Quiz button in the top right.',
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

/// header card with quick summary

class _LeverageHeaderCard extends StatelessWidget {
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
                  : const Color(0xFF22C55E).withOpacity(0.08),
            ),
            child: const _LeverageGaugeMini(),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Control risk before leverage',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Leverage can speed up growth or speed up losses. The goal is to '
                      'keep risk small and controlled so that your edge has time to play out.',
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

/// very simple mini gauge style visual, no math library needed

class _LeverageGaugeMini extends StatelessWidget {
  const _LeverageGaugeMini();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _LeverageGaugePainter(),
    );
  }
}

class _LeverageGaugePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final Offset center = Offset(w / 2, h / 2 + 4);
    final double radius = w * 0.36;

    final Paint basePaint = Paint()
      ..color = Colors.grey.shade700.withOpacity(0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    final Paint safePaint = Paint()
      ..color = const Color(0xFF22C55E)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    final Paint dangerPaint = Paint()
      ..color = const Color(0xFFEF4444)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    // Base arc (semi circle)
    final Rect arcRect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawArc(
      arcRect,
      3.14, // left
      3.14, // to right
      false,
      basePaint,
    );

    // Safe zone arc (left part)
    canvas.drawArc(
      arcRect,
      3.14,
      3.14 * 0.45,
      false,
      safePaint,
    );

    // Danger zone arc (right part)
    canvas.drawArc(
      arcRect,
      3.14 * 1.2,
      3.14 * 0.6,
      false,
      dangerPaint,
    );

    // Simple pointer line in the middle zone
    final Paint pointerPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2;

    final Offset pointerEnd = Offset(center.dx, center.dy - radius);
    canvas.drawLine(center, pointerEnd, pointerPaint);

    // Center circle
    final Paint centerPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, 3, centerPaint);
  }

  @override
  bool shouldRepaint(covariant _LeverageGaugePainter oldDelegate) {
    return false;
  }
}

/// comparison card

class _LeverageComparisonCard extends StatelessWidget {
  const _LeverageComparisonCard();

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
            : Colors.white.withOpacity(0.98),
        border: Border.all(
          color: isDark
              ? Colors.white.withOpacity(0.06)
              : Colors.black.withOpacity(0.06),
          width: 0.9,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Account size: 100 dollars\nPrice move: 1 percent',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Divider(height: 1),
          const SizedBox(height: 10),
          Row(
            children: const [
              Expanded(
                child: _LeverageColumn(
                  title: 'Low use',
                  leverage: '1:1',
                  result: 'About 1 dollar move\nLow stress',
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: _LeverageColumn(
                  title: 'Moderate',
                  leverage: '1:10',
                  result: 'Around 10 dollars move\nManageable if planned',
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: _LeverageColumn(
                  title: 'Aggressive',
                  leverage: '1:50+',
                  result: '50+ dollars move\nFew trades can destroy equity',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LeverageColumn extends StatelessWidget {
  final String title;
  final String leverage;
  final String result;

  const _LeverageColumn({
    required this.title,
    required this.leverage,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          leverage,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: Colors.greenAccent,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          result,
          style: theme.textTheme.bodySmall?.copyWith(
            height: 1.4,
          ),
        ),
      ],
    );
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
