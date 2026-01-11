import 'package:flutter/material.dart';

class ManagePackagesPage extends StatefulWidget {
  const ManagePackagesPage({Key? key}) : super(key: key);

  @override
  State<ManagePackagesPage> createState() => _ManagePackagesPageState();
}

class _ManagePackagesPageState extends State<ManagePackagesPage> {
  final List<Map<String, dynamic>> _packages = [
    {
      'title': "Chef's Signature Tasting",
      'price': 185.0,
      'image':
          "https://images.unsplash.com/photo-1528605248644-14dd04022da1?q=80&w=1200&auto=format&fit=crop",
      'description':
          "An exquisite 7-course journey featuring our chef's most celebrated creations, paired with premium wines.",
      'premium': true,
      'cuisines': ["French", "Italian", "Japanese"],
      'courses': [
        "Amuse-bouche",
        "Appetizer",
        "Soup",
        "Salad",
        "Main Course",
        "Dessert",
        "Petit Fours"
      ],
    },
    {
      'title': "Gourmet Tasting Experience",
      'price': 145.0,
      'image':
          "https://images.unsplash.com/photo-1555396273-367ea4eb4db5?q=80&w=1200&auto=format&fit=crop",
      'description':
          "A delightful 5-course tasting menu blending Mediterranean and Asian flavors for a unique culinary adventure.",
      'premium': false,
      'cuisines': ["Mediterranean", "Asian Fusion"],
      'courses': ["Starter", "Appetizer", "Main", "Dessert", "Coffee/Tea"],
    },
    {
      'title': "Luxury Seasonal Prix Fixe",
      'price': 220.0,
      'image':
          "https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?q=80&w=1200&auto=format&fit=crop",
      'description':
          "Indulge in our luxury seasonal prix fixe with premium ingredients and exceptional service.",
      'premium': true,
      'cuisines': ["French", "Contemporary"],
      'courses': [
        "Caviar",
        "Foie Gras",
        "Lobster",
        "Wagyu Beef",
        "Truffle Dessert"
      ],
    },
    {
      'title': "Seasonal Delicacies",
      'price': 165.0,
      'image':
          "https://images.unsplash.com/photo-1504674900247-0877df9cc836?q=80&w=1200&auto=format&fit=crop",
      'description':
          "Savor the freshest seasonal ingredients in this ever-changing menu of local delicacies.",
      'premium': false,
      'cuisines': ["Seasonal", "Local Ingredients"],
      'courses': [
        "Seasonal Starter",
        "Farm-to-Table Salad",
        "Grilled Seasonal Fish",
        "Roasted Vegetables",
        "Seasonal Fruit Tart"
      ],
    },
  ];

  void _navigateToAddPackage() {
    Navigator.pushNamed(context, '/add-package');
  }

  void _navigateToEditPackage(int index) async {
    final updatedPackage = await Navigator.pushNamed(
      context,
      '/edit-package',
      arguments: _packages[index],
    );

    if (updatedPackage != null && mounted) {
      setState(() {
        _packages[index] = updatedPackage as Map<String, dynamic>;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Package updated successfully')),
      );
    }
  }

  void _confirmDelete(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Package'),
        content: const Text('Are you sure you want to delete this package?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _packages.removeAt(index);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Package deleted')),
              );
            },
            child: Text(
              'Delete',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ],
      ),
    );
  }

  void _viewPackage(Map<String, dynamic> pkg) {
    Navigator.pushNamed(context, '/package-details', arguments: pkg);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Menu Packages'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: ElevatedButton.icon(
                onPressed: _navigateToAddPackage,
                icon: const Icon(Icons.add),
                label: const Text('Add New Package'),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                physics: const BouncingScrollPhysics(),
                itemCount: _packages.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final pkg = _packages[index];
                  return _PackageTile(
                    package: pkg,
                    onEdit: () => _navigateToEditPackage(index),
                    onDelete: () => _confirmDelete(index),
                    onView: () => _viewPackage(pkg),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PackageTile extends StatelessWidget {
  final Map<String, dynamic> package;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback? onView;

  const _PackageTile({
    required this.package,
    required this.onEdit,
    required this.onDelete,
    this.onView,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      elevation: 3,
      margin: EdgeInsets.zero,
      child: InkWell(
        borderRadius: BorderRadius.zero,
        onTap: onView,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  package['image'],
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 80,
                    height: 80,
                    color: theme.colorScheme.surfaceVariant,
                    child: const Icon(Icons.image_not_supported),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            package['title'],
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        if (package['premium'] == true)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.secondary,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              'Premium',
                              style: TextStyle(
                                color: theme.colorScheme.onSecondary,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'RM${package['price'].toStringAsFixed(2)} per guest',
                      style: TextStyle(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      package['description'],
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: theme.textTheme.bodyMedium?.color,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        if (onView != null)
                          TextButton(
                            onPressed: onView,
                            child: const Text('View'),
                          ),
                        TextButton(
                          onPressed: onEdit,
                          child: const Text('Edit'),
                        ),
                        TextButton(
                          onPressed: onDelete,
                          style: TextButton.styleFrom(
                            foregroundColor: theme.colorScheme.error,
                          ),
                          child: const Text('Delete'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
