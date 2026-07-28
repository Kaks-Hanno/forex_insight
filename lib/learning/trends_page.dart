import 'package:flutter/material.dart';

// Import the three trend pages
import '../trends/uptrend.dart';
import '../trends/downtrend.dart';
import '../trends/ranging_trend.dart';

class TrendsPage extends StatelessWidget {
  const TrendsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: const Text(
          'Trends',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
        ),
        centerTitle: false,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(
              Icons.trending_up,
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
                padding: EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: _TrendsHeaderCard(),
              ),
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16.0, vertical: 4.0),
                child: Row(
                  children: [
                    Text(
                      'Trend Modules',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${_trends.length} states',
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
                  itemCount: _trends.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final info = _trends[index];
                    return _TrendCard(
                      index: index,
                      info: info,
                      onTap: () => _openTrend(context, info),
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

  void _openTrend(BuildContext context, _TrendInfo info) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            info.builder(context),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeInOut;
          var tween =
              Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    );
  }
}

/// ------------ Model ------------
class _TrendInfo {
  final String title;
  final String subtitle;
  final WidgetBuilder builder;

  const _TrendInfo({
    required this.title,
    required this.subtitle,
    required this.builder,
  });
}

final List<_TrendInfo> _trends = [
  _TrendInfo(
    title: 'Uptrend',
    subtitle: 'Higher highs & higher lows – bullish structure.',
    builder: (context) => const UptrendPage(),
  ),
  _TrendInfo(
    title: 'Downtrend',
    subtitle: 'Lower highs & lower lows – bearish structure.',
    builder: (context) => const DowntrendPage(),
  ),
  _TrendInfo(
    title: 'Ranging Trend',
    subtitle: 'Sideways price inside a defined range or box.',
    builder: (context) => const RangingTrendPage(),
  ),
];

/// ------------ Header Card ------------
class _TrendsHeaderCard extends StatelessWidget {
  const _TrendsHeaderCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
          // Uptrend arrow icon (no circle)
          const Icon(
            Icons.trending_up,
            size: 32,
            color: Colors.greenAccent,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Read the overall direction',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Identify whether the market is trending up, down, or ranging before you trade.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // ===== Smart Money Badge for Market Structure =====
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
                      Icons.timeline_rounded,
                      size: 14,
                      color: Colors.white,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Market Structure',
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
                'Trend\nPlaybook',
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

/// ------------ Single Trend Card ------------
class _TrendCard extends StatelessWidget {
  final int index;
  final _TrendInfo info;
  final VoidCallback onTap;

  const _TrendCard({
    Key? key,
    required this.index,
    required this.info,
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
              // Number on left with black circle and green ring
              Container(
                padding: const EdgeInsets.all(2),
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
                      info.title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      info.subtitle,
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
                      'Open module',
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ------------ Mini Trend Painter ------------
class _TrendMiniPainter extends CustomPainter {
  final Color color;
  final String type;

  _TrendMiniPainter({required this.color, required this.type});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withOpacity(0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final path = Path();
    final w = size.width;
    final h = size.height;

    if (type.contains('Uptrend')) {
      path.moveTo(0, h * 0.8);
      path.lineTo(w * 0.4, h * 0.5);
      path.lineTo(w * 0.7, h * 0.3);
      path.lineTo(w, h * 0.2);
    } else if (type.contains('Downtrend')) {
      path.moveTo(0, h * 0.2);
      path.lineTo(w * 0.3, h * 0.4);
      path.lineTo(w * 0.6, h * 0.7);
      path.lineTo(w, h * 0.85);
    } else {
      path.moveTo(0, h * 0.5);
      path.lineTo(w * 0.3, h * 0.4);
      path.lineTo(w * 0.6, h * 0.6);
      path.lineTo(w, h * 0.5);
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _TrendMiniPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.type != type;
  }
}
