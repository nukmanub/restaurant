import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class AdminHomePage extends StatelessWidget {
  const AdminHomePage({Key? key}) : super(key: key);

  static final List<_AdminAction> _actions = [
    _AdminAction(
      title: 'Manage Menu Packages',
      subtitle: 'Add, edit, or remove dining packages',
      icon: Icons.restaurant_menu,
      route: '/manage-packages',
    ),
    _AdminAction(
      title: 'Manage Users',
      subtitle: 'View and manage registered users',
      icon: Icons.people,
      route: '/manage-users',
    ),
    _AdminAction(
      title: 'Manage Reservations',
      subtitle: 'View and manage all bookings',
      icon: Icons.event_note,
      route: '/manage-reservations',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lumière Admin'),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: () {
              auth.logout();
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome, Admin',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            ..._actions.map(
                  (action) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: AdminActionCard(action: action),
              ),
            ),

            const SizedBox(height: 32),

            const Text(
              'Quick Stats',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                StatBox(label: 'Packages', count: 4),
                StatBox(label: 'Users', count: 28),
                StatBox(label: 'Bookings', count: 12),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class AdminActionCard extends StatelessWidget {
  final _AdminAction action;

  const AdminActionCard({Key? key, required this.action}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(action.icon, size: 32),
        title: Text(
          action.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(action.subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => Navigator.pushNamed(context, action.route),
      ),
    );
  }
}

class StatBox extends StatelessWidget {
  final String label;
  final int count;

  const StatBox({Key? key, required this.label, required this.count})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          count.toString(),
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(label),
      ],
    );
  }
}

class _AdminAction {
  final String title;
  final String subtitle;
  final IconData icon;
  final String route;

  const _AdminAction({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.route,
  });
}
