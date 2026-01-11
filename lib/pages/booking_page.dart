import 'package:flutter/material.dart';

class BookingPage extends StatefulWidget {
  @override
  _BookingPageState createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final _formKey = GlobalKey<FormState>();
  int guests = 1;
  String selectedPackage = 'Standard';
  double pricePerGuest = 50.0;
  double totalPrice = 50.0;

  // Package pricing map
  final Map<String, double> packagePrices = {
    'Standard': 50.0,
    'Premium': 80.0,
    'Luxury': 120.0,
  };

  void _updatePrice() {
    setState(() {
      pricePerGuest = packagePrices[selectedPackage]!;
      totalPrice = guests * pricePerGuest;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Booking Page")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DropdownButtonFormField<String>(
                value: selectedPackage,
                items: packagePrices.keys.map((pkg) {
                  return DropdownMenuItem(
                    value: pkg,
                    child: Text(pkg),
                  );
                }).toList(),
                onChanged: (val) {
                  selectedPackage = val!;
                  _updatePrice();
                },
                decoration: InputDecoration(labelText: "Select Package"),
              ),
              SizedBox(height: 16),
              TextFormField(
                initialValue: guests.toString(),
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: "Number of Guests"),
                onChanged: (val) {
                  guests = int.tryParse(val) ?? 1;
                  _updatePrice();
                },
              ),
              SizedBox(height: 16),
              Text(
                "Price per guest: RM${pricePerGuest.toStringAsFixed(2)}",
                style: TextStyle(fontSize: 16),
              ),
              Text(
                "Total Price: RM${totalPrice.toStringAsFixed(2)}",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Booking confirmed!")),
                    );
                  }
                },
                child: Text("Confirm Booking"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
