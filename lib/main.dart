import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AffirmationsApp(),
    ),
  );
}

// Data class for each affirmation item
class AffirmationItem {
  final String affirmation;
  final String imagePath;
  final String semanticLabel;

  const AffirmationItem({
    required this.affirmation,
    required this.imagePath,
    required this.semanticLabel,
  });
}

class AffirmationsApp extends StatelessWidget {
  const AffirmationsApp({super.key});

  // Your affirmation data — swap in your own images and text
  static const List<AffirmationItem> affirmations = [
    AffirmationItem(
      affirmation: 'No matter where you are the sky is always above you',
      imagePath: 'assets/images/affirmation1.png',
      semanticLabel: 'Hard work pays off',
    ),
    AffirmationItem(
      affirmation: 'The end is sometimes the beginning',
      imagePath: 'assets/images/affirmation2.png',
      semanticLabel: 'Winding down after working hard',
    ),
    AffirmationItem(
      affirmation: 'All cloudy days eventually reveal sunshine',
      imagePath: 'assets/images/affirmation3.png',
      semanticLabel: 'Looking at the bright side of life',
    ),
    AffirmationItem(
      affirmation: 'There is always light through the thick and thin',
      imagePath: 'assets/images/affirmation4.png',
      semanticLabel: 'Challenges are opportunities for growth',
    ),
    AffirmationItem(
      affirmation: 'All thats left is to reach for the stars',
      imagePath: 'assets/images/affirmation5.png',
      semanticLabel: 'You  just need to take that first step',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Affirmations'),
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: affirmations.length,
        itemBuilder: (context, index) {
          return AffirmationCard(item: affirmations[index]);
        },
      ),
    );
  }
}

// Separate widget for each card
class AffirmationCard extends StatelessWidget {
  final AffirmationItem item;

  const AffirmationCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
      elevation: 2,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image section
          Image.asset(
            item.imagePath,
            width: double.infinity,
            fit: BoxFit.cover,
            semanticLabel: item.semanticLabel,
          ),
          // Affirmation text section
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              item.affirmation,
              style: const TextStyle(
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}