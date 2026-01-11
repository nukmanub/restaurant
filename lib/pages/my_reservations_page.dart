import 'package:flutter/material.dart';

class MyReservationsPage extends StatefulWidget {
  @override
  _MyReservationsPageState createState() => _MyReservationsPageState();
}

class _MyReservationsPageState extends State<MyReservationsPage> {
  List<Map<String, dynamic>> upcomingReservations = [
    {
      "package": "Chef's Signature Tasting",
      "date": "Mon, Dec 15, 2025 • 7:00 PM",
      "guests": 4,
      "total": 740.0,
    },
    {
      "package": "Gourmet Tasting Experience",
      "date": "Sat, Dec 20, 2025 • 6:30 PM",
      "guests": 2,
      "total": 290.0,
    },
  ];

  List<Map<String, dynamic>> pastReservations = [
    {
      "package": "Luxury Dining Collection",
      "date": "Fri, Nov 28, 2025 • 8:00 PM",
      "guests": 6,
      "total": 1320.0,
    },
    {
      "package": "Seasonal Delicacies",
      "date": "Sat, Nov 15, 2025 • 7:30 PM",
      "guests": 3,
      "total": 495.0,
    },
  ];

  void _cancelReservation(int index) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text("Cancel Reservation?"),
        content: Text(
            "Are you sure you want to cancel this reservation? This action cannot be undone."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text("Keep Reservation"),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                upcomingReservations.removeAt(index);
              });
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Reservation cancelled")),
              );
            },
            child: Text("Cancel Booking",
                style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ),
        ],
      ),
    );
  }

  void _editReservation(int index) async {
    final updated = await Navigator.pushNamed(
      context,
      '/edit-reservation',
      arguments: upcomingReservations[index],
    );

    if (updated != null && updated is Map<String, dynamic>) {
      setState(() {
        upcomingReservations[index] = updated;
      });
    }
  }

  Widget _buildReservationCard(Map<String, dynamic> res, int index,
      {bool isUpcoming = true}) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(res['package']),
        subtitle: Text(
            "${res['date']} • ${res['guests']} guests\nTotal: RM${res['total'].toStringAsFixed(2)}"),
        trailing: isUpcoming
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextButton(
                    onPressed: () => _editReservation(index),
                    child: Text("Edit"),
                  ),
                  TextButton(
                    onPressed: () => _cancelReservation(index),
                    child: Text("Cancel",
                        style: TextStyle(
                            color: Theme.of(context).colorScheme.error)),
                  ),
                ],
              )
            : Text("Completed",
                style: TextStyle(
                    color: Theme.of(context).textTheme.bodySmall?.color,
                    fontStyle: FontStyle.italic)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Reservations")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          physics: const BouncingScrollPhysics(),
          children: [
            Text("Upcoming Reservations",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ...upcomingReservations
                .asMap()
                .entries
                .map((entry) => _buildReservationCard(entry.value, entry.key))
                .toList(),
            SizedBox(height: 24),
            Text("Past Reservations",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ...pastReservations
                .asMap()
                .entries
                .map((entry) => _buildReservationCard(entry.value, entry.key,
                    isUpcoming: false))
                .toList(),
          ],
        ),
      ),
    );
  }
}
