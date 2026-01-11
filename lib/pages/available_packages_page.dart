import 'package:flutter/material.dart';

class AvailablePackagesPage extends StatefulWidget {
  @override
  _AvailablePackagesPageState createState() => _AvailablePackagesPageState();
}

class _AvailablePackagesPageState extends State<AvailablePackagesPage> {
  List<Map<String, dynamic>> allPackages = [
    {
      "title": "Chef's Signature Tasting",
      "price": 185.0,
      "premium": true,
      "cuisines": ["French", "Italian", "Japanese"],
      "image":
          "https://images.unsplash.com/photo-1414235077428-338989a2e8c0?q=80&w=1200&auto=format&fit=crop",
      "description":
          "An exquisite 7-course journey featuring our chef's most celebrated creations, paired with premium wines.",
      "courses": [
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
      "title": "Gourmet Tasting Experience",
      "price": 145.0,
      "premium": false,
      "cuisines": ["Mediterranean", "Asian Fusion"],
      "image":
          "https://images.unsplash.com/photo-1555396273-367ea4eb4db5?q=80&w=1200&auto=format&fit=crop",
      "description":
          "A delightful 5-course tasting menu blending Mediterranean and Asian flavors for a unique culinary adventure.",
      "courses": ["Starter", "Appetizer", "Main", "Dessert", "Coffee/Tea"],
    },
    {
      "title": "Luxury Seasonal Prix Fixe",
      "price": 220.0,
      "premium": true,
      "cuisines": ["French", "Contemporary"],
      "image":
          "https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?q=80&w=1200&auto=format&fit=crop",
      "description":
          "Indulge in our luxury seasonal prix fixe with premium ingredients and exceptional service.",
      "courses": [
        "Caviar",
        "Foie Gras",
        "Lobster",
        "Wagyu Beef",
        "Truffle Dessert"
      ],
    },
    {
      "title": "Seasonal Delicacies",
      "price": 165.0,
      "premium": false,
      "cuisines": ["Seasonal", "Local Ingredients"],
      "image":
          "https://images.unsplash.com/photo-1504674900247-0877df9cc836?q=80&w=1200&auto=format&fit=crop",
      "description":
          "Savor the freshest seasonal ingredients in this ever-changing menu of local delicacies.",
      "courses": [
        "Seasonal Starter",
        "Farm-to-Table Salad",
        "Grilled Seasonal Fish",
        "Roasted Vegetables",
        "Seasonal Fruit Tart"
      ],
    },
  ];

  String searchQuery = "";
  String selectedPriceRange = "All Prices";
  String selectedSort = "Popularity";

  List<Map<String, dynamic>> get filteredPackages {
    List<Map<String, dynamic>> filtered = allPackages.where((pkg) {
      final matchesSearch =
          pkg['title'].toLowerCase().contains(searchQuery.toLowerCase());

      final price = pkg['price'];
      final matchesPrice = selectedPriceRange == "All Prices" ||
          (selectedPriceRange == "Under RM150" && price < 150) ||
          (selectedPriceRange == "RM150 - RM200" &&
              price >= 150 &&
              price <= 200) ||
          (selectedPriceRange == "Over RM200" && price > 200);

      return matchesSearch && matchesPrice;
    }).toList();

    if (selectedSort == "Price: Low to High") {
      filtered.sort((a, b) => a['price'].compareTo(b['price']));
    } else if (selectedSort == "Price: High to Low") {
      filtered.sort((a, b) => b['price'].compareTo(a['price']));
    }

    return filtered;
  }

  void _viewPackage(Map<String, dynamic> pkg) {
    Navigator.pushNamed(context, '/package-details', arguments: pkg);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Available Packages")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text("Discover our curated dining experiences.",
                style: TextStyle(fontSize: 16)),
            SizedBox(height: 12),
            TextField(
              decoration: InputDecoration(
                labelText: "Search packages...",
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (val) {
                setState(() => searchQuery = val);
              },
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: selectedSort,
                    items: [
                      "Popularity",
                      "Price: Low to High",
                      "Price: High to Low"
                    ]
                        .map((sort) => DropdownMenuItem(
                              value: sort,
                              child: Text(sort),
                            ))
                        .toList(),
                    onChanged: (val) {
                      setState(() => selectedSort = val!);
                    },
                    decoration: InputDecoration(labelText: "Sort By"),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: selectedPriceRange,
                    items: [
                      "All Prices",
                      "Under RM150",
                      "RM150 - RM200",
                      "Over RM200"
                    ]
                        .map((range) => DropdownMenuItem(
                              value: range,
                              child: Text(range),
                            ))
                        .toList(),
                    onChanged: (val) {
                      setState(() => selectedPriceRange = val!);
                    },
                    decoration: InputDecoration(labelText: "Price per Guest"),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Text("${filteredPackages.length} packages found",
                style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: filteredPackages.length,
                itemBuilder: (context, index) {
                  final pkg = filteredPackages[index];
                  final theme = Theme.of(context);
                  return Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: pkg['premium']
                            ? theme.colorScheme.secondary
                            : theme.colorScheme.surfaceVariant,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    margin: EdgeInsets.symmetric(vertical: 8),
                    padding: EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(pkg['title'],
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold)),
                            if (pkg['premium'])
                              Padding(
                                padding: const EdgeInsets.only(left: 8.0),
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.secondary,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text("Premium",
                                      style: TextStyle(
                                          color: theme.colorScheme.onSecondary,
                                          fontSize: 12)),
                                ),
                              ),
                          ],
                        ),
                        SizedBox(height: 4),
                        Text("RM${pkg['price'].toStringAsFixed(2)} per guest"),
                        SizedBox(height: 8),
                        Align(
                          alignment: Alignment.centerRight,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: pkg['premium']
                                  ? theme.colorScheme.primary
                                  : null,
                              foregroundColor: theme.colorScheme.onPrimary,
                            ),
                            onPressed: () => _viewPackage(pkg),
                            child: Text("View Package"),
                          ),
                        ),
                      ],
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
}
