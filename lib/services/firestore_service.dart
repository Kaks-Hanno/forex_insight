// lib/screens/read_only_page.dart
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ReadOnlyPage extends StatefulWidget {
  const ReadOnlyPage({super.key});

  @override
  State<ReadOnlyPage> createState() => _ReadOnlyPageState();
}

class _ReadOnlyPageState extends State<ReadOnlyPage> {
  String? _selectedSession; // 'london', 'newyork', 'asia', or null

  @override
  Widget build(BuildContext context) {
    final sessions = ['london', 'newyork', 'asia'];

    return Scaffold(
      appBar: AppBar(title: const Text('Forex Session Data')),
      body: Column(
        children: [
          const SizedBox(height: 10),

          // ─── Session Buttons ───
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 10,
              children: sessions.map((session) {
                final isSelected = _selectedSession == session;
                return ChoiceChip(
                  label: Text(
                    session[0].toUpperCase() + session.substring(1),
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                    ),
                  ),
                  selectedColor: Colors.greenAccent,
                  selected: isSelected,
                  onSelected: (_) => setState(() => _selectedSession = session),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 16),

          // ─── Firestore Data Display ───
          Expanded(
            child: _selectedSession == null
                ? const Center(
              child: Text(
                'Select a session to view data',
                style: TextStyle(color: Colors.white70),
              ),
            )
                : StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('forex')
                  .where('session', isEqualTo: _selectedSession)
                  .where('status', isEqualTo: 'active')
                  .orderBy('createdAt', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Text('Error: ${snapshot.error}',
                        style: const TextStyle(color: Colors.redAccent)),
                  );
                }

                final docs = snapshot.data?.docs ?? [];

                if (docs.isEmpty) {
                  return Center(
                    child: Text(
                      'No active signals found for ${_selectedSession!.toUpperCase()} session.',
                      style: const TextStyle(color: Colors.white70),
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final data = docs[index].data() as Map<String, dynamic>;
                    return Card(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      child: ListTile(
                        title: Text(
                          data['symbol'] ?? 'No symbol',
                          style: const TextStyle(
                              fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          'Direction: ${data['direction'] ?? '-'} | '
                              'Entry: ${data['entry'] ?? '-'} | '
                              'SL: ${data['sl'] ?? '-'}',
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
