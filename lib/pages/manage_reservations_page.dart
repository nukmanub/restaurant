import 'package:flutter/material.dart';

class ManageReservationsPage extends StatefulWidget {
  const ManageReservationsPage({Key? key}) : super(key: key);

  @override
  State<ManageReservationsPage> createState() => _ManageReservationsPageState();
}

class _ManageReservationsPageState extends State<ManageReservationsPage> {
  List<Map<String, dynamic>> reservations = [
    {
      "id": 1,
      "package": "Chef's Signature Tasting",
      "status": "Upcoming",
      "date": "Dec 15, 2025",
      "time": "7:00 PM",
      "guests": 4,
      "name": "John Smith",
      "email": "john.smith@email.com",
    },
    {
      "id": 2,
      "package": "Gourmet Tasting Experience",
      "status": "Upcoming",
      "date": "Dec 20, 2025",
      "time": "6:30 PM",
      "guests": 2,
      "name": "Emily Davis",
      "email": "emily.davis@email.com",
    },
    {
      "id": 3,
      "package": "Luxury Dining Collection",
      "status": "Completed",
      "date": "Nov 10, 2025",
      "time": "8:00 PM",
      "guests": 3,
      "name": "Michael Chen",
      "email": "michael.chen@email.com",
    },
  ];

  String searchQuery = '';
  String selectedStatus = 'All';
  String selectedPackageType = 'All';

  Future<void> _editReservation(Map<String, dynamic> reservation) async {
    final result = await Navigator.pushNamed(
      context,
      '/admin-edit-reservation',
      arguments: reservation,
    );

    if (result == null) return;

    if (!mounted) return;

    final updatedReservation = result as Map<String, dynamic>;

    final index = reservations.indexWhere(
      (r) => r['id'] == updatedReservation['id'],
    );

    if (index != -1) {
      setState(() {
        reservations[index] = updatedReservation;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Reservation updated')),
      );
    }
  }

  void _cancelReservation(int id) {
    setState(() {
      reservations.removeWhere((r) => r['id'] == id);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Reservation cancelled')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredReservations = reservations.where((res) {
      final matchesSearch = searchQuery.isEmpty ||
          res['name'].toLowerCase().contains(searchQuery.toLowerCase()) ||
          res['package'].toLowerCase().contains(searchQuery.toLowerCase()) ||
          res['date'].toLowerCase().contains(searchQuery.toLowerCase());

      final matchesStatus =
          selectedStatus == 'All' || res['status'] == selectedStatus;

      final matchesPackage = selectedPackageType == 'All' ||
          res['package']
              .toLowerCase()
              .contains(selectedPackageType.toLowerCase());

      return matchesSearch && matchesStatus && matchesPackage;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Manage Reservations')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: 'Search by name, package, or date',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (val) => setState(() => searchQuery = val),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: selectedStatus,
                    items: ['All', 'Upcoming', 'Completed']
                        .map(
                          (s) => DropdownMenuItem(
                            value: s,
                            child: Text(s),
                          ),
                        )
                        .toList(),
                    onChanged: (val) => setState(() => selectedStatus = val!),
                    decoration: const InputDecoration(labelText: 'Status'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: selectedPackageType,
                    items: ['All', 'Signature', 'Gourmet', 'Luxury', 'Seasonal']
                        .map(
                          (p) => DropdownMenuItem(
                            value: p,
                            child: Text(p),
                          ),
                        )
                        .toList(),
                    onChanged: (val) =>
                        setState(() => selectedPackageType = val!),
                    decoration: const InputDecoration(labelText: 'Package'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: filteredReservations.isEmpty
                  ? const Center(child: Text('No reservations found'))
                  : ListView.builder(
                      itemCount: filteredReservations.length,
                      itemBuilder: (context, index) {
                        final res = filteredReservations[index];

                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          child: ListTile(
                            title: Text("${res['package']} (${res['status']})"),
                            subtitle: Text(
                              "${res['date']} • ${res['time']} • ${res['guests']} guests\n${res['name']} • ${res['email']}",
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                TextButton(
                                  onPressed: () => _editReservation(res),
                                  child: const Text('Edit'),
                                ),
                                TextButton(
                                  onPressed: () =>
                                      _cancelReservation(res['id']),
                                  child: Text(
                                    'Cancel',
                                    style: TextStyle(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .error),
                                  ),
                                ),
                              ],
                            ),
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
