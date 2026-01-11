import 'package:flutter/material.dart';

class BookingSummaryPage extends StatelessWidget {
  final String package;
  final double price;
  final DateTime? date;
  final TimeOfDay? time;
  final int guests;
  final double total;

  const BookingSummaryPage({
    Key? key,
    required this.package,
    required this.price,
    this.date,
    this.time,
    required this.guests,
    required this.total,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text("Booking Summary")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Text("Please review your booking details before confirming.",
                style: TextStyle(fontSize: 16)),
            SizedBox(height: 16),
            Text("Package Selected",
                style: TextStyle(fontWeight: FontWeight.bold)),
            Text("$package"),
            Text("RM${price.toStringAsFixed(2)} per guest"),
            SizedBox(height: 16),
            Text("Event Date"),
            Text(date != null
                ? "${date!.day}/${date!.month}/${date!.year}"
                : "Not selected"),
            SizedBox(height: 8),
            Text("Event Time"),
            Text(time != null ? time!.format(context) : "Not selected"),
            SizedBox(height: 8),
            Text("Number of Guests"),
            Text("$guests guests"),
            SizedBox(height: 16),
            Text("Total Price", style: TextStyle(fontWeight: FontWeight.bold)),
            Text("RM${total.toStringAsFixed(2)}"),
            SizedBox(height: 24),
            Text(
              "A confirmation email will be sent to your registered email address after booking. "
              "Our team will contact you within 24 hours to finalize the details.",
              style: TextStyle(color: theme.textTheme.bodyMedium?.color),
            ),
            SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/booking-success', arguments: {
                  'paymentMethod': 'online',
                  'package': package,
                  'price': price,
                  'date': date,
                  'time': time,
                  'guests': guests,
                  'total': total,
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                minimumSize: Size(double.infinity, 50),
              ),
              child: Text("Continue to Payment"),
            ),
          ],
        ),
      ),
    );
  }
}
