import 'package:flutter/material.dart';

class GuestPage extends StatelessWidget {
  const GuestPage({Key? key}) : super(key: key);

  static final List<Map<String, dynamic>> _packages = [
    {
      'title': "Chef's Signature Tasting",
      'description':
          "An exquisite 7-course journey featuring our chef's most celebrated creations, paired with premium wines.",
      'price': 185.0,
      'image':
          "https://images.unsplash.com/photo-1528605248644-14dd04022da1?q=80&w=1200&auto=format&fit=crop",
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
      'description':
          "A delightful 5-course tasting menu blending Mediterranean and Asian flavors for a unique culinary adventure.",
      'price': 145.0,
      'image':
          "https://images.unsplash.com/photo-1555396273-367ea4eb4db5?q=80&w=1200&auto=format&fit=crop",
      'premium': false,
      'cuisines': ["Mediterranean", "Asian Fusion"],
      'courses': ["Starter", "Appetizer", "Main", "Dessert", "Coffee/Tea"],
    },
    {
      'title': "Luxury Seasonal Prix Fixe",
      'description':
          "Indulge in our luxury seasonal prix fixe with premium ingredients and exceptional service.",
      'price': 220.0,
      'image':
          "https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?q=80&w=1200&auto=format&fit=crop",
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
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lumière'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 24),
            const Text(
              'Menu Packages',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ..._packages.map(
              (pkg) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: PackageCard(
                  data: pkg,
                  onSelectPackage: () {
                    Navigator.pushNamed(context, '/package-details-guest',
                      arguments: pkg,
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 24),
            _buildFooterActions(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: const [
        Text(
          'Lumière Fine Dining Experience',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.1,
          ),
        ),
        SizedBox(height: 8),
        Divider(thickness: 1),
      ],
    );
  }

  Widget _buildFooterActions(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.pushNamed(context, '/login');
      },
      style: ElevatedButton.styleFrom(
        minimumSize: Size(double.infinity, 48),
      ),
      child: const Text('Login to Book'),
    );
  }
}

class PackageCard extends StatefulWidget {
  final Map<String, dynamic> data;
  final VoidCallback onSelectPackage;

  const PackageCard({
    Key? key,
    required this.data,
    required this.onSelectPackage,
  }) : super(key: key);

  @override
  State<PackageCard> createState() => _PackageCardState();
}

class _PackageCardState extends State<PackageCard> {
  bool _pressed = false;

  void _onTapDown(_) => setState(() => _pressed = true);
  void _onTapUp(_) => setState(() => _pressed = false);
  void _onTapCancel() => setState(() => _pressed = false);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedScale(
        scale: _pressed ? 0.985 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: Card(
          elevation: 2,
          clipBehavior: Clip.antiAlias,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Image.network(
                  widget.data['image'],
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            widget.data['title'],
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          "RM${(widget.data['price'] as double).toStringAsFixed(2)} / guest",
                          style: TextStyle(
                            fontSize: 14,
                            color: theme.textTheme.bodyMedium?.color,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.data['description'],
                      style: TextStyle(
                        fontSize: 14,
                        color: theme.textTheme.bodyMedium?.color,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton(
                        onPressed: widget.onSelectPackage,
                        child: const Text('Select Package'),
                      ),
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
