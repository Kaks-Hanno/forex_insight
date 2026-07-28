// lib/models/signal.dart
import 'package:cloud_firestore/cloud_firestore.dart';

num? _numOrNull(dynamic v) {
  if (v == null) return null;
  if (v is num) return v;
  if (v is String) {
    final parsed = num.tryParse(v.trim());
    return parsed;
  }
  return null;
}

DateTime _dateOrNow(dynamic v) {
  if (v == null) return DateTime.now();
  if (v is Timestamp) return v.toDate();
  if (v is int) return DateTime.fromMillisecondsSinceEpoch(v);
  if (v is double) return DateTime.fromMillisecondsSinceEpoch(v.toInt());
  if (v is String) {
    // try ISO first, then millis
    final iso = DateTime.tryParse(v);
    if (iso != null) return iso;
    final millis = int.tryParse(v);
    if (millis != null) return DateTime.fromMillisecondsSinceEpoch(millis);
  }
  return DateTime.now();
}

class Signal {
  final String id;
  final String symbol;
  final String direction; // buy/sell
  final String session;   // london/newyork/asia
  final String status;    // active/closed/expired
  final String visibility; // public/pro

  final num? entry;
  final num? sl;
  final num? tp1;
  final num? tp2;

  final String? risk;
  final double? confidence;
  final String? notes;

  final DateTime createdAt;
  final DateTime expiresAt;

  Signal({
    required this.id,
    required this.symbol,
    required this.direction,
    required this.session,
    required this.status,
    required this.visibility,
    required this.entry,
    required this.sl,
    required this.tp1,
    required this.tp2,
    required this.createdAt,
    required this.expiresAt,
    this.risk,
    this.confidence,
    this.notes,
  });

  factory Signal.fromMap(String id, Map<String, dynamic> m) {
    return Signal(
      id: id,
      symbol: (m['symbol'] ?? '').toString().toUpperCase(),
      direction: (m['direction'] ?? '').toString().toLowerCase(),
      session: (m['session'] ?? '').toString().toLowerCase(),
      status: (m['status'] ?? 'active').toString().toLowerCase(),
      visibility: (m['visibility'] ?? 'public').toString().toLowerCase(),

      entry: _numOrNull(m['entry']),
      sl: _numOrNull(m['sl']),
      tp1: _numOrNull(m['tp1']),
      tp2: _numOrNull(m['tp2']),

      risk: (m['risk'] == null || m['risk'].toString().trim().isEmpty)
          ? null
          : m['risk'].toString(),

      confidence: (() {
        final v = _numOrNull(m['confidence']);
        return v == null ? null : (v.toDouble().clamp(0.0, 1.0));
      })(),

      notes: (m['notes'] == null || m['notes'].toString().trim().isEmpty)
          ? null
          : m['notes'].toString(),

      createdAt: _dateOrNow(m['createdAt']),
      expiresAt: _dateOrNow(m['expiresAt']),
    );
  }
}
