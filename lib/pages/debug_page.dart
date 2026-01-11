import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';
import '../providers/auth_provider.dart';

class DebugPage extends StatelessWidget {
  const DebugPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Debug Info'),
      ),
      body: Consumer<AuthProvider>(
        builder: (context, auth, child) {
          // Print to console for easy access
          if (auth.currentUserId != null) {
            print('🔥 FIREBASE AUTH UID: ${auth.currentUserId}');
            print(
                'Copy this UID to use in Firestore as Document ID for admin user');
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '🔥 Check your console/terminal for the UID!',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.error),
                ),
                const SizedBox(height: 20),
                Text(
                    'Login Status: ${auth.isLoggedIn ? 'Logged In' : 'Not Logged In'}'),
                const SizedBox(height: 10),
                Text('Is Admin: ${auth.isAdmin}'),
                const SizedBox(height: 10),
                Text('User Email: ${auth.user?.email ?? 'None'}'),
                const SizedBox(height: 10),
                const Text('Firebase Auth UID:',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Container(
                  padding: const EdgeInsets.all(8),
                  color: theme.colorScheme.surfaceVariant,
                  child: SelectableText(
                    auth.currentUserId ?? 'None - Please login first',
                    style:
                        const TextStyle(fontFamily: 'monospace', fontSize: 12),
                  ),
                ),
                const SizedBox(height: 10),
                if (auth.currentUserId != null)
                  ElevatedButton(
                    onPressed: () {
                      Clipboard.setData(
                          ClipboardData(text: auth.currentUserId!));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text('UID copied to clipboard!')),
                      );
                    },
                    child: const Text('Copy UID to Clipboard'),
                  ),
                const SizedBox(height: 20),
                const Text(
                  'Instructions:\n1. Login as admin first\n2. Copy the UID above\n3. Use it as Document ID in Firestore users collection\n4. Set isAdmin: true',
                  style: TextStyle(fontSize: 14),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text('Close Debug Page'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
