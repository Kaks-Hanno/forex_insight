import 'package:flutter/material.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

import '../navigation/navigation.dart';

class PremiumMemberPage extends StatefulWidget {
  const PremiumMemberPage({super.key});

  @override
  State<PremiumMemberPage> createState() => _PremiumMemberPageState();
}

class _PremiumMemberPageState extends State<PremiumMemberPage> {
  bool _showPaywallManually = false;
  bool _isLoading = true;
  bool _hasActiveSubscription = false;
  List<Package> _premiumPackages = [];

  @override
  void initState() {
    super.initState();
    _initRevenueCat();
  }

  Future<void> _initRevenueCat() async {
    try {
      CustomerInfo customerInfo = await Purchases.getCustomerInfo();
      final premiumEntitlement =
          customerInfo.entitlements.all['Forex Insights Premium'];

      _hasActiveSubscription = premiumEntitlement?.isActive ?? false;

      Offerings offerings = await Purchases.getOfferings();
      if (offerings.current != null &&
          offerings.current!.availablePackages.isNotEmpty) {
        _premiumPackages = offerings.current!.availablePackages;
      }

      setState(() => _isLoading = false);
    } catch (e) {
      debugPrint('Error fetching RevenueCat packages: $e');
      setState(() => _isLoading = false);
    }
  }

  void _goToAnalysis() {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) =>
            const MainNavigation(initialIndex: 1),
        transitionsBuilder: (_, animation, __, child) {
          final tween = Tween(begin: const Offset(-1, 0), end: Offset.zero)
              .chain(CurveTween(curve: Curves.easeOut));
          return SlideTransition(
              position: animation.drive(tween), child: child);
        },
      ),
    );
  }

  Future<void> _buyPackage(Package package) async {
    try {
      await Purchases.purchasePackage(package);

      // Reset manual override after successful purchase
      setState(() {
        _showPaywallManually = false;
        _isLoading = true;
      });

      await _initRevenueCat();
    } catch (e) {
      debugPrint('Purchase failed: $e');
    }
  }

  Future<void> _restorePurchases() async {
    try {
      setState(() {
        _isLoading = true;
        _showPaywallManually = true; // 👈 FORCE PAYWALL
      });

      await Purchases.restorePurchases();
      await _initRevenueCat();
    } catch (e) {
      debugPrint('Restore failed: $e');
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: CircularProgressIndicator(color: Colors.greenAccent),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(
          'Premium Member',
          style: TextStyle(
              color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF69F0AE),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: (_hasActiveSubscription && !_showPaywallManually)
            ? _premiumSuccessView()
            : _paywallView(),
      ),
    );
  }

  Widget _premiumSuccessView() {
    return Column(
      children: [
        const Icon(
          Icons.workspace_premium_outlined,
          size: 90,
          color: Colors.greenAccent,
        ),
        const SizedBox(height: 20),
        const Text(
          'Welcome to Premium Pip Nex Ai',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'You now have full access to AI-powered analysis and signals.',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 30),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _goToAnalysis,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.greenAccent,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: const Text(
              'Continue to Analysis',
              style: TextStyle(
                  color: Colors.black, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        const SizedBox(height: 14),
        TextButton.icon(
          onPressed: _restorePurchases,
          icon: const Icon(Icons.restore, color: Colors.greenAccent),
          label: const Text(
            'Restore Purchase',
            style: TextStyle(color: Colors.greenAccent),
          ),
        ),
      ],
    );
  }

  Widget _paywallView() {
    return Column(
      children: [
        const Text(
          'Stay Ahead of The Market',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 18,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          '• Daily Analysis of Trades',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, color: Colors.white),
        ),
        const SizedBox(height: 3),
        const Text(
          '• Daily Fundamental Analysis',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, color: Colors.white),
        ),
        const SizedBox(height: 20),
        Row(
          children: _premiumPackages
              .map(
                (package) => Expanded(
                  child: _subscriptionCard(
                    package: package,
                    customTitle: package.storeProduct.title,
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 20),
        const Text(
          'Cancel subscription any time',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _subscriptionCard({
    required String customTitle,
    required Package package,
  }) {
    final product = package.storeProduct;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF122020),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.greenAccent, width: 2),
      ),
      child: Column(
        children: [
          Text(
            customTitle,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            product.description,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            product.priceString,
            style: const TextStyle(
              color: Colors.greenAccent,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => _buyPackage(package),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.greenAccent,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'BUY NOW',
                style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}