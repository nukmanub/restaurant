import 'package:flutter/material.dart';

class EditReservationPage extends StatefulWidget {
  final Map<String, dynamic> reservation;

  const EditReservationPage({
    Key? key,
    required this.reservation,
  }) : super(key: key);

  @override
  State<EditReservationPage> createState() => _EditReservationPageState();
}

class _EditReservationPageState extends State<EditReservationPage> {
  late DateTime _selectedDate;
  late TimeOfDay _selectedTime;
  late int _guestCount;
  late double _pricePerGuest;

  double get _totalPrice => _pricePerGuest * _guestCount;

  @override
  void initState() {
    super.initState();

    _guestCount = widget.reservation['guests'] ?? 1;
    final total = widget.reservation['total'] ?? 0.0;
    _pricePerGuest = _guestCount > 0 ? total / _guestCount : 0.0;

    _selectedDate = widget.reservation['date'] is DateTime
        ? widget.reservation['date']
        : DateTime.now();

    _selectedTime = widget.reservation['time'] is TimeOfDay
        ? widget.reservation['time']
        : const TimeOfDay(hour: 19, minute: 0);
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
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
      initialTime: _selectedTime,
    );

    if (time != null) {
      setState(() => _selectedTime = time);
    }
  }

  void _saveChanges() {
    Navigator.pop(context, {
      'id': widget.reservation['id'],
      'package': widget.reservation['package'],
      'date': _selectedDate,
      'time': _selectedTime,
      'guests': _guestCount,
      'pricePerGuest': _pricePerGuest,
      'total': _totalPrice,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Reservation'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text(
              'Selected Package',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(widget.reservation['package']),
            Text('RM${_pricePerGuest.toStringAsFixed(2)} per guest'),
            const SizedBox(height: 16),

            const Text('Event Date'),
            OutlinedButton(
              onPressed: _pickDate,
              child: Text(
                '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
              ),
            ),
            const SizedBox(height: 8),

            const Text('Event Time'),
            OutlinedButton(
              onPressed: _pickTime,
              child: Text(_selectedTime.format(context)),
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
              onPressed: _saveChanges,
              child: const Text('Save Changes'),
            ),
          ],
        ),
      ),
    );
  }
}
