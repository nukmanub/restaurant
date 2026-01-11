import 'package:flutter/material.dart';

class BookingFormPage extends StatefulWidget {
  final String packageName;
  final double pricePerGuest;

  const BookingFormPage({
    Key? key,
    required this.packageName,
    required this.pricePerGuest,
  }) : super(key: key);

  @override
  State<BookingFormPage> createState() => _BookingFormPageState();
}

class _BookingFormPageState extends State<BookingFormPage> {
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  int _guestCount = 1;

  late String _packageName;
  late double _pricePerGuest;

  double get _totalPrice => _pricePerGuest * _guestCount;

  @override
  void initState() {
    super.initState();
    _packageName = widget.packageName;
    _pricePerGuest = widget.pricePerGuest;
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2026, 12, 31),
    );

    if (date != null) {
      setState(() => _selectedDate = date);
    }
  }

  Future<void> _pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 19, minute: 0),
    );

    if (time != null) {
      setState(() => _selectedTime = time);
    }
  }

  void _continueToSummary() {
    Navigator.pushNamed(
      context,
      '/booking-summary',
      arguments: {
        'package': _packageName,
        'price': _pricePerGuest,
        'date': _selectedDate,
        'time': _selectedTime,
        'guests': _guestCount,
        'total': _totalPrice,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Your Event'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text(
              'Fill in the details for your reservation.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            const Text(
              'Selected Package',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(_packageName),
            Text('RM${_pricePerGuest.toStringAsFixed(2)} per guest'),
            const SizedBox(height: 16),
            const Text('Event Date'),
            OutlinedButton(
              onPressed: _pickDate,
              child: Text(
                _selectedDate == null
                    ? 'Select Date'
                    : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
              ),
            ),
            const SizedBox(height: 8),
            const Text('Event Time'),
            OutlinedButton(
              onPressed: _pickTime,
              child: Text(
                _selectedTime == null
                    ? 'Select Time'
                    : _selectedTime!.format(context),
              ),
            ),
            const SizedBox(height: 8),
            const Text('Number of Guests'),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.remove),
                  onPressed: () {
                    if (_guestCount > 1) {
                      setState(() => _guestCount--);
                    }
                  },
                ),
                Text('$_guestCount'),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    setState(() => _guestCount++);
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text('Price per guest: RM${_pricePerGuest.toStringAsFixed(2)}'),
            Text('Guests: × $_guestCount'),
            Text(
              'Total Price: RM${_totalPrice.toStringAsFixed(2)}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _continueToSummary,
              child: const Text('Continue to Summary'),
            ),
          ],
        ),
      ),
    );
  }
}
