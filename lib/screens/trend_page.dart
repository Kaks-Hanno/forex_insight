// lib/screens/trend_page.dart
import 'dart:convert'; // jsonDecode / jsonEncode
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Clipboard
import 'package:http/http.dart' as http;
import 'package:firebase_auth/firebase_auth.dart';

import '../services/ai_fundamentals.dart'; // fetchAiFundamentals + fetchAiTradeFromMarket

// ---------- safe formatters ----------
String fmt2(num? v) => v == null ? '—' : v.toStringAsFixed(2);
String fmt3(num? v) => v == null ? '—' : v.toStringAsFixed(3);
String fmtPct(double? v) =>
    v == null ? '—' : '${(v * 100).toStringAsFixed(0)}%';
String fmt5(double? v) {
  if (v == null) return '-';
  return v.toStringAsFixed(5);
}

// ---------- config ----------
const String _twelveDataKey = 'a9c454c724d34b7baddddcf733bf2c95';
const String _twelveBaseHost = 'api.twelvedata.com';
/* ─────────────────────────  SCREEN  ───────────────────────── */

class AnalysisScreen extends StatefulWidget {
  const AnalysisScreen({super.key});
  @override
  State<AnalysisScreen> createState() => _AnalysisScreenState();
}

class _AnalysisScreenState extends State<AnalysisScreen> {
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: const Color(0xFF122020),
        elevation: 4,
        centerTitle: false,
        titleSpacing: 20,
        title: const Text(
          'Trends',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.3,
            color: Colors.white,
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF020617), Color(0xFF020617)],
          ),
        ),
        child: SafeArea(
          child: RefreshIndicator(
            onRefresh: () async =>
                Future<void>.delayed(const Duration(milliseconds: 350)),
            child: ListView(
              padding: const EdgeInsets.only(top: 8, bottom: 24),
              children: [
                const SizedBox(height: 4),
                const _TrendHeroCard(),
                const SizedBox(height: 1),
                const _AiTradesStatsCard(),
                const SizedBox(height: 1),
                const _AiTradeHistoryCard(),
                const SizedBox(height: 18),
                Center(
                  child: Text(
                    'Educational only. Not financial advice.',
                    style: TextStyle(
                      color: cs.onSurface.withOpacity(0.55),
                      fontSize: 12,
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

/* ───────────────────────  HERO CARD  ─────────────────────── */

class _TrendHeroCard extends StatefulWidget {
  const _TrendHeroCard();

  @override
  State<_TrendHeroCard> createState() => _TrendHeroCardState();
}

class _TrendHeroCardState extends State<_TrendHeroCard> {
  // ✅ default pair switched from XAUUSD → EURUSD
  final TextEditingController _pairController = TextEditingController(
    text: 'EURUSD',
  );

  String _tradeStyle = 'scalp'; // scalp | day | swing

  // ✅ removed XAUUSD from quick pairs
  static const List<String> _quickPairs = ['EURUSD', 'GBPUSD', 'USDJPY'];

  @override
  void dispose() {
    _pairController.dispose();
    super.dispose();
  }

  void _scanPair(BuildContext context) {
    final raw = _pairController.text.trim().toUpperCase();
    if (raw.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid pair, e.g. EURUSD')),
      );
      return;
    }

    // ✅ block unsupported XAUUSD
    if (raw == 'XAUUSD') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'XAUUSD is not supported on this data provider. Try EURUSD, GBPUSD, USDJPY.',
          ),
        ),
      );
      return;
    }

    _onPairTapped(context, raw, _tradeStyle);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF022C22), Color(0xFF020617), Color(0xFF020617)],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.45),
              offset: const Offset(0, 14),
              blurRadius: 26,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER + SESSION STATUS
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'AI Market Scanner',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white70,
                          letterSpacing: 0.4,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Scan any FX pair\nand get a full plan.',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          height: 1.2,
                          color: Colors.greenAccent,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const _SessionBadge(),
              ],
            ),
            const SizedBox(height: 12),

            // Trade style chips
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                _styleChip('Scalp', 'scalp'),
                _styleChip('Day', 'day'),
                _styleChip('Swing', 'swing'),
              ],
            ),
            const SizedBox(height: 10),

            // Pair input + scan
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _pairController,
                    textCapitalization: TextCapitalization.characters,
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.black.withOpacity(0.20),
                      hintText: 'Type any pair e.g. EURUSD',
                      hintStyle: const TextStyle(
                        color: Colors.white60,
                        fontSize: 13,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(
                          color: Colors.white,
                          width: 1.5,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(
                          color: Colors.white,
                          width: 1.5,
                        ),
                      ),
                    ),
                    onSubmitted: (_) => _scanPair(context),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black.withOpacity(0.92),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () => _scanPair(context),
                  icon: const Icon(Icons.auto_awesome, size: 14),
                  label: const Text('Scan'),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // quick pairs
            SizedBox(
              height: 28,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _quickPairs.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, i) {
                  final p = _quickPairs[i];
                  return GestureDetector(
                    onTap: () {
                      _pairController.text = p;
                      _scanPair(context);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(999),
                        color: Colors.black.withOpacity(0.25),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.45),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.flash_on,
                            size: 14,
                            color: Colors.white70,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            p,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.6,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _styleChip(String label, String value) {
    final bool selected = _tradeStyle == value;
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => setState(() => _tradeStyle = value),
      labelStyle: TextStyle(
        color: selected ? Colors.black : Colors.white,
        fontSize: 11,
        fontWeight: FontWeight.w500,
      ),
      selectedColor: Colors.white,
      backgroundColor: Colors.black.withOpacity(0.18),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: selected ? Colors.white : Colors.white.withOpacity(0.25),
        ),
      ),
    );
  }
}

/* ─────────────────────  SESSION BADGE  ───────────────────── */

class _SessionBadge extends StatelessWidget {
  const _SessionBadge();

  bool _isForexMarketOpenUtc(DateTime nowUtc) {
    // Forex market generally:
    // Opens Sunday ~22:00 UTC and closes Friday ~22:00 UTC.
    final dow = nowUtc.weekday; // Mon=1 ... Sun=7
    final hour = nowUtc.hour;

    // Saturday always closed
    if (dow == DateTime.saturday) return false;

    // Sunday: open from 22:00 UTC
    if (dow == DateTime.sunday) return hour >= 22;

    // Friday: close after 22:00 UTC
    if (dow == DateTime.friday) return hour < 22;

    // Mon-Thu open
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final nowUtc = DateTime.now().toUtc();
    final hour = nowUtc.hour;

    final marketOpen = _isForexMarketOpenUtc(nowUtc);

    // ✅ Market closed badge (Weekend / Closed)
    if (!marketOpen) {
      final dow = nowUtc.weekday;
      final isWeekend =
          dow == DateTime.saturday || (dow == DateTime.sunday && hour < 22);

      final title = isWeekend ? 'Weekend' : 'Market closed';
      final sub = isWeekend ? 'Markets are closed' : 'Not in trading hours';

      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: Colors.black.withOpacity(0.55),
          border: Border.all(color: Colors.white.withOpacity(0.25)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              margin: const EdgeInsets.only(right: 6),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFEF4444),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  sub,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 9,
                    height: 1.1,
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    }

    // ✅ Market open → show sessions
    final bool asiaOpen = (hour >= 23 || hour < 7); // 23–07 UTC
    final bool londonOpen = (hour >= 7 && hour < 16); // 07–16 UTC
    final bool nyOpen = (hour >= 12 && hour < 21); // 12–21 UTC

    final List<String> openSessions = [];
    if (asiaOpen) openSessions.add('Asia');
    if (londonOpen) openSessions.add('London');
    if (nyOpen) openSessions.add('New York');

    final bool inSession = openSessions.isNotEmpty;

    String sessionLabel;
    if (!inSession) {
      sessionLabel = 'Low-liquidity';
    } else if (openSessions.length == 1) {
      sessionLabel = '${openSessions.first} session';
    } else if (openSessions.length == 2) {
      sessionLabel = '${openSessions[0]} & ${openSessions[1]}';
    } else {
      sessionLabel = openSessions.join(', ');
    }

    final subText = inSession
        ? 'Session live now'
        : 'Sessions closed (open market)';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.black.withOpacity(0.35),
        border: Border.all(color: Colors.white.withOpacity(0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 8,
            height: 8,
            margin: const EdgeInsets.only(top: 4, right: 6),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFF22C55E),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                sessionLabel,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subText,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 9,
                  height: 1.1,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/* ─────────────────────  AI HISTORY  ───────────────────── */

class _AiTradeHistoryCard extends StatelessWidget {
  const _AiTradeHistoryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid;

    if (uid == null) {
      return const SizedBox(); // or a message saying "not logged in"
    }

    // Example Firestore query using uid
    final query = FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('ai_trade_ideas')
        .orderBy('createdAt', descending: true)
        .limit(20);

    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: query.snapshots(),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const _SectionCard(
            title: 'Recent AI Trade Ideas',
            child: _Skeleton(height: 64),
          );
        }
        if (snap.hasError) {
          return _SectionCard(
            title: 'Recent AI Trade Ideas',
            child: Text(
              'Error: ${snap.error}',
              style: const TextStyle(color: Colors.redAccent),
            ),
          );
        }

        final docs = snap.data?.docs ?? [];
        if (docs.isEmpty) {
          return const _SectionCard(
            title: 'Recent AI Trade Ideas',
            child: Text('No AI trade ideas yet. Use the scanner above.'),
          );
        }

        return _SectionCard(
          title: 'Recent AI Trade Ideas',
          child: SizedBox(
            height: 210,
            child: Stack(
              children: [
                ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  itemCount: docs.length,
                  itemBuilder: (context, index) =>
                      _TradeHistoryTile(doc: docs[index]),
                ),
                if (docs.length > 5)
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: TextButton(
                      onPressed: () => _showAllTradesModal(context, docs),
                      child: Text('See all (${docs.length})'),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _TradeHistoryTile extends StatelessWidget {
  final QueryDocumentSnapshot<Map<String, dynamic>> doc;
  const _TradeHistoryTile({required this.doc});

  @override
  Widget build(BuildContext context) {
    final data = doc.data();
    final pair = (data['pair'] ?? '—').toString();
    final style = (data['tradeStyle'] ?? '').toString();
    final dir = (data['direction'] ?? '').toString();
    final createdAt = data['createdAt'];
    final conf = (data['confidence'] as num?)?.toDouble();
    final resultRaw = (data['result'] ?? '').toString();
    final result = resultRaw.toLowerCase();

    String when = '—';
    if (createdAt is Timestamp) {
      final dt = createdAt.toDate().toLocal();
      when = dt.toString().substring(0, 16);
    }

    final bool isWin = result == 'win';
    final bool isLoss = result == 'loss';
    final bool isBE = result == 'be' || result == 'breakeven';
    final bool isProg = result == 'in_progress';

    Color stripe;
    Color bg1;
    Color bg2;
    if (isWin) {
      stripe = const Color(0xFF22C55E);
      bg1 = const Color(0xFF022C22);
      bg2 = const Color(0xFF0F172A);
    } else if (isLoss) {
      stripe = const Color(0xFFEF4444);
      bg1 = const Color(0xFF2B0B10);
      bg2 = const Color(0xFF111827);
    } else if (isBE || isProg) {
      stripe = const Color(0xFFF59E0B);
      bg1 = const Color(0xFF2B1A06);
      bg2 = const Color(0xFF111827);
    } else {
      stripe = const Color(0xFF38BDF8);
      bg1 = const Color(0xFF0B1120);
      bg2 = const Color(0xFF020617);
    }

    return InkWell(
      onTap: () {
        final rawMarket = data['market'];
        final market = rawMarket is Map<String, dynamic>
            ? Map<String, dynamic>.from(rawMarket)
            : <String, dynamic>{};

        final fundamentals = (data['fundamentals'] ?? '').toString();
        final tradeRaw = (data['tradeRaw'] ?? '').toString();

        Map<String, dynamic>? tradeFromHistory;
        if (data['trade'] is Map) {
          tradeFromHistory = Map<String, dynamic>.from(
            data['trade'] as Map<Object?, Object?>,
          );
        }

        final tradeResult = (data['result'] ?? '').toString();

        _showAiTradeIdeaModal(
          context: context,
          pair: pair,
          tradeStyle: style,
          market: market,
          fundamentals: fundamentals,
          tradeRaw: tradeRaw,
          tradeFromHistory: tradeFromHistory,
          tradeDocId: doc.id,
          existingResult: tradeResult,
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [bg1, bg2],
          ),
          border: Border.all(color: Colors.white.withOpacity(0.06)),
        ),
        child: Row(
          children: [
            Container(
              width: 4,
              height: 70,
              decoration: BoxDecoration(
                color: stripe,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            pair,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.4,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        if (resultRaw.isNotEmpty)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(999),
                              color: stripe.withOpacity(0.18),
                              border: Border.all(
                                color: stripe.withOpacity(0.6),
                              ),
                            ),
                            child: Text(
                              resultRaw.toUpperCase(),
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        if (style.isNotEmpty)
                          _TinyPill(text: style.toUpperCase()),
                        if (dir.isNotEmpty)
                          _TinyPill(text: 'Dir: ${dir.toUpperCase()}'),
                        if (conf != null)
                          _TinyPill(text: 'Conf: ${fmtPct(conf)}'),
                      ],
                    ),
                    const SizedBox(height: 4),
                    if (when != '—')
                      Text(
                        when,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.white60,
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(right: 10),
              child: Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14,
                color: Colors.white54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void _showAllTradesModal(
  BuildContext context,
  List<QueryDocumentSnapshot<Map<String, dynamic>>> docs,
) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Theme.of(context).cardColor,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (context) {
      final modalHeight = MediaQuery.of(context).size.height * 0.75;
      return SizedBox(
        height: modalHeight,
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 40),
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                itemCount: docs.length,
                itemBuilder: (context, i) => _TradeHistoryTile(doc: docs[i]),
              ),
            ),
            Positioned(
              top: 8,
              right: 16,
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black26,
                  ),
                  padding: const EdgeInsets.all(6),
                  child: const Icon(Icons.close, color: Colors.white, size: 20),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}

/* ─────────────  STATS  ───────────── */

class _AiTradesStatsCard extends StatelessWidget {
  const _AiTradesStatsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid;

    if (uid == null) {
      return const SizedBox(); // User not logged in
    }

    final query = FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('ai_trade_ideas')
        .orderBy('createdAtLocal', descending: true)
        .limit(500); // <-- properly chained

    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: query.snapshots(),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const _SectionCard(
            title: 'AI Trades Dashboard',
            child: _Skeleton(height: 54),
          );
        }
        if (snap.hasError) {
          return _SectionCard(
            title: 'AI Trades Dashboard',
            child: Text(
              'Error: ${snap.error}',
              style: const TextStyle(color: Colors.redAccent),
            ),
          );
        }

        final docs = snap.data?.docs ?? [];
        if (docs.isEmpty) {
          return const _SectionCard(
            title: 'AI Trades Dashboard',
            child: Text('No trades yet.'),
          );
        }

        int total = docs.length;
        int checked = 0;
        int wins = 0;
        int losses = 0;
        int breakevens = 0;
        int inProgress = 0;

        double confSum = 0;
        int confCount = 0;

        for (final d in docs) {
          final data = d.data();
          final result = (data['result'] ?? '').toString().toLowerCase();
          if (result.isNotEmpty) {
            checked++;
            if (result == 'win') wins++;
            if (result == 'loss') losses++;
            if (result == 'be' || result == 'breakeven') breakevens++;
            if (result == 'in_progress') inProgress++;
          }

          final conf = (data['confidence'] as num?)?.toDouble();
          if (conf != null) {
            confSum += conf;
            confCount++;
          }
        }

        final winRate = checked == 0 ? 0.0 : wins / checked;
        final avgConf = confCount == 0 ? null : (confSum / confCount);

        return _SectionCard(
          title: 'AI Trades Dashboard',
          child: SizedBox(
            height: 55,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _StatBox(
                    icon: Icons.list_alt_rounded,
                    label: 'Total trades',
                    value: '$total',
                    color: const Color(0xFF38BDF8),
                  ),
                  const SizedBox(width: 10),
                  _StatBox(
                    icon: Icons.fact_check_rounded,
                    label: 'Checked',
                    value: '$checked',
                    color: const Color(0xFF8B5CF6),
                  ),
                  const SizedBox(width: 10),
                  _StatBox(
                    icon: Icons.trending_up_rounded,
                    label: 'Wins',
                    value: '$wins',
                    color: const Color(0xFF22C55E),
                  ),
                  const SizedBox(width: 10),
                  _StatBox(
                    icon: Icons.trending_down_rounded,
                    label: 'Losses',
                    value: '$losses',
                    color: const Color(0xFFEF4444),
                  ),
                  const SizedBox(width: 10),
                  _StatBox(
                    icon: Icons.horizontal_rule_rounded,
                    label: 'Breakeven',
                    value: '$breakevens',
                    color: const Color(0xFFF59E0B),
                  ),
                  const SizedBox(width: 10),
                  _StatBox(
                    icon: Icons.timelapse_rounded,
                    label: 'In progress',
                    value: '$inProgress',
                    color: const Color(0xFFF59E0B),
                  ),
                  const SizedBox(width: 10),
                  _StatBox(
                    icon: Icons.speed_rounded,
                    label: 'Win rate',
                    value: checked == 0 ? '—' : fmtPct(winRate),
                    color: const Color(0xFF06B6D4),
                  ),
                  const SizedBox(width: 10),
                  _StatBox(
                    icon: Icons.bolt_rounded,
                    label: 'Avg conf.',
                    value: avgConf == null ? '—' : fmtPct(avgConf),
                    color: const Color(0xFF6366F1),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _StatBox extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatBox({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: color.withOpacity(0.12),
        border: Border.all(color: color.withOpacity(0.6)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 22, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 10, color: Colors.white70),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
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

/* ─────────────────────  FLOW  ───────────────────── */

String stripMd(String s) {
  if (s.isEmpty) return s;
  var out = s;
  out = out.replaceAll(RegExp(r'(\*\*|\*|__)'), '');
  out = out.replaceAll('`', '');
  out = out.replaceAll(RegExp(r'^\s{0,3}#{1,6}\s*', multiLine: true), '');
  out = out.replaceAll(RegExp(r'^\s*[-*+]\s+', multiLine: true), '• ');
  out = out.replaceAll(RegExp(r'\n{3,}'), '\n\n');
  out = out.replaceAll(RegExp(r'[ \t]+$', multiLine: true), '');
  return out.trim();
}

String _getStrategyPrompt(String tradeStyle) {
  switch (tradeStyle.toLowerCase()) {
    case 'scalp':
      return '''
Use short-term proven strategies for scalping:
- Breakouts during session open
- VWAP bounces
- Smart Money Concepts (liquidity sweeps, order blocks)
Return a high-conviction entry with tight SL and short TP.
''';
    case 'day':
      return '''
Use intraday momentum strategies:
- EMA pullback (9 EMA and 21 EMA)
- Support/resistance flip zones
- MACD and RSI divergence
Keep SL tight and TP near next major structure.
''';
    case 'swing':
    default:
      return '''
Use swing trading strategies:
- Break and retest of structure
- RSI or MACD divergence
- Trendline continuation or reversal
SL should be wide enough to handle volatility, TP should target major S/R zones.
''';
  }
}

Future<void> _onPairTapped(
  BuildContext context,
  String pair,
  String tradeStyle,
) async {
  final nav = Navigator.of(context);

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => const _AiLoadingDialog(),
  );

  String? newDocId;

  try {
    final market = await _fetchMarketSnapshot(pair, tradeStyle);

    final upper = pair.toUpperCase();
    final fundRes = await fetchAiFundamentals(upper);
    final fundSummary = stripMd(fundRes.summary);

    final strategyHint = _getStrategyPrompt(tradeStyle);

    final tradeRaw = await fetchAiTradeFromMarket(
      symbol: upper,
      market: market,
      fundamentals: fundSummary,
      strategyHint: strategyHint,
    );

    Map<String, dynamic>? tradeJson;
    try {
      tradeJson = jsonDecode(tradeRaw) as Map<String, dynamic>;
    } catch (_) {}

    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid != null) {
        final docRef = await FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .collection('ai_trade_ideas')
            .add({
              'userId': uid,
              'createdAt': FieldValue.serverTimestamp(),
              'createdAtLocal': Timestamp.now(),
              'pair': upper,
              'tradeStyle': tradeStyle,
              'fundamentals': fundSummary,
              'tradeRaw': tradeRaw,
              if (tradeJson != null) 'trade': tradeJson,
              if (tradeJson != null) 'direction': tradeJson['direction'],
              if (tradeJson != null) 'entry': tradeJson['entry'],
              if (tradeJson != null) 'stop_loss': tradeJson['stop_loss'],
              if (tradeJson != null)
                'take_profit_1': tradeJson['take_profit_1'],
              if (tradeJson != null)
                'take_profit_2': tradeJson['take_profit_2'],
              if (tradeJson != null) 'confidence': tradeJson['confidence'],
              'market': {
                'latestTime': market['latestTime'],
                'latestClose': market['latestClose'],
                'prevClose': market['prevClose'],
                'change': market['change'],
                'changePct': market['changePct'],
                'tradeStyle': market['tradeStyle'],
                'candleInterval': market['candleInterval'],
                'windowHint': market['windowHint'],
                'dataSource': '',
                'candles': market['candles'],
              },
            })
            .timeout(const Duration(seconds: 12));

        newDocId = docRef.id;
      }
    } catch (_) {}

    if (!context.mounted) return;
    nav.pop(); // close loader

    _showAiTradeIdeaModal(
      context: context,
      pair: upper,
      tradeStyle: tradeStyle,
      market: market,
      fundamentals: fundSummary,
      tradeRaw: tradeRaw,
      tradeFromHistory: tradeJson,
      tradeDocId: newDocId,
      existingResult: null,
    );
  } catch (e) {
    if (context.mounted) nav.pop();
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Trade request failed: $e')));
  }
}

/* ─────────────  AI LOADING DIALOG  ───────────── */

class _AiLoadingDialog extends StatelessWidget {
  const _AiLoadingDialog();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 260,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        decoration: BoxDecoration(
          color: const Color(0xFF020617),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white.withOpacity(0.12)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.6),
              blurRadius: 30,
              offset: const Offset(0, 18),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [Color(0xFF22C55E), Color(0xFF0EA5E9)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF22C55E).withOpacity(0.6),
                    blurRadius: 12,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: const Icon(
                Icons.auto_awesome,
                color: Colors.white,
                size: 22,
              ),
            ),
            const SizedBox(width: 14),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'AI is analysing…',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Fetching market data and building your trade plan.',
                    style: TextStyle(fontSize: 11, color: Colors.white70),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ],
        ),
      ),
    );
  }
}

/* ─────────────────  MARKET SNAPSHOT  ───────────────── */

Future<Map<String, dynamic>> _fetchMarketSnapshot(
  String pair,
  String tradeStyle,
) async {
  if (_twelveDataKey.isEmpty) throw StateError('API key is empty.');

  final base = pair.substring(0, 3).toUpperCase();
  final quote = pair.substring(3).toUpperCase();

  String interval;
  int maxPoints;
  String windowHint;

  // ✅ Pull more bars for better analysis context
  switch (tradeStyle) {
    case 'scalp':
      interval = '1min';
      maxPoints = 350; // was 150
      windowHint = 'Scalp: 1-minute candles, ~350 bars.';
      break;
    case 'day':
      interval = '15min';
      maxPoints = 350; // was 200
      windowHint = 'Day: 15-minute candles, ~350 bars.';
      break;
    case 'swing':
    default:
      interval = '1h';
      maxPoints = 500; // was 200
      windowHint = 'Swing: 1-hour candles, ~500 bars.';
      break;
  }

  final symbol = '$base/$quote';

  final uri = Uri.https(_twelveBaseHost, '/time_series', {
    'symbol': symbol,
    'interval': interval,
    'outputsize': '$maxPoints',
    'apikey': _twelveDataKey,
  });

  final res = await http.get(uri).timeout(const Duration(seconds: 20));
  if (res.statusCode != 200)
    throw Exception('Network error (${res.statusCode}).');

  final data = jsonDecode(res.body) as Map<String, dynamic>;
  if (data['status'] == 'error') {
    throw Exception(data['message']?.toString() ?? 'Data error.');
  }
  if (data['Note'] != null) throw Exception('Rate limit. Try again later.');
  if (data['Information'] != null) throw Exception('Provider info.');

  final values = data['values'];
  if (values is! List || values.isEmpty) {
    throw Exception('No market data returned.');
  }

  final candles =
      values
          .whereType<Map>()
          .map((raw) => Map<String, dynamic>.from(raw))
          .where((c) => c['datetime'] != null)
          .toList()
        ..sort(
          (a, b) =>
              a['datetime'].toString().compareTo(b['datetime'].toString()),
        );

  if (candles.isEmpty) throw Exception('No data returned.');

  final int startIndex = candles.length > maxPoints
      ? candles.length - maxPoints
      : 0;
  final window = candles.sublist(startIndex);

  final latest = window.last;
  final prev = window.length >= 2 ? window[window.length - 2] : window.first;
  final latestTime = latest['datetime'].toString();

  double _p(String key, Map<String, dynamic> m) {
    return double.tryParse(m[key]?.toString() ?? '') ?? 0.0;
  }

  final close = _p('close', latest);
  final prevClose = _p('close', prev);
  final change = close - prevClose;
  final changePct = prevClose == 0 ? 0.0 : change / prevClose;

  final chartCandles = window.map((c) {
    return {
      'time': c['datetime'],
      'open': _p('open', c),
      'high': _p('high', c),
      'low': _p('low', c),
      'close': _p('close', c),
    };
  }).toList();

  return {
    'pair': pair,
    'base': base,
    'quote': quote,
    'latestTime': latestTime,
    'latestClose': close,
    'prevClose': prevClose,
    'change': change,
    'changePct': changePct,
    'candles': chartCandles,
    'tradeStyle': tradeStyle,
    'candleInterval': interval,
    'windowHint': windowHint, // ✅ no source mentions
    'dataSource': '', // ✅ not shown
  };
}

/* ───────────────  UPDATE RESULT + ANALYZE OUTCOME  ─────────────── */

Future<void> _updateTradeResult(
  BuildContext context,
  String docId,
  String result,
) async {
  try {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return; // okay for Future<void>

    await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('ai_trade_ideas')
        .doc(docId)
        .set({
          'userId': uid,
          'updatedAt': FieldValue.serverTimestamp(),
          'result': result,
          'resultUpdatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
  } catch (e) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Failed to update result: $e')));
  }
}

Future<String?> _analyzeTradeNow(
  BuildContext context,
  String pair,
  String tradeStyle,
  Map<String, dynamic>? trade,
  String? tradeDocId,
) async {
  if (trade == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('No trade details to analyze.')),
    );
    return null;
  }

  final nav = Navigator.of(context);
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => const Center(child: CircularProgressIndicator()),
  );

  try {
    final market = await _fetchMarketSnapshot(pair, tradeStyle);
    nav.pop();

    final allCandles = List<Map<String, dynamic>>.from(
      (market['candles'] ?? []),
    );

    final sl = (trade['stop_loss'] as num?)?.toDouble();
    final tp1 = (trade['take_profit_1'] as num?)?.toDouble();
    final dir = (trade['direction'] ?? '').toString().toLowerCase();

    if (sl == null || tp1 == null || dir.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Incomplete trade data (SL/TP1/direction).'),
        ),
      );
      return null;
    }

    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return null; // explicitly return null for Future<String?>

    DateTime? tradeTimeUtc = _parseAnyTime(trade['timestamp'])?.toUtc();

    if (tradeTimeUtc == null && tradeDocId != null) {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('ai_trade_ideas')
          .doc(tradeDocId)
          .get();

      final createdAt = doc.data()?['createdAt'];
      if (createdAt is Timestamp) tradeTimeUtc = createdAt.toDate().toUtc();
    }

    if (tradeTimeUtc == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Trade time not found.')));
      return null; // explicitly return null
    }

    // ✅ Filter candles after (or at) trade time
    final relevantCandles = allCandles.where((candle) {
      final candleTime = _parseAnyTime(candle['time'])?.toUtc();
      if (candleTime == null) return false;
      return !candleTime.isBefore(tradeTimeUtc!);
    }).toList();

    if (relevantCandles.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No price data after trade time.')),
      );
      return null;
    }

    final bool isBuy = dir == 'buy';

    String decideSameCandle({
      required double open,
      required double sl,
      required double tp,
      required bool isBuy,
    }) {
      // deterministic tie-breaker: nearest level from open
      if (isBuy) {
        if (open <= sl) return 'loss';
        if (open >= tp) return 'win';
        final dTp = (tp - open).abs();
        final dSl = (open - sl).abs();
        return dTp <= dSl ? 'win' : 'loss';
      } else {
        if (open >= sl) return 'loss';
        if (open <= tp) return 'win';
        final dTp = (open - tp).abs();
        final dSl = (sl - open).abs();
        return dTp <= dSl ? 'win' : 'loss';
      }
    }

    String verdict =
        'Trade is still in progress — neither TP nor SL has been hit.';
    String autoResult = 'in_progress';

    for (final candle in relevantCandles) {
      final high = (candle['high'] as num?)?.toDouble();
      final low = (candle['low'] as num?)?.toDouble();
      final open = (candle['open'] as num?)?.toDouble();
      if (high == null || low == null || open == null) continue;

      if (isBuy) {
        final slHit = low <= sl;
        final tpHit = high >= tp1;
        if (slHit && tpHit) {
          autoResult = decideSameCandle(
            open: open,
            sl: sl,
            tp: tp1,
            isBuy: true,
          );
          verdict = autoResult == 'win'
              ? 'TP was hit before SL (same candle) → WIN.'
              : 'SL was hit before TP (same candle) → LOSS.';
          break;
        } else if (tpHit) {
          autoResult = 'win';
          verdict = 'TP was hit before SL → WIN.';
          break;
        } else if (slHit) {
          autoResult = 'loss';
          verdict = 'SL was hit before TP → LOSS.';
          break;
        }
      } else {
        final slHit = high >= sl;
        final tpHit = low <= tp1;
        if (slHit && tpHit) {
          autoResult = decideSameCandle(
            open: open,
            sl: sl,
            tp: tp1,
            isBuy: false,
          );
          verdict = autoResult == 'win'
              ? 'TP was hit before SL (same candle) → WIN.'
              : 'SL was hit before TP (same candle) → LOSS.';
          break;
        } else if (tpHit) {
          autoResult = 'win';
          verdict = 'TP was hit before SL → WIN.';
          break;
        } else if (slHit) {
          autoResult = 'loss';
          verdict = 'SL was hit before TP → LOSS.';
          break;
        }
      }
    }

    if (tradeDocId != null) {
      await _updateTradeResult(context, tradeDocId, autoResult);
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Outcome analysis'),
        content: Text(verdict),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );

    return autoResult;
  } catch (e) {
    nav.pop();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Outcome analysis failed: $e')));
    return null;
  }
}

/* ─────────────────  MODAL  ───────────────── */

void _showAiTradeIdeaModal({
  required BuildContext context,
  required String pair,
  required String tradeStyle,
  required Map<String, dynamic> market,
  required String fundamentals,
  required String tradeRaw,
  Map<String, dynamic>? tradeFromHistory,
  String? tradeDocId,
  String? existingResult,
}) {
  Map<String, dynamic>? trade = tradeFromHistory;
  if (trade == null) {
    try {
      trade = jsonDecode(tradeRaw) as Map<String, dynamic>;
    } catch (_) {}
  }

  final last = (market['latestClose'] as num?)?.toDouble();
  final change = (market['change'] as num?)?.toDouble();
  final changePct = (market['changePct'] as num?)?.toDouble();
  final interval = (market['candleInterval'] ?? '').toString();
  final windowHint = (market['windowHint'] ?? '').toString();
  final latestTime = (market['latestTime'] ?? '').toString();

  final rawCandles = (market['candles'] as List?) ?? const [];
  final List<Map<String, dynamic>> parsedCandles = rawCandles
      .map((row) => Map<String, dynamic>.from(row as Map))
      .toList();

  final double? entry = trade != null
      ? (trade['entry'] as num?)?.toDouble()
      : null;
  final double? sl = trade != null
      ? (trade['stop_loss'] as num?)?.toDouble()
      : null;
  final double? tp1 = trade != null
      ? (trade['take_profit_1'] as num?)?.toDouble()
      : null;
  final double? tp2 = trade != null
      ? (trade['take_profit_2'] as num?)?.toDouble()
      : null;
  final double? conf = trade != null
      ? (trade['confidence'] as num?)?.toDouble()
      : null;

  final String direction = (trade?['direction'] ?? '').toString();

  String priceLine = 'Last price: ${fmt3(last)}';
  if (change != null && changePct != null) {
    priceLine +=
        '  (${change >= 0 ? '+' : ''}${fmt3(change)} | ${fmtPct(changePct)})';
  }

  String tradeStyleLabel = tradeStyle.isEmpty
      ? ''
      : '${tradeStyle[0].toUpperCase()}${tradeStyle.substring(1)}';

  final prettyFundamentals = _formatFundamentalsForUi(fundamentals);

  showModalBottomSheet(
    context: context,
    showDragHandle: true,
    backgroundColor: Theme.of(context).cardColor,
    builder: (_) {
      String? copiedLevel;
      String resultLocal = _normalizeResult(existingResult);

      return StatefulBuilder(
        builder: (context, setState) {
          final r = _normalizeResult(resultLocal);
          final bool isW = _isWin(r);
          final bool isL = _isLoss(r);
          final Color badgeColor = isW
              ? const Color(0xFF22C55E)
              : isL
              ? const Color(0xFFEF4444)
              : const Color(0xFFF59E0B);
          final String badgeText = isW
              ? 'WIN'
              : isL
              ? 'LOSS'
              : 'IN PROGRESS';

          return Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'AI Trade Idea • $pair',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),

                  // ✅ No "source" chip
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: [
                      if (tradeStyleLabel.isNotEmpty)
                        _Pill(text: tradeStyleLabel),
                      if (interval.isNotEmpty)
                        _Pill(text: 'Interval: $interval'),
                    ],
                  ),

                  const SizedBox(height: 4),
                  Text(
                    priceLine,
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  if (windowHint.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      windowHint,
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 11,
                      ),
                    ),
                  ],
                  if (latestTime.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      'Latest candle: $latestTime',
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 11,
                      ),
                    ),
                  ],

                  const SizedBox(height: 12),

                  _SoftCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                pair,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            if (direction.trim().isNotEmpty)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(999),
                                  color: (direction.toLowerCase() == 'buy')
                                      ? Colors.greenAccent.withOpacity(0.18)
                                      : Colors.redAccent.withOpacity(0.18),
                                ),
                                child: Text(
                                  direction.toUpperCase(),
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(999),
                                color: badgeColor.withOpacity(0.18),
                                border: Border.all(
                                  color: badgeColor.withOpacity(0.70),
                                ),
                              ),
                              child: Text(
                                badgeText,
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        if (conf != null)
                          Text(
                            'AI confidence: ${fmtPct(conf)}',
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.white60,
                            ),
                          ),
                        if (entry != null) ...[
                          const SizedBox(height: 6),
                          const Text(
                            'Entry',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.white54,
                            ),
                          ),
                          Text(
                            fmt5(entry),
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                            ),
                          ),
                        ],
                        const SizedBox(height: 10),

                        if (trade != null) ...[
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              _LevelCard(
                                label: 'SL',
                                value: fmt5(sl),
                                color: Colors.redAccent,
                                isCopied: copiedLevel == 'SL',
                                onCopy: () async {
                                  await Clipboard.setData(
                                    ClipboardData(text: fmt3(sl)),
                                  );
                                  setState(() => copiedLevel = 'SL');
                                  Future.delayed(
                                    const Duration(seconds: 1),
                                    () {
                                      if (Navigator.of(context).mounted) {
                                        setState(() => copiedLevel = null);
                                      }
                                    },
                                  );
                                },
                              ),
                              _LevelCard(
                                label: 'TP 1',
                                value: fmt5(tp1),
                                color: Colors.greenAccent,
                                isCopied: copiedLevel == 'TP1',
                                onCopy: () async {
                                  await Clipboard.setData(
                                    ClipboardData(text: fmt3(tp1)),
                                  );
                                  setState(() => copiedLevel = 'TP1');
                                  Future.delayed(
                                    const Duration(seconds: 1),
                                    () {
                                      if (Navigator.of(context).mounted) {
                                        setState(() => copiedLevel = null);
                                      }
                                    },
                                  );
                                },
                              ),
                              // ─── START OF CHANGE ───

                              // Original _LevelCard TP2
                              _LevelCard(
                                label: 'TP 2',
                                value: fmt5(tp2),
                                color: Colors.greenAccent.withOpacity(0.8),
                                isCopied: copiedLevel == 'TP2',
                                onCopy: () async {
                                  await Clipboard.setData(
                                    ClipboardData(text: fmt3(tp2)),
                                  );
                                  setState(() => copiedLevel = 'TP2');
                                  Future.delayed(
                                    const Duration(seconds: 1),
                                    () {
                                      if (Navigator.of(context).mounted) {
                                        setState(() => copiedLevel = null);
                                      }
                                    },
                                  );
                                },
                              ),

                              // ─── MOVED Analyze outcome button HERE ───
                              if (trade != null)
                                OutlinedButton.icon(
                                  icon: const Icon(Icons.trending_up),
                                  label: const Text('Analyze outcome'),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor:
                                        Colors.white, // text & icon color
                                    side: const BorderSide(
                                      color: Colors.white,
                                      width: 1.5, // visible rectangle border
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 21,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  onPressed: () async {
                                    final auto = await _analyzeTradeNow(
                                      context,
                                      pair,
                                      tradeStyle,
                                      trade,
                                      tradeDocId,
                                    );
                                    if (auto != null)
                                      setState(() => resultLocal = auto);
                                  },
                                ),

                              // ─── END OF CHANGE ───

                              // Leave the rest (closing brackets, SizedBox, etc.) as-is
                            ],
                          ),
                          const SizedBox(height: 12),
                        ],

                        if (parsedCandles.isNotEmpty) ...[
                          _CandlesChart(
                            candles: parsedCandles,
                            entry: entry,
                            sl: sl,
                            tp1: tp1,
                            tp2: tp2,
                            candleInterval: interval,
                            direction: direction, // ✅ BUY/SELL arrow
                            markEntryOnLastCandle: true,
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Recent candles (latest on the right).',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.white54,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),
                  const Text(
                    'Fundamental view',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  _SoftCard(
                    child: _FundamentalsRichText(text: prettyFundamentals),
                  ),

                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton.icon(
                        icon: Icon(
                          copiedLevel == 'ALL' ? Icons.check : Icons.copy,
                          color: Colors.white,
                          size: 16,
                        ),
                        label: Text(
                          copiedLevel == 'ALL' ? 'Copied' : 'Copy all',
                          style: const TextStyle(color: Colors.white),
                        ),
                        onPressed: () async {
                          final buffer = StringBuffer()
                            ..writeln('Pair: $pair')
                            ..writeln(priceLine)
                            ..writeln()
                            ..writeln('Fundamentals:')
                            ..writeln(prettyFundamentals)
                            ..writeln()
                            ..writeln('Trade:')
                            ..writeln(
                              trade != null ? jsonEncode(trade) : tradeRaw,
                            );

                          await Clipboard.setData(
                            ClipboardData(text: buffer.toString()),
                          );
                          setState(() => copiedLevel = 'ALL');
                          Future.delayed(const Duration(seconds: 1), () {
                            if (Navigator.of(context).mounted) {
                              setState(() => copiedLevel = null);
                            }
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

/* ──────────────────────────  FUNDAMENTALS  ────────────────────────── */

String _formatFundamentalsForUi(String input) {
  var s = input.trim();

  // Convert bullets to 🔹
  final lines = s.split('\n');
  final out = <String>[];
  for (var line in lines) {
    var t = line.trimRight();
    t = t.replaceFirst(RegExp(r'^\s*[•\-\*]\s+'), '🔹 ');

    // sentiment emojis
    t = t.replaceAllMapped(
      RegExp(r'\bBullish\b', caseSensitive: false),
      (m) => t.contains('🟢') ? m.group(0)! : '🟢 Bullish',
    );
    t = t.replaceAllMapped(
      RegExp(r'\bBearish\b', caseSensitive: false),
      (m) => t.contains('🔴') ? m.group(0)! : '🔴 Bearish',
    );
    t = t.replaceAllMapped(
      RegExp(r'\bNeutral\b', caseSensitive: false),
      (m) => t.contains('🟡') ? m.group(0)! : '🟡 Neutral',
    );

    // Normalize markdown headings a bit
    if (t.startsWith('#')) {
      t = t.replaceAll(RegExp(r'^#+\s*'), '').trim();
      if (t.isNotEmpty) t = '$t:'; // force heading style
    }

    out.add(t);
  }

  return out.join('\n').trim();
}

Color _headingColorFor(String heading) {
  const palette = <Color>[
    Color(0xFF22C55E),
    Color(0xFF38BDF8),
    Color(0xFFF59E0B),
    Color(0xFF8B5CF6),
    Color(0xFFFB7185),
  ];
  final idx = heading.trim().hashCode.abs() % palette.length;
  return palette[idx];
}

class _FundamentalsRichText extends StatelessWidget {
  final String text;
  const _FundamentalsRichText({required this.text});

  @override
  Widget build(BuildContext context) {
    const baseStyle = TextStyle(
      color: Colors.white70,
      fontSize: 13,
      height: 1.35,
    );

    final lines = text.split('\n');
    final spans = <TextSpan>[];

    for (final raw in lines) {
      final line = raw.trimRight();
      if (line.trim().isEmpty) {
        spans.add(const TextSpan(text: '\n'));
        continue;
      }

      final trimmed = line.trim();

      // headings like: "Macro Drivers" (no colon)
      final normalized = _normHeading(trimmed.replaceAll('▸', '').trim());
      if (_fundHeadingColors.containsKey(normalized)) {
        final col = _fundHeadingColors[normalized]!;
        spans.add(
          TextSpan(
            text: '▸ ${trimmed.replaceAll(RegExp(r'[:\-]+$'), '')}\n',
            style: baseStyle.copyWith(
              color: col,
              fontWeight: FontWeight.w900,
              fontSize: 14,
            ),
          ),
        );
        continue;
      }

      // "Heading: rest"
      final bool isBullet = trimmed.startsWith('🔹');
      if (!isBullet && trimmed.contains(':')) {
        final idx = trimmed.indexOf(':');
        final left = trimmed.substring(0, idx).trim();
        final right = trimmed.substring(idx + 1).trim();

        final leftNorm = _normHeading(left);
        final col = _fundHeadingColors[leftNorm] ?? _headingColorFor(left);

        if (left.isNotEmpty && left.length <= 40) {
          spans.add(
            TextSpan(
              text: '▸ $left: ',
              style: baseStyle.copyWith(
                color: col,
                fontWeight: FontWeight.w900,
                fontSize: 14,
              ),
            ),
          );
          spans.add(TextSpan(text: '$right\n', style: baseStyle));
          continue;
        }
      }

      spans.add(TextSpan(text: '$trimmed\n', style: baseStyle));
    }

    return RichText(text: TextSpan(children: spans));
  }
}

// --- fundamentals heading styling ---
String _normHeading(String s) {
  final lower = s.toLowerCase().trim();
  final cleaned = lower.replaceAll(RegExp(r'[^a-z0-9\s]'), ' ');
  return cleaned.replaceAll(RegExp(r'\s+'), ' ').trim();
}

const Map<String, Color> _fundHeadingColors = {
  'macro drivers': Color(0xFF38BDF8),
  'market tone': Color(0xFF22C55E),
  'watch levels': Color(0xFFF59E0B),
  'event risks': Color(0xFFFB7185),
  'bias': Color(0xFF8B5CF6),
};

/* ──────────────────────────  REUSABLE UI  ────────────────────────── */

class _SectionCard extends StatelessWidget {
  final String title;
  final Widget child;
  final Widget? trailing;
  const _SectionCard({required this.title, required this.child, this.trailing});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark
        ? Colors.white.withOpacity(0.03)
        : Colors.black.withOpacity(0.02);
    final border = isDark
        ? Colors.white.withOpacity(0.06)
        : Colors.black.withOpacity(0.06);

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: bg,
        border: Border.all(color: border),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      color: Colors.greenAccent,
                    ),
                  ),
                ),
                if (trailing != null) trailing!,
              ],
            ),
            DefaultTextStyle.merge(
              style: TextStyle(color: cs.onSurface.withOpacity(0.95)),
              child: child,
            ),
          ],
        ),
      ),
    );
  }
}

class _SoftCard extends StatelessWidget {
  final Widget child;
  const _SoftCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white.withOpacity(0.04),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: child,
    );
  }
}

class _Pill extends StatelessWidget {
  final String text;
  const _Pill({required this.text});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white24),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 12, color: Colors.white),
      ),
    );
  }
}

class _TinyPill extends StatelessWidget {
  final String text;
  const _TinyPill({required this.text});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: Colors.white.withOpacity(0.08),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 11, color: Colors.white),
      ),
    );
  }
}

class _Skeleton extends StatelessWidget {
  final double height;
  const _Skeleton({required this.height});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white.withOpacity(0.06),
      ),
    );
  }
}

/* ─────────────────────  LEVEL CARD  ───────────────────── */

class _LevelCard extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback onCopy;
  final Color color;
  final bool isCopied;

  const _LevelCard({
    super.key,
    required this.label,
    required this.value,
    required this.onCopy,
    required this.color,
    this.isCopied = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: color.withOpacity(0.12),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(fontSize: 11, color: Colors.white70),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: isCopied
                ? const Icon(Icons.check, size: 16, color: Colors.white)
                : const Icon(Icons.copy, size: 16, color: Colors.white),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            onPressed: onCopy,
          ),
        ],
      ),
    );
  }
}

/* ─────────────────────  CANDLE CHART  ───────────────────── */

class _CandlesChart extends StatelessWidget {
  final List<Map<String, dynamic>> candles;
  final double? entry;
  final double? sl;
  final double? tp1;
  final double? tp2;

  final String candleInterval;
  final String direction;

  // mark last candle as "analysis/entry candle"
  final bool markEntryOnLastCandle;

  const _CandlesChart({
    required this.candles,
    required this.entry,
    required this.sl,
    required this.tp1,
    required this.tp2,
    required this.candleInterval,
    required this.direction,
    this.markEntryOnLastCandle = true,
  });

  @override
  Widget build(BuildContext context) {
    final ordered = List<Map<String, dynamic>>.from(candles);
    ordered.sort(
      (a, b) =>
          (a['time'] ?? '').toString().compareTo((b['time'] ?? '').toString()),
    );

    // ✅ show more candles on chart but keep readable
    final int maxBarsOnChart = candleInterval == '1min'
        ? 120
        : candleInterval == '15min'
        ? 110
        : 150;

    final slice = ordered.length > maxBarsOnChart
        ? ordered.sublist(ordered.length - maxBarsOnChart)
        : ordered;

    return Container(
      width: double.infinity,
      height: 245,
      margin: const EdgeInsets.only(top: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white.withOpacity(0.03),
        border: Border.all(color: Colors.white.withOpacity(0.12)),
      ),
      child: CustomPaint(
        painter: _CandlesPainter(
          candles: slice,
          entry: entry,
          sl: sl,
          tp1: tp1,
          tp2: tp2,
          candleInterval: candleInterval,
          direction: direction,
          markEntryOnLastCandle: markEntryOnLastCandle,
        ),
      ),
    );
  }
}

class _CandlesPainter extends CustomPainter {
  final List<Map<String, dynamic>> candles;
  final double? entry;
  final double? sl;
  final double? tp1;
  final double? tp2;

  final String candleInterval;
  final String direction;
  final bool markEntryOnLastCandle;

  _CandlesPainter({
    required this.candles,
    required this.entry,
    required this.sl,
    required this.tp1,
    required this.tp2,
    required this.candleInterval,
    required this.direction,
    required this.markEntryOnLastCandle,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (candles.isEmpty) return;

    // more bottom room + anti-overlap
    const double xAxisSpace = 26.0;
    final plotHeight = size.height - xAxisSpace;

    final List<double> values = [];
    for (final m in candles) {
      final o = (m['open'] as num?)?.toDouble();
      final h = (m['high'] as num?)?.toDouble();
      final l = (m['low'] as num?)?.toDouble();
      final c = (m['close'] as num?)?.toDouble();
      if (o != null) values.add(o);
      if (h != null) values.add(h);
      if (l != null) values.add(l);
      if (c != null) values.add(c);
    }

    void addIf(double? v) {
      if (v != null) values.add(v);
    }

    addIf(entry);
    addIf(sl);
    addIf(tp1);
    addIf(tp2);

    if (values.isEmpty) return;

    double minPrice = values.reduce((a, b) => a < b ? a : b);
    double maxPrice = values.reduce((a, b) => a > b ? a : b);
    if (minPrice == maxPrice) {
      minPrice -= 0.0001;
      maxPrice += 0.0001;
    }
    final range = maxPrice - minPrice;

    double yFor(double v) {
      final norm = (v - minPrice) / range;
      return plotHeight - norm * plotHeight;
    }

    final candleWidth = size.width / candles.length;

    final wickPaint = Paint()
      ..strokeWidth = 1.2
      ..color = Colors.white.withOpacity(0.6);

    final bullPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = Colors.greenAccent.withOpacity(0.85);

    final bearPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = Colors.redAccent.withOpacity(0.85);

    final latestBorderPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = Colors.white;

    // candles
    for (int i = 0; i < candles.length; i++) {
      final m = candles[i];
      final o = (m['open'] as num?)?.toDouble();
      final h = (m['high'] as num?)?.toDouble();
      final l = (m['low'] as num?)?.toDouble();
      final c = (m['close'] as num?)?.toDouble();
      if (o == null || h == null || l == null || c == null) continue;

      final xCenter = candleWidth * (i + 0.5);

      final yHigh = yFor(h);
      final yLow = yFor(l);
      final yOpen = yFor(o);
      final yClose = yFor(c);

      canvas.drawLine(Offset(xCenter, yHigh), Offset(xCenter, yLow), wickPaint);

      final bool bull = c >= o;
      final top = bull ? yClose : yOpen;
      final bottom = bull ? yOpen : yClose;
      final rect = Rect.fromLTRB(
        xCenter - candleWidth * 0.28,
        top,
        xCenter + candleWidth * 0.28,
        bottom,
      );

      canvas.drawRect(rect, bull ? bullPaint : bearPaint);

      if (i == candles.length - 1) {
        canvas.drawRect(rect.inflate(2), latestBorderPaint);
      }
    }

    // ✅ Entry arrow = LAST candle, BUY=up, SELL=down, no ball
    if (markEntryOnLastCandle && candles.isNotEmpty) {
      final isBuy = direction.toLowerCase() == 'buy';
      final isSell = direction.toLowerCase() == 'sell';

      final i = candles.length - 1;
      final m = candles[i];
      final h = (m['high'] as num?)?.toDouble();
      final l = (m['low'] as num?)?.toDouble();

      if (h != null && l != null) {
        final xCenter = candleWidth * (i + 0.5);
        final yHigh = yFor(h);
        final yLow = yFor(l);

        final paint = Paint()
          ..style = PaintingStyle.fill
          ..color =
              (isBuy
                      ? Colors.greenAccent
                      : isSell
                      ? Colors.redAccent
                      : Colors.blueAccent)
                  .withOpacity(0.95);

        if (isBuy) {
          // arrow UP below candle
          final baseY = (yLow + 18).clamp(10.0, plotHeight - 6.0);
          final tipY = (baseY - 12).clamp(6.0, plotHeight - 10.0);

          final path = Path()
            ..moveTo(xCenter, tipY)
            ..lineTo(xCenter - 7, baseY)
            ..lineTo(xCenter + 7, baseY)
            ..close();
          canvas.drawPath(path, paint);
        } else {
          // arrow DOWN above candle (default for sell/unknown)
          final baseY = (yHigh - 18).clamp(6.0, plotHeight - 10.0);
          final tipY = (baseY + 12).clamp(10.0, plotHeight - 6.0);

          final path = Path()
            ..moveTo(xCenter, tipY)
            ..lineTo(xCenter - 7, baseY)
            ..lineTo(xCenter + 7, baseY)
            ..close();
          canvas.drawPath(path, paint);
        }
      }
    }

    // Levels (✅ Support/Resistance removed)
    void drawLevel(
      double? v,
      String label,
      Color color,
      double dashWidth,
      double dashGap,
    ) {
      if (v == null) return;
      final y = yFor(v);
      final paint = Paint()
        ..color = color.withOpacity(0.9)
        ..strokeWidth = 1.1;

      double x = 0;
      while (x < size.width) {
        canvas.drawLine(Offset(x, y), Offset(x + dashWidth, y), paint);
        x += dashWidth + dashGap;
      }

      final tp = TextPainter(
        text: TextSpan(
          text: label,
          style: TextStyle(
            color: color.withOpacity(0.95),
            fontSize: 10,
            fontWeight: FontWeight.w900,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: size.width);

      final offset = Offset(size.width - tp.width - 4, y - tp.height / 2);
      tp.paint(canvas, offset);
    }

    drawLevel(entry, 'Entry', Colors.blueAccent, 7, 5);
    drawLevel(sl, 'SL', Colors.redAccent, 5, 4);
    drawLevel(tp1, 'TP1', Colors.greenAccent, 5, 4);
    drawLevel(tp2, 'TP2', Colors.greenAccent.withOpacity(0.8), 5, 4);

    // X-axis time labels with overlap prevention
    final textStyle = TextStyle(color: Colors.white60, fontSize: 9);

    final desiredLabelPx = 46.0;
    final minStep = (desiredLabelPx / candleWidth).ceil().clamp(1, 30);
    final step = minStep;

    double lastRight = -999999;

    for (int i = 0; i < candles.length; i++) {
      if (i % step != 0) continue;

      final dt = _parseAnyTime(candles[i]['time'])?.toLocal();
      if (dt == null) continue;

      final label = candleInterval == '60min'
          ? '${dt.month}/${dt.day} ${dt.hour.toString().padLeft(2, '0')}:00'
          : '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';

      final tp = TextPainter(
        text: TextSpan(text: label, style: textStyle),
        textDirection: TextDirection.ltr,
      )..layout();

      final xCenter = candleWidth * (i + 0.5);
      final left = xCenter - tp.width / 2;
      final right = xCenter + tp.width / 2;

      if (left < lastRight + 6) continue;
      if (left < 0 || right > size.width) continue;

      tp.paint(canvas, Offset(left, plotHeight + 3));
      lastRight = right;
    }
  }

  @override
  bool shouldRepaint(covariant _CandlesPainter oldDelegate) {
    return oldDelegate.candles != candles ||
        oldDelegate.entry != entry ||
        oldDelegate.sl != sl ||
        oldDelegate.tp1 != tp1 ||
        oldDelegate.tp2 != tp2 ||
        oldDelegate.candleInterval != candleInterval ||
        oldDelegate.direction != direction ||
        oldDelegate.markEntryOnLastCandle != markEntryOnLastCandle;
  }
}

/* ──────────────────────────  RESULT HELPERS  ────────────────────────── */

String _normalizeResult(String? r) {
  final s = (r ?? '').trim().toLowerCase();
  if (s == 'breakeven') return 'be';
  if (s.isEmpty) return 'in_progress';
  return s;
}

bool _isWin(String r) => r == 'win';
bool _isLoss(String r) => r == 'loss';

/* ──────────────────────────  TIME PARSER  ────────────────────────── */

DateTime? _parseAnyTime(dynamic v) {
  if (v == null) return null;
  if (v is DateTime) return v;
  if (v is Timestamp) return v.toDate();

  final s = v.toString().trim();
  if (s.isEmpty) return null;

  final isoTry = DateTime.tryParse(s);
  if (isoTry != null) return isoTry;

  // Alpha style: "YYYY-MM-DD HH:mm:ss"
  if (s.contains(' ') && !s.contains('T')) {
    final iso = s.replaceFirst(' ', 'T');
    final iso2 = DateTime.tryParse(iso);
    if (iso2 != null) return iso2;
  }

  return null;
}
