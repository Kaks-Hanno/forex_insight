// lib/navigation/navigation.dart

import 'package:flutter/material.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

import '../screens/home_page.dart';
import '../screens/profile_page.dart';
import '../screens/trend_page.dart';
import '../subscription/subscription_gate.dart';

/// -----------------------------
/// MERGED NAVIGATION + SUBSCRIPTION SERVICE
/// -----------------------------
class MainNavigation extends StatefulWidget {
  final int initialIndex;

  const MainNavigation({super.key, this.initialIndex = 0});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  late int _selectedIndex;
  late final SubscriptionService _subscriptionService;

  @override
  void initState() {
    super.initState();

    _selectedIndex = widget.initialIndex;

    _subscriptionService = SubscriptionService();
    _subscriptionService.addListener(_onSubscriptionChange);
  }

  @override
  void dispose() {
    _subscriptionService.removeListener(_onSubscriptionChange);
    super.dispose();
  }

  void _onSubscriptionChange() {
    if (!mounted) return;
    setState(() {});
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {

    /// wait until RevenueCat loads
    if (!_subscriptionService.isInitialized) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final bool hasSubscription =
        _subscriptionService.hasActiveSubscription;

    final List<Widget> pages = [
      const HomePage(),
      hasSubscription
          ? const AnalysisScreen()
          : const SubscriptionGate(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        backgroundColor: const Color(0xFF1A2A2A),
        selectedItemColor: Colors.greenAccent,
        unselectedItemColor: Colors.white54,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.trending_up),
            label: 'Trends',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

/// -----------------------------
/// REVENUECAT SUBSCRIPTION SERVICE
/// -----------------------------
class SubscriptionService extends ChangeNotifier {

  bool _isInitialized = false;
  bool get isInitialized => _isInitialized;

  bool _hasSubscription = false;
  bool get hasActiveSubscription => _hasSubscription;

  /// RevenueCat packages
  Map<String, Package> packages = {};

  SubscriptionService() {
    _init();
  }

  /// Initialize RevenueCat
  Future<void> _init() async {
    try {

      /// get customer subscription state
      CustomerInfo customerInfo = await Purchases.getCustomerInfo();

      _hasSubscription =
          customerInfo.entitlements.active.containsKey("Forex Insights Premium");

      /// load offerings
      Offerings offerings = await Purchases.getOfferings();

      if (offerings.current != null) {
        for (var package in offerings.current!.availablePackages) {
          packages[package.identifier] = package;
        }
      }

    } catch (e) {
      debugPrint("RevenueCat error: $e");
    }

    _isInitialized = true;
    notifyListeners();
  }

  /// Purchase a package
  Future<void> buyPackage(Package package) async {
    try {

      await Purchases.purchasePackage(package);

      await refresh();

    } catch (e) {
      debugPrint("Purchase error: $e");
    }
  }

  /// Restore purchases
  Future<void> restorePurchases() async {
    try {

      await Purchases.restorePurchases();

      await refresh();

    } catch (e) {
      debugPrint("Restore error: $e");
    }
  }

  /// Refresh subscription state
  Future<void> refresh() async {
    try {

      CustomerInfo customerInfo = await Purchases.getCustomerInfo();

      _hasSubscription =
          customerInfo.entitlements.active.containsKey("Forex Insights Premium");

      notifyListeners();

    } catch (e) {
      debugPrint("Refresh error: $e");
    }
  }
}