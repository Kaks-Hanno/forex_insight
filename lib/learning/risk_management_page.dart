import 'package:flutter/material.dart';
import '../risk management/taking_partials.dart';
import '../risk management/leverage_management.dart';
import '../risk management/position_sizing.dart';
import '../risk management/risk_to_reward.dart';
import '../risk management/sl_and_tp.dart';

class RiskManagementPage extends StatelessWidget {
  const RiskManagementPage({super.key});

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
          'Risk Management',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
        ),
        centerTitle: false,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(Icons.shield_moon_rounded, color: Colors.greenAccent),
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
                child: _RiskHeaderCard(),
              ),
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 4.0,
                ),
                child: Row(
                  children: [
                    Text(
                      'Risk Modules',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${_riskModules.length} lessons',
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
                  itemCount: _riskModules.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final info = _riskModules[index];
                    return _RiskCard(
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

  void _openModule(BuildContext context, _RiskModuleInfo info) {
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
class _RiskModuleInfo {
  final String title;
  final String subtitle;
  final WidgetBuilder builder;

  const _RiskModuleInfo({
    required this.title,
    required this.subtitle,
    required this.builder,
  });
}

/// Static list of modules
final List<_RiskModuleInfo> _riskModules = [
  _RiskModuleInfo(
    title: 'Taking Partials',
    subtitle: 'Lock in profits without killing your runners.',
    builder: (context) => const TakingPartialsPage(),
  ),
  _RiskModuleInfo(
    title: 'Leverage Management',
    subtitle: 'Use leverage to scale, not to blow accounts.',
    builder: (context) => const LeverageManagementPage(),
  ),
  _RiskModuleInfo(
    title: 'Position Sizing',
    subtitle: 'Size every trade based on risk, not vibes.',
    builder: (context) => const PositionSizingPage(),
  ),
  _RiskModuleInfo(
    title: 'Risk to Reward',
    subtitle: 'Build a positive R-multiple and stop forcing 1:1 trades.',
    builder: (context) => const RiskToRewardPage(),
  ),
  _RiskModuleInfo(
    title: 'Stop Loss & Take Profit (SL/TP)',
    subtitle: 'Place SL & TP where the trade idea is actually invalidated.',
    builder: (context) => const SLAndTPPage(),
  ),
];

/// ------------ Header Card ------------
class _RiskHeaderCard extends StatelessWidget {
  const _RiskHeaderCard();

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
          const Icon(
            Icons.security,
            size: 28,
            color: Colors.greenAccent,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Protect the account first',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Good risk management turns a decent strategy into a long-term business.',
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
                      Icons.percent_rounded,
                      size: 14,
                      color: Colors.white,
                    ),
                    SizedBox(width: 4),
                    Text(
                      '% Per-Trade Risk',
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
                'Risk\nPlaybook',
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
class _RiskCard extends StatelessWidget {
  final int index;
  final _RiskModuleInfo info;
  final VoidCallback onTap;

  const _RiskCard({
    Key? key,
    required this.index,
    required this.info,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final number = index + 1;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Ink(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: isDark
              ? Colors.white.withOpacity(0.04)
              : Colors.white.withOpacity(0.9),
          border: Border.all(
            color: isDark ? Colors.white10 : Colors.black12,
            width: 0.9,
          ),
        ),
        child: Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
          child: Row(
            children: [
              // Left: CircleAvatar with green ring
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.greenAccent, width: 2),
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

              // Middle: title + subtitle
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      info.title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      info.subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        height: 1.3,
                        color: theme.textTheme.bodySmall?.color
                            ?.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // Right: chip + arrow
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
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 22,
                    color: theme.iconTheme.color?.withOpacity(0.6),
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
