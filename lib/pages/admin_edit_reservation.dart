import 'package:flutter/material.dart';

class AdminEditReservationPage extends StatefulWidget {
  final Map<String, dynamic> reservation;

  const AdminEditReservationPage({
    Key? key,
    required this.reservation,
  }) : super(key: key);

  @override
  State<AdminEditReservationPage> createState() =>
      _AdminEditReservationPageState();
}

class _AdminEditReservationPageState extends State<AdminEditReservationPage> {
  late TextEditingController _packageController;
  late TextEditingController _guestController;

  late DateTime _selectedDate;
  late TimeOfDay _selectedTime;

  @override
  void initState() {
    super.initState();

    _packageController =
        TextEditingController(text: widget.reservation['package']);
    _guestController = TextEditingController(
      text: widget.reservation['guests'].toString(),
    );

    _selectedDate = widget.reservation['date'] is DateTime
        ? widget.reservation['date']
        : DateTime.now();

    _selectedTime = widget.reservation['time'] is TimeOfDay
        ? widget.reservation['time']
        : const TimeOfDay(hour: 19, minute: 0);
  }

  @override
  void dispose() {
    _packageController.dispose();
    _guestController.dispose();
    super.dispose();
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
    final updatedGuests = int.tryParse(_guestController.text) ?? 1;

    Navigator.pop(context, {
      'id': widget.reservation['id'],
      'package': _packageController.text.trim(),
      'date': _selectedDate,
      'time': _selectedTime,
      'guests': updatedGuests,
      'pricePerGuest': widget.reservation['pricePerGuest'],
      'total':
      updatedGuests * (widget.reservation['pricePerGuest'] ?? 0.0),
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Reservation updated successfully')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Reservation (Admin)'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: _packageController,
              decoration: const InputDecoration(
                labelText: 'Package Name',
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: _guestController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Number of Guests',
              ),
            ),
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
