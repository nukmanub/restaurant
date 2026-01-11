import 'package:flutter/material.dart';

class PackageDetailsPage extends StatelessWidget {
  final Map<String, dynamic> data;

  const PackageDetailsPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final pkg = data; // Use the data passed to the constructor
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(pkg['title'])),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            // Image
            if (pkg['image'] != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  pkg['image'],
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            const SizedBox(height: 16),

            // Title and price
            Text(pkg['title'],
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text("RM${pkg['price'].toStringAsFixed(2)} per guest",
                style: TextStyle(
                    fontSize: 16, color: theme.textTheme.bodyMedium?.color)),
            const SizedBox(height: 24),

            // About section
            const Text("About This Package",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(
              pkg['description'] ?? "No description available.",
              style: const TextStyle(fontSize: 15),
            ),
            const SizedBox(height: 24),

            // Highlights card
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text("Highlights",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text("• Multiple courses featuring seasonal ingredients"),
                    Text("• Expertly paired beverages available"),
                    Text("• Private dining room options for groups"),
                    Text("• Customizable to accommodate dietary restrictions"),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Cuisines section
            const Text("Cuisines",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8.0,
              runSpacing: 4.0,
              children: (pkg['cuisines'] as List<String>)
                  .map((cuisine) => Chip(
                        label: Text(cuisine),
                        backgroundColor: theme.colorScheme.surfaceVariant,
                      ))
                  .toList(),
            ),
            const SizedBox(height: 24),

            // Courses section
            if (pkg['courses'] != null) ...[
              const Text("Courses",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              ...((pkg['courses'] as List<String>).map((course) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Row(
                      children: [
                        const Icon(Icons.restaurant, size: 16),
                        const SizedBox(width: 8),
                        Text(course, style: const TextStyle(fontSize: 16)),
                      ],
                    ),
                  ))),
              const SizedBox(height: 24),
            ],

            // Select Package button
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/booking-form', arguments: {
                  "name": pkg['title'],
                  "price": pkg['price'],
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    pkg['premium'] ? theme.colorScheme.secondary : null,
                foregroundColor: theme.colorScheme.onPrimary,
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text("Select Package"),
            ),
          ],
        ),
      ),
    );
  }
}
