import 'package:flutter/material.dart';
import '../data/users.dart';

class ManageUsersPage extends StatefulWidget {
  const ManageUsersPage({Key? key}) : super(key: key);

  @override
  State<ManageUsersPage> createState() => _ManageUsersPageState();
}

class _ManageUsersPageState extends State<ManageUsersPage> {
  void _deleteUser(int index) {
    setState(() {
      users.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('User deleted')),
    );
  }

  Future<void> _editUser(int index) async {
    final user = users[index];

    final updatedUser = await Navigator.pushNamed(
      context,
      '/admin-edit-user',
      arguments: {
        'id': user['id'],
        'name': user['name'],
        'email': user['email'],
        'role': user['role'],
      },
    );

    if (updatedUser != null) {
      if (!mounted) return;

      setState(() {
        users[index] = updatedUser as Map<String, dynamic>;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('User updated successfully')),
      );
    }
  }

  Widget _roleBadge(String role) {
    final isAdmin = role == 'Admin';
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isAdmin
            ? theme.colorScheme.primary.withOpacity(0.12)
            : theme.colorScheme.surfaceVariant,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        role,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: isAdmin
              ? theme.colorScheme.onPrimary
              : theme.textTheme.bodyMedium?.color,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Users'),
      ),
      body: users.isEmpty
          ? const Center(child: Text('No users found'))
          : ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];

                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    title: Text(user['name']),
                    subtitle: Text(user['email']),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _roleBadge(user['role']),
                        const SizedBox(width: 12),
                        TextButton(
                          onPressed: () => _editUser(index),
                          child: const Text('Edit'),
                        ),
                        TextButton(
                          onPressed: () => _deleteUser(index),
                          child: Text(
                            'Delete',
                            style: TextStyle(
                                color: Theme.of(context).colorScheme.error),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
