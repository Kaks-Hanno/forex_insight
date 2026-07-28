import 'package:flutter/material.dart';
import '../quiz/key_emotions_quiz.dart';
import 'dart:math' as math;


class KeyEmotionsPage extends StatelessWidget {
  const KeyEmotionsPage({super.key});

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
          'Key Emotions',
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
          const KeyEmotionsQuizPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final tween = Tween<Offset>(
          begin: const Offset(1.0, 0.0), // start from right
          end: Offset.zero,
        ).chain(CurveTween(curve: Curves.easeInOut));
        return SlideTransition(
          position: animation.drive(tween),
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
                _KeyEmotionsHeaderCard(primary: primary),

                const SizedBox(height: 16),

                const _SectionTitle('1. Why emotions matter in trading'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'Trading is not just about entries and exits. Every decision on the chart passes through your emotions first.\n\n'
                      'If you do not understand how you react to wins, losses, and uncertainty, you can have a good strategy on paper '
                      'but still destroy your account in live markets.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. Core emotions most traders fight'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Fear: Being scared to enter, scared to hold, or scared to take a planned loss.',
                    'Greed: Trying to squeeze every last pip and ignoring your plan and targets.',
                    'FOMO: Entering late because you "do not want to miss" the move you just watched.',
                    'Revenge: Forcing trades after a loss, trying to get back money instead of following the plan.',
                    'Ego: Refusing to accept you are wrong and moving the stop or adding to a losing position.',
                  ],
                ),

                const SizedBox(height: 18),

                const _SectionTitle('Emotion heat map around a trade'),
                const SizedBox(height: 8),
                Text(
                  'Below is a simple visual showing where emotions usually spike around a single trading idea: before entry, '
                      'during the move, and near exit.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                const _EmotionTimelineCard(),

                const SizedBox(height: 20),

                const _SectionTitle('3. How emotions show up on the chart'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Closing trades early even when your plan says hold.',
                    'Not taking valid setups because the last trade was a loss.',
                    'Adding extra indicators mid-session hoping to feel "safer".',
                    'Jumping between pairs, timeframes or strategies after one or two bad trades.',
                    'Ignoring your stop loss and hoping price will turn around.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('4. Simple tools to manage emotions'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Pre-session checklist: Bias, levels, maximum risk, number of trades allowed.',
                    'Fixed risk per trade: Use position sizing so that a loss does not emotionally shock you.',
                    'Daily loss limit: Stop trading after a set percentage or number of losing trades.',
                    'Pause rule: Take a short break after a big win or loss to avoid emotional impulses.',
                    'Journaling: Write what you felt before, during, and after each trade, not just the result.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('5. Building a professional mindset'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'Your goal is not to remove emotions. You are human.\n\n'
                      'The goal is to build rules, routines, and risk management so that emotions cannot control your decisions. '
                      'Professionals still feel fear and greed, but they have structure that keeps them disciplined even when the '
                      'market becomes fast or boring.',
                ),

                const SizedBox(height: 20),

                _MindsetTipCard(primary: primary),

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

class _KeyEmotionsHeaderCard extends StatelessWidget {
  final Color primary;

  const _KeyEmotionsHeaderCard({required this.primary});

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
              painter: _EmotionGaugePainter(
                calmColor: Colors.greenAccent,
                stressColor: Colors.redAccent,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Trading is emotional first, technical second',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Understanding fear, greed, FOMO and revenge will help you respect your plan '
                      'and protect your capital.',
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

// Mini semi-circle gauge showing calm to stressed

class _EmotionGaugePainter extends CustomPainter {
  final Color calmColor;
  final Color stressColor;

  _EmotionGaugePainter({
    required this.calmColor,
    required this.stressColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final center = Offset(w / 2, h * 0.8);
    final radius = h * 0.7;

    final background = Paint()
      ..color = Colors.grey.withOpacity(0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      3.14, // pi
      3.14,
      false,
      background,
    );

    final gradient = SweepGradient(
      startAngle: 3.14,
      endAngle: 3.14 * 2,
      colors: [
        calmColor,
        Colors.yellowAccent,
        stressColor,
      ],
    );

    final progressPaint = Paint()
      ..shader = gradient.createShader(
        Rect.fromCircle(center: center, radius: radius),
      )
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      3.14,
      3.14,
      false,
      progressPaint,
    );

// choose an angle somewhere between pi (left) and 2*pi (right)
    final pointerAngle = math.pi * 1.3; // slightly towards the "stress" side

    final pointerX =
        center.dx + radius * 0.7 * math.cos(pointerAngle);
    final pointerY =
        center.dy + radius * 0.7 * math.sin(pointerAngle);


    final pointerPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset(pointerX, pointerY), 3, pointerPaint);
    canvas.drawCircle(center, 3, pointerPaint);
  }

  @override
  bool shouldRepaint(covariant _EmotionGaugePainter oldDelegate) {
    return oldDelegate.calmColor != calmColor ||
        oldDelegate.stressColor != stressColor;
  }
}

// Timeline style "emotion around a trade"

class _EmotionTimelineCard extends StatelessWidget {
  const _EmotionTimelineCard();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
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
        children: const [
          _EmotionTimelineRow(
            label: 'Before entry',
            emotion: 'Fear and FOMO',
            note: 'Second guessing your setup or rushing in late.',
          ),
          SizedBox(height: 10),
          _EmotionTimelineRow(
            label: 'During the move',
            emotion: 'Greed and doubt',
            note: 'Wanting more profit or closing early from fear.',
          ),
          SizedBox(height: 10),
          _EmotionTimelineRow(
            label: 'After exit',
            emotion: 'Regret or revenge',
            note: 'Being angry at the result and forcing the next trade.',
          ),
        ],
      ),
    );
  }
}

class _EmotionTimelineRow extends StatelessWidget {
  final String label;
  final String emotion;
  final String note;

  const _EmotionTimelineRow({
    required this.label,
    required this.emotion,
    required this.note,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.greenAccent,
              ),
            ),
            Container(
              width: 2,
              height: 38,
              color: Colors.greenAccent.withOpacity(0.5),
            ),
          ],
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                emotion,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: Colors.greenAccent,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                note,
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
    );
  }
}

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

class _MindsetTipCard extends StatelessWidget {
  final Color primary;

  const _MindsetTipCard({required this.primary});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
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
            Icons.self_improvement_rounded,
            size: 20,
            color: primary,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Think like a risk manager, not a gambler. Your main job is to protect capital and execute the plan. '
                  'Emotional control grows when you respect your rules even on both good and bad days.',
              style: theme.textTheme.bodySmall?.copyWith(
                height: 1.4,
                color: theme.textTheme.bodySmall?.color?.withOpacity(0.85),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
