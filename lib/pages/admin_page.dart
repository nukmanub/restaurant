import 'package:flutter/material.dart';

class AdminPage extends StatefulWidget {
  @override
  _AdminPageState createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  // Example data for packages and reservations
  List<Map<String, dynamic>> packages = [
    {"name": "Standard", "price": 50.0},
    {"name": "Premium", "price": 80.0},
    {"name": "Luxury", "price": 120.0},
  ];

  List<Map<String, dynamic>> reservations = [
    {"user": "Alice", "package": "Premium", "guests": 2, "total": 160.0},
    {"user": "Bob", "package": "Luxury", "guests": 4, "total": 480.0},
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Admin Dashboard"),
          bottom: TabBar(
            tabs: [
              Tab(text: "Packages"),
              Tab(text: "Reservations"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Packages Tab
            ListView.builder(
              itemCount: packages.length,
              itemBuilder: (context, index) {
                final pkg = packages[index];
                return Card(
                  child: ListTile(
                    title: Text(pkg['name']),
                    subtitle: Text("RM${pkg['price']} per guest"),
                  ),
                );
              },
            ),

            // Reservations Tab
            ListView.builder(
              itemCount: reservations.length,
              itemBuilder: (context, index) {
                final res = reservations[index];
                return Card(
                  child: ListTile(
                    title: Text("${res['user']} booked ${res['package']}"),
                    subtitle: Text(
                        "${res['guests']} guests - Total: RM${res['total']}"),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
