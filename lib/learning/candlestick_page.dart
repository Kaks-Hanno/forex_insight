import 'package:flutter/material.dart';

// Import all pattern pages
import '../candlestick_patterns/doji.dart';
import '../candlestick_patterns/dragonfly_doji.dart';
import '../candlestick_patterns/engulfing.dart';
import '../candlestick_patterns/evening_star.dart';
import '../candlestick_patterns/gravestone_doji.dart';
import '../candlestick_patterns/hammer.dart';
import '../candlestick_patterns/harami.dart';
import '../candlestick_patterns/morning_star.dart';
import '../candlestick_patterns/shooting_star.dart';
import '../candlestick_patterns/tweezers.dart';

void main() {
  runApp(const CandlestickApp());
}

class CandlestickApp extends StatelessWidget {
  const CandlestickApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Candlestick Learning',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF050814),
        colorScheme: const ColorScheme.dark(
          primary: Colors.greenAccent,
          secondary: Colors.greenAccent,
        ),
        textTheme: ThemeData.dark().textTheme.apply(
              fontFamily: 'Roboto',
            ),
      ),
      home: const CandlestickPage(),
    );
  }
}

/// Simple model to describe each pattern
class _PatternInfo {
  final String title;
  final String hint;
  final WidgetBuilder builder;

  const _PatternInfo({
    required this.title,
    required this.hint,
    required this.builder,
  });
}

/// ================= Modern Executive Candlestick Page =================
class CandlestickPage extends StatelessWidget {
  const CandlestickPage({Key? key}) : super(key: key);

  static final List<_PatternInfo> _patterns = [
    _PatternInfo(
      title: 'Doji',
      hint: 'Indecision – balance between buyers & sellers',
      builder: (context) => const DojiPage(),
    ),
    _PatternInfo(
      title: 'Dragonfly Doji',
      hint: 'Bullish rejection of lower prices',
      builder: (context) => const DragonflyDojiPage(),
    ),
    _PatternInfo(
      title: 'Engulfing',
      hint: 'Strong reversal – body engulfs previous candle',
      builder: (context) => const EngulfingPage(),
    ),
    _PatternInfo(
      title: 'Evening Star',
      hint: 'Bearish reversal at the top of an uptrend',
      builder: (context) => const EveningStarPage(),
    ),
    _PatternInfo(
      title: 'Gravestone Doji',
      hint: 'Bearish rejection of higher prices',
      builder: (context) => const GravestoneDojiPage(),
    ),
    _PatternInfo(
      title: 'Hammer',
      hint: 'Bullish reversal after a sell-off',
      builder: (context) => const HammerPage(),
    ),
    _PatternInfo(
      title: 'Harami',
      hint: 'Potential slowdown & pause in trend',
      builder: (context) => const HaramiPage(),
    ),
    _PatternInfo(
      title: 'Morning Star',
      hint: 'Bullish reversal at the bottom of a downtrend',
      builder: (context) => const MorningStarPage(),
    ),
    _PatternInfo(
      title: 'Shooting Star',
      hint: 'Bearish rejection after a push up',
      builder: (context) => const ShootingStarPage(),
    ),
    _PatternInfo(
      title: 'Tweezers',
      hint: 'Double rejection at the same price level',
      builder: (context) => const TweezersPage(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: false,
        title: const Text(
          'Candlestick Playbook',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(
              Icons.candlestick_chart_outlined,
              color: Colors.greenAccent,
            ),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF050814),
              Color(0xFF020308),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding:
                    EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: _BuildHeaderCard(),
              ),
              const SizedBox(height: 4),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
                child: Row(
                  children: [
                    Text(
                      'Patterns Library',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${_patterns.length} patterns',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.white.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  itemCount: _patterns.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final pattern = _patterns[index];
                    return _PatternCard(
                      index: index,
                      pattern: pattern,
                      onTap: () => _openPattern(context, pattern),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openPattern(BuildContext context, _PatternInfo pattern) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            pattern.builder(context),
        transitionsBuilder:
            (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0); // horizontal slide
          const end = Offset.zero;
          const curve = Curves.easeInOut;
          var tween = Tween(begin: begin, end: end)
              .chain(CurveTween(curve: curve));
          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    );
  }
}

/// =================== Header Card (Smart Money Style) ===================
class _BuildHeaderCard extends StatelessWidget {
  const _BuildHeaderCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Candlestick icon WITHOUT circle
    Widget buildCandlestickIcon() {
      return SizedBox(
        width: 48,
        height: 32,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(width: 6, height: 24, color: Colors.greenAccent),
            Container(width: 6, height: 16, color: Colors.redAccent),
            Container(width: 6, height: 20, color: Colors.greenAccent),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF0B1120),
            Color(0xFF020617),
          ],
        ),
        border: Border.all(
          color: Colors.white12,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.45),
            blurRadius: 24,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Row(
        children: [
          buildCandlestickIcon(),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Trade like a professional',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Master key candlestick patterns and improve your entries, exits & risk control.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white70,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // ===== Smart Money Badge Applied to Structured Learning =====
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  color: Colors.greenAccent.withOpacity(0.12),
                  border: Border.all(
                    color: Colors.white,
                    width: 0.7,
                  ),
                ),
                child: Row(
                  children: const [
                    Icon(
                      Icons.auto_graph_rounded,
                      size: 14,
                      color: Colors.white,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Structured Learning',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Candlestick\nPlaybook',
                textAlign: TextAlign.right,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: Colors.white38,
                  height: 1.2,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

/// =================== Pattern Card ===================
class _PatternCard extends StatelessWidget {
  final int index;
  final _PatternInfo pattern;
  final VoidCallback onTap;

  const _PatternCard({
    Key? key,
    required this.index,
    required this.pattern,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final number = index + 1;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Ink(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0B1120),
              Color(0xFF020617),
            ],
          ),
          border: Border.all(
            color: Colors.white10,
            width: 0.9,
          ),
        ),
        child: Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(2), // space for the ring
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.greenAccent,
                    width: 2,
                  ),
                ),
                child: CircleAvatar(
                  radius: 16,
                  backgroundColor: Colors.black,
                  child: Text(
                    '$number',
                    style: const TextStyle(
                      color: Colors.greenAccent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      pattern.title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      pattern.hint,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.white60,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(999),
                      color: Colors.greenAccent.withOpacity(0.12),
                    ),
                    child: const Text(
                      'Open Module',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.greenAccent,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: Colors.white38,
                    size: 22,
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
