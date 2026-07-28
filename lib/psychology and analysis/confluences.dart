import 'package:flutter/material.dart';
import '../quiz/confluences_quiz.dart';

class ConfluencesPage extends StatelessWidget {
  const ConfluencesPage({super.key});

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
          'Confluences',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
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
  Navigator.of(context).push(
    PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const ConfluencesQuizPage(),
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
                _ConfluencesHeaderCard(primary: primary),

                const SizedBox(height: 16),

                const _SectionTitle('1. What are confluences'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'Confluence means stacking multiple reasons for a trade in the same area.\n\n'
                      'Instead of taking a setup because of one signal, you wait for a zone where '
                      'several factors align together, increasing the quality of the idea and reducing randomness.',
                ),

                const SizedBox(height: 16),

                const _SectionTitle('2. Examples of common confluences'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Higher timeframe trend + pullback to a key level.',
                    'Support or demand zone + strong candlestick pattern.',
                    'Liquidity grab or stop hunt + rejection wick + structure shift.',
                    'Fair value gap / imbalance + previous high or low + candle confirmation.',
                  ],
                ),

                const SizedBox(height: 20),

                const _SectionTitle('Visual overview'),
                const SizedBox(height: 8),
                Text(
                  'This card shows different confluence “blocks” you might combine for one trade idea. '
                      'You do not need all of them every time; the goal is to build a logical stack.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color:
                    theme.textTheme.bodySmall?.color?.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                const _ConfluencesMatrixCard(),

                const SizedBox(height: 20),

                const _SectionTitle('3. Simple confluence flow for one trade'),
                const SizedBox(height: 8),
                const _TextBlock(
                  'A clean way to think about confluence is to move from top-down:\n'
                      'start with bias, then level, then trigger, then risk.',
                ),
                const SizedBox(height: 10),
                const _ConfluenceFlowCard(),

                const SizedBox(height: 20),

                const _SectionTitle('4. Why confluence matters'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Helps filter out low-quality, random trades.',
                    'Pushes you to respect higher timeframe structure.',
                    'Makes your trades easier to review and journal later.',
                    'Reduces emotional impulse trades because you wait for conditions to align.',
                  ],
                ),

                const SizedBox(height: 16),

                const _SectionTitle('5. Mistakes to avoid with confluences'),
                const SizedBox(height: 8),
                const _BulletList(
                  bullets: [
                    'Forcing extra indicators just to “feel” more confident, even when price action is not clean.',
                    'Adding so many rules that you almost never take a valid setup.',
                    'Ignoring risk management just because a trade has many confluences.',
                    'Changing your confluence checklist every day, so you never build actual data.',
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
                        Icons.checklist_rtl_rounded,
                        size: 18,
                        color: primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Build a simple confluence checklist you can repeat. '
                              'For example: higher timeframe bias, level, liquidity, pattern, risk. '
                              'Score each setup out of 5 and only execute when it reaches your minimum standard.',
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

/// header card

class _ConfluencesHeaderCard extends StatelessWidget {
  final Color primary;

  const _ConfluencesHeaderCard({required this.primary});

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
            child: const _ConfluenceIconStack(),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Stacking reasons, not guessing',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Confluences combine structure, levels, candles and liquidity. '
                      'The more clean reasons you have in one zone, the less your trade relies on luck.',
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

/// small icon stack inside the header

class _ConfluenceIconStack extends StatelessWidget {
  const _ConfluenceIconStack();

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Positioned(
          top: 10,
          left: 9,
          child: Icon(
            Icons.trending_up_rounded,
            size: 22,
            color: Colors.greenAccent,
          ),
        ),
        Positioned(
          bottom: 8,
          right: 8,
          child: Icon(
            Icons.candlestick_chart_rounded,
            size: 22,
            color: Colors.amberAccent.shade200,
          ),
        ),
        Positioned(
          bottom: 22,
          left: 19,
          child: Icon(
            Icons.water_drop_outlined,
            size: 18,
            color: Colors.blueAccent.shade100,
          ),
        ),
        Positioned(
          top: 8,
          right: 10,
          child: Icon(
            Icons.center_focus_strong_rounded,
            size: 20,
            color: Colors.white.withOpacity(0.85),
          ),
        ),
      ],
    );
  }
}

/// matrix card showing different confluence factors

class _ConfluencesMatrixCard extends StatelessWidget {
  const _ConfluencesMatrixCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final tiles = [
      _ConfluenceTileData(
        icon: Icons.timeline_rounded,
        label: 'Trend / bias',
      ),
      _ConfluenceTileData(
        icon: Icons.map_rounded,
        label: 'Key level\n(S/R / SD)',
      ),
      _ConfluenceTileData(
        icon: Icons.water_drop_rounded,
        label: 'Liquidity\n(highs / lows)',
      ),
      _ConfluenceTileData(
        icon: Icons.candlestick_chart_rounded,
        label: 'Candle\npattern',
      ),
      _ConfluenceTileData(
        icon: Icons.blur_linear_rounded,
        label: 'FVG /\nimbalance',
      ),
      _ConfluenceTileData(
        icon: Icons.shield_rounded,
        label: 'Risk /\nRR',
      ),
    ];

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
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: tiles.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisExtent: 82,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
        ),
        itemBuilder: (context, index) {
          final t = tiles[index];
          return _ConfluenceChip(tile: t);
        },
      ),
    );
  }
}

class _ConfluenceTileData {
  final IconData icon;
  final String label;

  const _ConfluenceTileData({required this.icon, required this.label});
}

class _ConfluenceChip extends StatelessWidget {
  final _ConfluenceTileData tile;

  const _ConfluenceChip({required this.tile});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: isDark
            ? Colors.white.withOpacity(0.03)
            : Colors.black.withOpacity(0.02),
        border: Border.all(
          color: isDark
              ? Colors.white.withOpacity(0.08)
              : Colors.black.withOpacity(0.08),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            tile.icon,
            size: 22,
            color: Colors.greenAccent,
          ),
          const SizedBox(height: 6),
          Text(
            tile.label,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              fontSize: 11,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

/// flow card showing one confluence example

class _ConfluenceFlowCard extends StatelessWidget {
  const _ConfluenceFlowCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final steps = [
      'Daily or H4 trend is bullish.',
      'Price pulls back into a marked demand or higher timeframe support.',
      'There is a liquidity grab below previous lows.',
      'Bullish candlestick pattern forms rejecting the zone.',
      'Stop goes below the zone and target is set near previous highs or next resistance.',
    ];

    return Container(
      width: double.infinity,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(steps.length, (i) {
          final stepNumber = i + 1;
          return Padding(
            padding: EdgeInsets.only(
              bottom: stepNumber == steps.length ? 0 : 6,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 22,
                  height: 22,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.greenAccent.withOpacity(0.10),
                    border: Border.all(
                      color: Colors.greenAccent,
                      width: 1.2,
                    ),
                  ),
                  child: Text(
                    '$stepNumber',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    steps[i],
                    style: theme.textTheme.bodySmall?.copyWith(
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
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
