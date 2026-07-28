import 'package:flutter/material.dart';
import '../liquidity/buy_side.dart';
import '../liquidity/sell_side.dart';
import '../liquidity/trendline.dart';

class LiquidityPage extends StatelessWidget {
  const LiquidityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: const Text(
          'Liquidity',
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
              Icons.waterfall_chart_rounded,
              color: Colors.greenAccent,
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
                ? const [Color(0xFF050814), Color(0xFF020308)]
                : const [Color(0xFFF5F7FF), Color(0xFFE7ECF9)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: _LiquidityHeaderCard(),
              ),
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16.0, vertical: 4.0),
                child: Row(
                  children: [
                    Text(
                      'Liquidity Modules',
                      style: theme.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    const Spacer(),
                    Text(
                      '${_liquidityModules.length} concepts',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.textTheme.bodySmall?.color
                            ?.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  itemCount: _liquidityModules.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final info = _liquidityModules[index];
                    return _LiquidityCard(
                      index: index,
                      info: info,
                      onTap: () => _openModule(context, info),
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

  void _openModule(BuildContext context, _LiquidityInfo info) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            info.builder(context),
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

/// ------------ Model ------------
class _LiquidityInfo {
  final String title;
  final String subtitle;
  final WidgetBuilder builder;

  const _LiquidityInfo({
    required this.title,
    required this.subtitle,
    required this.builder,
  });
}

/// Static list
final List<_LiquidityInfo> _liquidityModules = [
  _LiquidityInfo(
    title: 'Buy-Side Liquidity (BSL)',
    subtitle: 'Stops above highs that institutions target to fill long orders.',
    builder: (context) => const BuySidePage(),
  ),
  _LiquidityInfo(
    title: 'Sell-Side Liquidity (SSL)',
    subtitle: 'Stops below lows that fuel institutional long entries.',
    builder: (context) => const SellSidePage(),
  ),
  _LiquidityInfo(
    title: 'Trendline Liquidity',
    subtitle: 'Stacked orders along obvious trendlines waiting to be raided.',
    builder: (context) => const TrendlinePage(),
  ),
];

/// ------------ Header Card ------------
class _LiquidityHeaderCard extends StatelessWidget {
  const _LiquidityHeaderCard();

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
              ? const [Color(0xFF0B1120), Color(0xFF020617)]
              : const [Color(0xFFFFFFFF), Color(0xFFF2F5FF)],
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
            blurRadius: 24,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Row(
        children: [
          const Padding(
            padding: EdgeInsets.all(12),
            child: Icon(
              Icons.water,
              size: 28,
              color: Colors.greenAccent,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'See where liquidity is hiding',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Understand buy-side, sell-side and trendline liquidity to time raids & reversals.',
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
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  color: Colors.greenAccent.withOpacity(0.12),
                  border: Border.all(color: Colors.white, width: 0.7),
                ),
                child: Row(
                  children: const [
                    Icon(
                      Icons.radar_rounded,
                      size: 14,
                      color: Colors.white,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Liquidity Map',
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
              const Text(
                'Liquidity\nPlaybook',
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: Colors.white38,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// ------------ Single Card ------------
class _LiquidityCard extends StatelessWidget {
  final int index;
  final _LiquidityInfo info;
  final VoidCallback onTap;

  const _LiquidityCard({
    Key? key,
    required this.index,
    required this.info,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final number = index + 1;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Ink(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white.withOpacity(0.04),
          border: Border.all(color: Colors.white10, width: 0.9),
        ),
        child: Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
          child: Row(
            children: [
              // ---------- CircleAvatar with green ring ----------
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.greenAccent,
                    width: 2,
                  ),
                ),
                child: CircleAvatar(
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
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      info.subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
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
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(999),
                      color: Colors.greenAccent.withOpacity(0.12),
                    ),
                    child: const Text(
                      'Open module',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.greenAccent,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Icon(
                    Icons.chevron_right_rounded,
                    size: 22,
                    color: Colors.white38,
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
