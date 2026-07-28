// lib/services/ai_fundamentals.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

// ====== HARD-CODE YOUR KEYS HERE (TESTING ONLY) ======
const String _BRAVE_API_KEY = 'BSA3mqIjFfPEXztTUZfGiDAorUGv4k1';
const String _OPENAI_API_KEY = '';
// =====================================================

class AiFundamentalResult {
  final String symbol;
  final String date; // YYYY-MM-DD
  final String summary;
  final List<Map<String, String>> sources;

  AiFundamentalResult({
    required this.symbol,
    required this.date,
    required this.summary,
    this.sources = const [],
  });
}

String _today() => DateTime.now().toUtc().toIso8601String().substring(0, 10);

// Simple in-memory cache to avoid repeated calls per day
final Map<String, AiFundamentalResult> _cache = {};

Future<AiFundamentalResult> fetchAiFundamentals(String rawSymbol) async {
  final symbol = rawSymbol.toUpperCase().trim();
  final date = _today();
  final cacheKey = '$symbol@$date';

  if (_cache.containsKey(cacheKey)) return _cache[cacheKey]!;

  // 1. Search using Brave API
  final braveJson = await _braveFetch(
    '$symbol fundamental analysis today macro drivers USD yields economic calendar',
  );

  final webResults = (braveJson['web']?['results'] as List? ?? [])
      .cast<Map>()
      .map((r) => {
    'title': (r['title'] ?? '').toString(),
    'url': (r['url'] ?? '').toString(),
    'description': (r['description'] ?? '').toString(),
  })
      .toList();

  // 2. Summarize with OpenAI
  final summary = await _summarizeWithOpenAI(symbol, webResults);

  final result = AiFundamentalResult(
    symbol: symbol,
    date: date,
    summary: summary,
    sources: webResults
        .map((e) => {
      'title': e['title'] ?? '',
      'url': e['url'] ?? '',
    })
        .toList(),
  );

  _cache[cacheKey] = result;
  return result;
}

Future<Map<String, dynamic>> _braveFetch(String query) async {
  final uri = Uri.https('api.search.brave.com', '/res/v1/web/search', {
    'q': query,
    'count': '5',
    'search_lang': 'en',
    'source': 'web',
    'freshness': 'pd',
  });

  final response = await http.get(
    uri,
    headers: {
      'Accept': 'application/json',
      'X-Subscription-Token': _BRAVE_API_KEY,
    },
  );

  if (response.statusCode < 200 || response.statusCode >= 300) {
    throw Exception('Brave ${response.statusCode}: ${response.body}');
  }

  return json.decode(response.body) as Map<String, dynamic>;
}

Future<String> _summarizeWithOpenAI(
    String symbol, List<Map<String, String>> snippets) async {
  final ctx = snippets.map((s) {
    final title = s['title'] ?? '';
    final desc = s['description'] ?? '';
    final url = s['url'] ?? '';
    return '- $title\n  $desc\n  $url';
  }).join('\n');

  final prompt = '''
You are an FX fundamentals assistant. Summarize **today** (${_today()}) for $symbol.

Return concise bullet points:
• Macro drivers (rates, CPI, jobs, commodities if gold/oil).
• Market tone (risk-on/off, USD direction).
• 2–3 watch levels if applicable.
• 1–2 event risks left today (with approximate times if visible).
• One-line bias: Bullish / Bearish / Neutral with a brief reason.

Source notes:
$ctx
''';

  final uri = Uri.parse('https://api.openai.com/v1/chat/completions');
  final body = json.encode({
    'model': 'gpt-4o-mini',
    'temperature': 0.2,
    'messages': [
      {
        'role': 'system',
        'content': 'You create concise, factual FX daily briefs.',
      },
      {'role': 'user', 'content': prompt}
    ]
  });

  final response = await http.post(
    uri,
    headers: {
      'Authorization': 'Bearer $_OPENAI_API_KEY',
      'Content-Type': 'application/json',
    },
    body: body,
  );

  if (response.statusCode < 200 || response.statusCode >= 300) {
    throw Exception('OpenAI ${response.statusCode}: ${response.body}');
  }

  final jsonBody = json.decode(response.body) as Map<String, dynamic>;
  final content =
      (jsonBody['choices'] as List?)?.first?['message']?['content'] ?? '';
  return content.toString().trim().isEmpty
      ? 'No summary generated.'
      : content.toString().trim();
}

// ===================================================================
// AI: Build trade idea from market snapshot + fundamentals + strategy
// ===================================================================

Future<String> fetchAiTradeFromMarket({
  required String symbol,
  required Map<String, dynamic> market,
  required String fundamentals,
  required String strategyHint,
}) async {
  if (_OPENAI_API_KEY.isEmpty) {
    throw StateError('OpenAI key is empty in ai_fundamentals.dart');
  }

  const endpoint = 'https://api.openai.com/v1/chat/completions';
  const model = 'gpt-4o-mini';

  final systemMessage = '''
You are a professional forex analyst and risk manager.
You must return ONLY a SINGLE JSON object for a trade idea with no extra text.
Keep risk sane (not insanely tight SL, not crazy TP).
All prices must be close to the current market snapshot provided.
''';

  final inputPayload = <String, dynamic>{
    'symbol': symbol,
    'market_snapshot': market,
    'fundamentals_summary': fundamentals,
  };

  final userMessage = '''
Given this JSON input:

${jsonEncode(inputPayload)}

Use only the following type of strategy based on the current market and trade style:
$strategyHint

Return ONLY a JSON object (no markdown, no explanation) with EXACTLY this structure:

{
  "direction": "buy" | "sell",
  "entry": number,
  "stop_loss": number,
  "take_profit_1": number,
  "take_profit_2": number,
  "confidence": number,   // 0.0 to 1.0
  "reasoning": "short explanation (2-4 sentences)",
  "strategy_name": "the strategy used (e.g. Breakout, EMA Pullback)"
}

Rules:
- Use the latest close as anchor for entry (small buffer is okay).
- SL should be logically placed beyond recent swing or structure, not random.
- TP1 and TP2 should be realistic (not 1 pip, not 10000 pips).
- confidence is 0.0–1.0 based on how clean the setup + fundamentals are.
''';

  final body = jsonEncode({
    'model': model,
    'response_format': {'type': 'json_object'},
    'temperature': 0.3,
    'messages': [
      {'role': 'system', 'content': systemMessage},
      {'role': 'user', 'content': userMessage},
    ],
  });

  final response = await http.post(
    Uri.parse(endpoint),
    headers: {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $_OPENAI_API_KEY',
    },
    body: body,
  );

  if (response.statusCode != 200) {
    throw Exception('OpenAI HTTP ${response.statusCode}: ${response.body}');
  }

  final decoded = jsonDecode(response.body) as Map<String, dynamic>;
  final choices = decoded['choices'] as List?;
  if (choices == null || choices.isEmpty) {
    throw Exception('OpenAI: no choices returned');
  }

  final msg = choices[0]['message'] as Map<String, dynamic>;
  final content = msg['content'];

  if (content is String) {
    return content.trim();
  }

  if (content is Map<String, dynamic>) {
    return jsonEncode(content);
  }

  throw Exception('OpenAI: unexpected content format: $content');
}