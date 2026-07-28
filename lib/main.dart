import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart'; // RevenueCat

// AUTHENTICATION
import 'authentication/auth_gate.dart';  // AuthGate handles login routing
import 'authentication/login_page.dart'; // keep if needed

// ─────────────────────── INITIALIZATION ───────────────────────

Future<void> _initFirebase() async => await Firebase.initializeApp();

Future<void> _initMessaging() async {
  final fcm = FirebaseMessaging.instance;

  if (Platform.isIOS) {
    await fcm.requestPermission(alert: true, badge: true, sound: true);
  }

  try {
    await fcm.subscribeToTopic('session-london');
    await fcm.subscribeToTopic('session-newyork');
    await fcm.subscribeToTopic('session-asia');
  } catch (_) {}
}

// 🔹 RevenueCat Initialization
Future<void> _initRevenueCat() async {
  // Set debug logs before configuring
  await Purchases.setLogLevel(LogLevel.debug);

  await Purchases.configure(
    PurchasesConfiguration("goog_ZXTNixeXpzhZDahmFMrQIPwBjBP"),
  );
}

// ─────────────────────── MAIN ───────────────────────

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await _initFirebase();
  await _initMessaging();
  await _initRevenueCat(); // RevenueCat starts here

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(statusBarBrightness: Brightness.dark),
  );

  runApp(const ForexInsightApp());
}

// ─────────────────────── APP ───────────────────────

class ForexInsightApp extends StatelessWidget {
  const ForexInsightApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Forex Insight',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.greenAccent,
        scaffoldBackgroundColor: const Color(0xFF0E1B1B),
      ),

      // START WITH AUTH GATE
      home: AuthGate(),
    );
  }
}