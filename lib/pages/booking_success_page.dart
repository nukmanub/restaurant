import 'package:flutter/material.dart';

class BookingSuccessPage extends StatefulWidget {
  @override
  _BookingSuccessPageState createState() => _BookingSuccessPageState();
}

class _BookingSuccessPageState extends State<BookingSuccessPage> {
  late Map<String, dynamic> args;
  late String paymentMethod;
  bool qrScanned = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final routeArgs = ModalRoute.of(context)!.settings.arguments;
    args = routeArgs as Map<String, dynamic>? ?? {};
    paymentMethod = args['paymentMethod'] ?? 'in_store';
  }

  @override
  Widget build(BuildContext context) {
    if (paymentMethod == 'online') {
      return _buildOnlinePaymentPage();
    } else if (paymentMethod == 'confirmed') {
      return _buildConfirmedPaymentPage();
    } else {
      return _buildInStorePaymentPage();
    }
  }

  Widget _buildConfirmedPaymentPage() {
    return Scaffold(
      appBar: AppBar(title: Text("Booking Confirmed")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle,
                color: Theme.of(context).colorScheme.primary, size: 80),
            SizedBox(height: 16),
            Text(
              "Payment Confirmed!",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "Your payment has been successfully processed. "
              "Your reservation has been confirmed. "
              "We've sent a confirmation email with all the details to your registered email address.",
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 16,
                  color: Theme.of(context).textTheme.bodyMedium?.color),
            ),
            SizedBox(height: 24),
            Text("What's Next?", style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("1. Check your email for the booking confirmation"),
                Text("2. Our team will contact you within 24 hours"),
                Text("3. Prepare for an unforgettable dining experience"),
              ],
            ),
            SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/my-reservations');
              },
              child: Text("View My Reservations"),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 48),
              ),
            ),
            SizedBox(height: 12),
            OutlinedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/available-packages');
              },
              child: Text("Back to Menu"),
              style: OutlinedButton.styleFrom(
                minimumSize: Size(double.infinity, 48),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOnlinePaymentPage() {
    if (!qrScanned) {
      return _buildQRScanPage();
    } else {
      return _buildReceiptPage();
    }
  }

  Widget _buildQRScanPage() {
    return Scaffold(
      appBar: AppBar(title: Text("Scan QR Code to Pay")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Scan the QR code below to complete your payment:",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 32),
            Container(
              height: 200,
              color: Theme.of(context).cardColor,
              child: Center(
                child: Icon(Icons.qr_code,
                    size: 100,
                    color: Theme.of(context).textTheme.bodyMedium?.color),
              ),
            ),
            SizedBox(height: 16),
            Text(
              "Payment QR Code",
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: Theme.of(context).textTheme.bodyMedium?.color),
            ),
            SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                setState(() => qrScanned = true);
              },
              child: Text("Scan QR Code"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                minimumSize: Size(double.infinity, 48),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReceiptPage() {
    final package = args['package'];
    final total = args['total'];
    final date = args['date'] as DateTime?;
    final time = args['time'] as TimeOfDay?;
    final guests = args['guests'];

    return Scaffold(
      appBar: AppBar(title: Text("Payment Confirmed")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Icon(Icons.check_circle,
                color: Theme.of(context).colorScheme.primary, size: 80),
            SizedBox(height: 16),
            Text(
              "Payment Successful!",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16),
            Text(
              "Receipt",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16),
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Package: $package"),
                    Text(
                        "Date: ${date != null ? "${date.day}/${date.month}/${date.year}" : "Not selected"}"),
                    Text(
                        "Time: ${time != null ? time.format(context) : "Not selected"}"),
                    Text("Guests: $guests"),
                    Divider(),
                    Text("Total: RM${total.toStringAsFixed(2)}",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),
            Text(
              "Your payment has been processed successfully. "
              "A confirmation email has been sent to your registered email address.",
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: Theme.of(context).textTheme.bodyMedium?.color),
            ),
            SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/my-reservations');
              },
              child: Text("View My Reservations"),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 48),
              ),
            ),
            SizedBox(height: 12),
            OutlinedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/available-packages');
              },
              child: Text("Back to Menu"),
              style: OutlinedButton.styleFrom(
                minimumSize: Size(double.infinity, 48),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInStorePaymentPage() {
    return Scaffold(
      appBar: AppBar(title: Text("Booking Confirmed")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle,
                color: Theme.of(context).colorScheme.primary, size: 80),
            SizedBox(height: 16),
            Text(
              "Booking Confirmed!",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "Your reservation has been successfully confirmed. "
              "Please pay at the restaurant when you arrive. "
              "We've sent a confirmation email with all the details to your registered email address.",
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 16,
                  color: Theme.of(context).textTheme.bodyMedium?.color),
            ),
            SizedBox(height: 24),
            Text("What's Next?", style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("1. Check your email for the booking confirmation"),
                Text("2. Pay at the restaurant upon arrival"),
                Text("3. Our team will contact you within 24 hours"),
                Text("4. Prepare for an unforgettable dining experience"),
              ],
            ),
            SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/my-reservations');
              },
              child: Text("View My Reservations"),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 48),
              ),
            ),
            SizedBox(height: 12),
            OutlinedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/available-packages');
              },
              child: Text("Back to Menu"),
              style: OutlinedButton.styleFrom(
                minimumSize: Size(double.infinity, 48),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
