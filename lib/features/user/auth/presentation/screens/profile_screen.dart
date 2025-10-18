import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // This is the temporary flag to control the admin button's visibility.
    // Set to 'true' to see the admin button, 'false' to hide it.
    const bool isAdmin = true;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // --- User Info Section (Filled In) ---
              _buildProfileHeader(context),
              const SizedBox(height: 32),

              // --- Menu Options (Filled In) ---
              _buildProfileMenu(context, isAdmin: isAdmin),
              const SizedBox(height: 32),

              // --- Logout Button (Filled In) ---
              ElevatedButton.icon(
                onPressed: () {
                  // TODO: Implement logout functionality by calling AuthRepository
                  context.go('/login');
                },
                icon: const Icon(Icons.logout),
                label: const Text('Log Out'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.errorContainer,
                  foregroundColor: Theme.of(context).colorScheme.onErrorContainer,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget for the profile header
  Widget _buildProfileHeader(BuildContext context) {
    return Column(
      children: [
        const CircleAvatar(
          radius: 50,
          backgroundColor: Colors.amber,
          child: Icon(Icons.person, size: 50, color: Colors.white),
        ),
        const SizedBox(height: 16),
        Text(
          'Aniket Sharma', // TODO: Replace with actual user name
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          'aniket.sharma@example.com', // TODO: Replace with actual user email
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
        ),
      ],
    );
  }

  // Helper widget for the menu list, now including the admin check
  Widget _buildProfileMenu(BuildContext context, {required bool isAdmin}) {
    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.history),
          title: const Text('Order History'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            // TODO: Navigate to Order History screen
             context.go('/orders');
          },
        ),
        const Divider(),
        ListTile(
          leading: const Icon(Icons.payment),
          title: const Text('Manage Payment Methods'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            // TODO: Navigate to Payment Methods screen
          },
        ),
        const Divider(),
        ListTile(
          leading: const Icon(Icons.settings),
          title: const Text('Settings'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            // TODO: Navigate to Settings screen
          },
        ),
        const Divider(),

        // Conditionally displays the Admin Panel button
        if (isAdmin)
          ListTile(
            leading: const Icon(Icons.admin_panel_settings_outlined),
            title: const Text('Admin Panel'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/admin/dashboard'),
          ),
      ],
    );
  }
}