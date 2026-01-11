import 'package:flutter/material.dart';

class PackageDetailsGuestPage extends StatelessWidget {
  final Map<String, dynamic> data;

  const PackageDetailsGuestPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final pkg = data;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(pkg['title'] ?? 'Package')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            // Image
            if (pkg['image'] != null && (pkg['image'] as String).isNotEmpty)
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
            Text(
              pkg['title'] ?? 'Untitled Package',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              pkg['price'] != null
                  ? "RM${(pkg['price'] as num).toStringAsFixed(2)} per guest"
                  : "Price not available",
              style: TextStyle(
                fontSize: 16,
                color: theme.textTheme.bodyMedium?.color,
              ),
            ),
            const SizedBox(height: 24),

            // About section
            const Text(
              "About This Package",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              (pkg['description'] as String?) ?? "No description available.",
              style: const TextStyle(fontSize: 15),
            ),
            const SizedBox(height: 24),

            // Highlights card
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Highlights",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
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
            const Text(
              "Cuisines",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            if (pkg['cuisines'] is List && (pkg['cuisines'] as List).isNotEmpty)
              Wrap(
                spacing: 8.0,
                runSpacing: 4.0,
                children: (pkg['cuisines'] as List)
                    .map((cuisine) => Chip(
                  label: Text(cuisine.toString()),
                  backgroundColor: theme.colorScheme.surfaceVariant,
                ))
                    .toList(),
              )
            else
              const Text("No cuisines listed."),
            const SizedBox(height: 24),

            // Courses section
            if (pkg['courses'] is List && (pkg['courses'] as List).isNotEmpty) ...[
              const Text(
                "Courses",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ...((pkg['courses'] as List).map((course) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Row(
                  children: [
                    const Icon(Icons.restaurant, size: 16),
                    const SizedBox(width: 8),
                    Text(course.toString(), style: const TextStyle(fontSize: 16)),
                  ],
                ),
              ))),
              const SizedBox(height: 24),
            ],

            // Login to Book button
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  '/login',
                  arguments: {
                    'redirect': '/booking-form',
                    'package': {
                      'name': pkg['title'],
                      'price': pkg['price'],
                    },
                  },
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.primary,
                foregroundColor: theme.colorScheme.onPrimary,
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text("Login to Book"),
            ),
          ],
        ),
      ),
    );
  }
}
