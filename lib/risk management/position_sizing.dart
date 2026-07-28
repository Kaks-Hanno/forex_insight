import 'package:flutter/material.dart';
import '../quiz/position_sizing_quiz.dart'; // keep your quiz import

class PositionSizingPage extends StatelessWidget {
  const PositionSizingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primary = Colors.greenAccent;

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: const Text(
          'Position Sizing',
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
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                elevation: 0,
              ),
              onPressed: () {
  Navigator.of(context).push(
    PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const PositionSizingQuizPage(),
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
                _PositionSizingHeaderCard(primary: primary),

                const SizedBox(height: 16),

                const _SectionTitle('1. What is position sizing'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'Position sizing is how you decide the lot size or volume to use on a trade based on your account size, '
                      'risk percent and stop loss distance.\n\n'
                      'The goal is simple: control how much you can lose on one trade so that a single loss does not damage '
                      'your account or emotions.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. Why it matters'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Keeps risk per trade consistent instead of random.',
                    'Stops one bad trade from wiping many previous wins.',
                    'Helps your strategy play out over many trades without blowing the account.',
                    'Reduces emotional swings since you already know the worst case for each trade.',
                  ],
                ),

                const SizedBox(height: 18),

                const _SectionTitle('Visual example'),
                const SizedBox(height: 8),
                Text(
                  'The bar below shows an account of 1000 with different risk slices. '
                      'Notice how risking 1 percent is small and controlled, while 10 percent is aggressive and dangerous.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                const _RiskIllustrationCard(),

                const SizedBox(height: 20),

                const _SectionTitle('3. Typical risk per trade'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Many swing traders risk between 0.5 percent and 2 percent per trade.',
                    'Very aggressive risk like 5 percent to 10 percent per trade can grow accounts fast but can also destroy them fast.',
                    'Your risk should match your experience, strategy and emotional control.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('4. Basic formula idea'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'Lot size is usually calculated from three things:\n'
                      '- Account size (for example 1000)\n'
                      '- Risk percent per trade (for example 1 percent)\n'
                      '- Stop loss distance in pips or points\n\n'
                      'From these, you work backwards to find how big your position can be so that if the stop is hit, '
                      'you only lose your planned percentage.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('5. Common mistakes'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Using random lot sizes based on feeling instead of a clear rule.',
                    'Increasing position size a lot after a losing streak to try to win back quickly.',
                    'Ignoring the stop loss distance when picking position size.',
                    'Risking much higher percent just because a setup looks perfect.',
                  ],
                ),

                const SizedBox(height: 20),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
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
                        Icons.shield_outlined,
                        size: 18,
                        color: primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Think of position sizing as a shield for your account. '
                              'Your edge comes from good setups plus consistent risk, not from guessing big lot sizes.',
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

/// Header card: small visual and summary

class _PositionSizingHeaderCard extends StatelessWidget {
  final Color primary;

  const _PositionSizingHeaderCard({required this.primary});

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
              painter: _RiskMiniGaugePainter(
                mainColor: primary,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Control risk with position size',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Instead of guessing lot size, you decide in advance how much you can lose if the trade fails, '
                      'and size your position around that.',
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

/// Simple mini gauge style illustration (no dart:math trig)

class _RiskMiniGaugePainter extends CustomPainter {
  final Color mainColor;

  _RiskMiniGaugePainter({required this.mainColor});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final center = Offset(w / 2, h / 2 + 6);
    final radius = w * 0.36;

    final backgroundPaint = Paint()
      ..color = Colors.white.withOpacity(0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6;

    // Simple arc-like shape using two lines instead of real arc to avoid trig
    canvas.drawLine(
      Offset(center.dx - radius, center.dy),
      Offset(center.dx, center.dy - radius * 0.8),
      backgroundPaint,
    );
    canvas.drawLine(
      Offset(center.dx, center.dy - radius * 0.8),
      Offset(center.dx + radius, center.dy),
      backgroundPaint,
    );

    final lowRiskPaint = Paint()
      ..color = mainColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6;

    // Left part = low risk
    canvas.drawLine(
      Offset(center.dx - radius, center.dy),
      Offset(center.dx - radius * 0.15, center.dy - radius * 0.55),
      lowRiskPaint,
    );

    // Pointer
    final pointerPaint = Paint()
      ..color = mainColor
      ..strokeWidth = 2.5;

    canvas.drawLine(
      center,
      Offset(center.dx - radius * 0.35, center.dy - radius * 0.35),
      pointerPaint,
    );

    final pointerDot = Paint()
      ..color = mainColor
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, 3, pointerDot);
  }

  @override
  bool shouldRepaint(covariant _RiskMiniGaugePainter oldDelegate) {
    return oldDelegate.mainColor != mainColor;
  }
}

/// Card that shows an account bar with different risk slices

class _RiskIllustrationCard extends StatelessWidget {
  const _RiskIllustrationCard();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: 120,
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: isDark
            ? Colors.white.withOpacity(0.04)
            : Colors.white.withOpacity(0.98),
        border: Border.all(
          color: isDark
              ? Colors.white.withOpacity(0.06)
              : Colors.black.withOpacity(0.06),
        ),
      ),
      child: CustomPaint(
        painter: _RiskBarPainter(),
      ),
    );
  }
}

class _RiskBarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final barHeight = 22.0;
    final barTop = h * 0.3;
    final barLeft = w * 0.05;
    final barRight = w * 0.95;

    final bgPaint = Paint()
      ..color = const Color(0xFF1F2933)
      ..style = PaintingStyle.fill;

    final rect = RRect.fromRectAndRadius(
      Rect.fromLTRB(barLeft, barTop, barRight, barTop + barHeight),
      const Radius.circular(12),
    );
    canvas.drawRRect(rect, bgPaint);

    final totalWidth = barRight - barLeft;

    final safePaint = Paint()..color = Colors.greenAccent;
    final mediumPaint = Paint()..color = const Color(0xFFFBBF24);
    final dangerPaint = Paint()..color = const Color(0xFFEF4444);

    final safeRect = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        barLeft,
        barTop,
        barLeft + totalWidth * 0.02,
        barTop + barHeight,
      ),
      const Radius.circular(12),
    );
    canvas.drawRRect(safeRect, safePaint);

    final mediumRect = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        barLeft + totalWidth * 0.02,
        barTop,
        barLeft + totalWidth * 0.05,
        barTop + barHeight,
      ),
      const Radius.circular(12),
    );
    canvas.drawRRect(mediumRect, mediumPaint);

    final dangerRect = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        barLeft + totalWidth * 0.05,
        barTop,
        barLeft + totalWidth * 0.15,
        barTop + barHeight,
      ),
      const Radius.circular(12),
    );
    canvas.drawRRect(dangerRect, dangerPaint);

    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
    );

    void drawLabel(String text, Offset offset) {
      textPainter.text = TextSpan(
        text: text,
        style: const TextStyle(
          fontSize: 10,
          color: Colors.white,
        ),
      );
      textPainter.layout();
      textPainter.paint(canvas, offset);
    }

    drawLabel(
      '1 percent risk (conservative)',
      Offset(barLeft, barTop + barHeight + 8),
    );
    drawLabel(
      '2 to 5 percent risk (aggressive)',
      Offset(barLeft, barTop + barHeight + 24),
    );
    drawLabel(
      '10 percent risk (danger to account)',
      Offset(barLeft, barTop + barHeight + 40),
    );
  }

  @override
  bool shouldRepaint(covariant _RiskBarPainter oldDelegate) => false;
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
    final theme = Theme.of(context);
    return Text(
      text,
      style: theme.textTheme.bodyMedium?.copyWith(
        height: 1.4,
        color: Colors.white,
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
                  color: Colors.white,
                ),
              ),
              Expanded(
                child: Text(
                  b,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    height: 1.4,
                    color: Colors.white,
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
