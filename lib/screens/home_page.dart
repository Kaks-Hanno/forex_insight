import 'package:flutter/material.dart';

// Import all learning pages
import '../learning/candlestick_page.dart';
import '../learning/trends_page.dart';
import '../learning/supply_and_demand_page.dart';
import '../learning/blocks_page.dart';
import '../learning/imbalance_page.dart';
import '../learning/liquidity_page.dart';
import '../learning/risk_management_page.dart';
import '../learning/psychology_and_analysis_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, dynamic>> topics = const [
    {'title': 'Candlestick Patterns', 'icon': Icons.show_chart},
    {'title': 'Trends', 'icon': Icons.trending_up},
    {'title': 'Supply and Demand', 'icon': Icons.shopping_cart},
    {'title': 'Blocks', 'icon': Icons.view_column},
    {'title': 'Imbalance', 'icon': Icons.balance},
    {'title': 'Liquidity', 'icon': Icons.water},
    {'title': 'Risk Management', 'icon': Icons.security},
    {'title': 'Psychology and Analysis', 'icon': Icons.psychology},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1414),
      appBar: AppBar(
        backgroundColor: const Color(0xFF101F1F),
        elevation: 4,
        centerTitle: false,
        titleSpacing: 20,
        title: const Text(
          'Learning Hub',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.3,
            color: Colors.white,
          ),
        ),
        automaticallyImplyLeading: false,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: Colors.greenAccent.withOpacity(0.12),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 26, 20, 22),
        child: Wrap(
          spacing: 18,
          runSpacing: 18,
          children: topics.map((topic) {
            return _topicCard(context, topic['title'], topic['icon']);
          }).toList(),
        ),
      ),
    );
  }

  Route _slideRoute(Widget page) {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 420),
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final offsetAnimation = Tween<Offset>(
          begin: const Offset(0.9, 0.0),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          ),
        );
        return SlideTransition(position: offsetAnimation, child: child);
      },
    );
  }

  Widget _topicCard(BuildContext context, String title, IconData icon) {
    final double cardWidth = (MediaQuery.of(context).size.width - 58) / 2;

    Widget buildCustomIcon() {
      BoxDecoration baseDecoration = BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.transparent,
        border: Border.all(
          color: Colors.white.withOpacity(0.35),
          width: 0.945, // 5% increase from 0.9
        ),
      );

      if (title == 'Candlestick Patterns') {
        return Container(
          width: 47.25, // 5% increase from 45
          height: 47.25,
          decoration: baseDecoration,
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(width: 4.725, height: 22.05, color: Colors.white),
                Container(width: 4.725, height: 12.6, color: Colors.redAccent),
                Container(width: 4.725, height: 18.9, color: Colors.white),
              ],
            ),
          ),
        );
      } else if (title == 'Blocks') {
        return Container(
          width: 47.25,
          height: 47.25,
          decoration: baseDecoration,
          child: Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(bottom: 28.35, child: _blockBar(26.775)),
                Positioned(bottom: 18.9, child: _blockBar(22.05)),
                Positioned(bottom: 9.45, child: _blockBar(26.775)),
              ],
            ),
          ),
        );
      } else {
        return Container(
          width: 47.25,
          height: 47.25,
          decoration: baseDecoration,
          child: Icon(
            icon,
            size: 22.05, // 5% increase from 21
            color: Colors.white,
          ),
        );
      }
    }

    return GestureDetector(
      onTap: () {
        switch (title) {
          case 'Candlestick Patterns':
            Navigator.push(context, _slideRoute(CandlestickPage()));
            break;
          case 'Trends':
            Navigator.push(context, _slideRoute(TrendsPage()));
            break;
          case 'Supply and Demand':
            Navigator.push(context, _slideRoute(SupplyAndDemandPage()));
            break;
          case 'Blocks':
            Navigator.push(context, _slideRoute(BlocksPage()));
            break;
          case 'Imbalance':
            Navigator.push(context, _slideRoute(ImbalancePage()));
            break;
          case 'Liquidity':
            Navigator.push(context, _slideRoute(LiquidityPage()));
            break;
          case 'Risk Management':
            Navigator.push(context, _slideRoute(RiskManagementPage()));
            break;
          case 'Psychology and Analysis':
            Navigator.push(context, _slideRoute(PsychologyAndAnalysisPage()));
            break;
        }
      },
      child: Container(
        width: cardWidth,
        height: 141.75, // 5% increase from 135
        padding: const EdgeInsets.symmetric(
            vertical: 18.9, horizontal: 12.6), // 5% increase
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(22.05), // 5% increase
          border: Border.all(
            color: Colors.greenAccent,
            width: 1.4175, // 5% increase from 1.35
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            buildCustomIcon(),
            const SizedBox(height: 12.6), // 5% increase
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12.6, // 5% increase from 12
                fontWeight: FontWeight.w700,
                height: 1.35,
                letterSpacing: 0.2,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _blockBar(double width) {
    return Container(
      width: width,
      height: 6.3, // 5% increase from 6
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(1.96875), // 5% increase from 1.875
      ),
    );
  }
}
