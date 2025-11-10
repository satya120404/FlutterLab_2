import 'package:flutter/material.dart';

void main() {
  runApp(const MentalWellnessJournalApp());
}

class MentalWellnessJournalApp extends StatelessWidget {
  const MentalWellnessJournalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Mental Wellness Journal",
      theme: ThemeData(primarySwatch: Colors.teal),
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Mental Wellness Journal',
            style: TextStyle(letterSpacing: 2),
          ),
          actions: const [
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Icon(Icons.self_improvement),
            )
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(12.0),
          // ✅ Always take only first 3 items
          children: _allEntries.take(3).toList(),
        ),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

// 🔒 All entries (even if you add more, UI will show only first 3)
const List<WellnessStatItem> _allEntries = [
  WellnessStatItem(
    title: "Mood Today",
    value: "😊 Calm & Positive",
    icon: Icons.sentiment_satisfied_alt,
    subtitle: "Self reflection",
  ),
  WellnessStatItem(
    title: "Relaxation Time",
    value: "30 min",
    icon: Icons.spa,
    subtitle: "Meditation & breathing",
  ),
  WellnessStatItem(
    title: "Sleep Hours",
    value: "7.5 hrs",
    icon: Icons.nights_stay,
    subtitle: "Last night",
  ),
  // 👇 Even if you add more, they won’t show
  WellnessStatItem(
    title: "Gratitude Note",
    value: "Grateful for family",
    icon: Icons.favorite,
    subtitle: "Today’s thought",
  ),
  WellnessStatItem(
    title: "Mindfulness",
    value: "15 min journaling",
    icon: Icons.book,
    subtitle: "Morning session",
  ),
];

class WellnessStatItem extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final IconData icon;

  const WellnessStatItem({
    super.key,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.teal.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.teal.shade200),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.teal.shade100,
            child: Icon(icon, size: 30, color: Colors.teal.shade700),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              Text(subtitle,
                  style: const TextStyle(fontSize: 14, color: Colors.black54)),
              const SizedBox(height: 6),
              Text(value,
                  style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black)),
            ],
          )
        ],
      ),
    );
  }
}