import 'package:canteen_app/data/services/api_service.dart';
import 'package:flutter/material.dart';
import 'data/services/api_service.dart';

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  // 2. Create a variable to hold the future
  late Future<List<dynamic>> _usersFuture;

  @override
  void initState() {
    super.initState();
    // 3. Call the fetchUsers method when the screen loads
    _usersFuture = ApiService().fetchUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Users from API')),
      // 4. Use a FutureBuilder to display the data
      body: FutureBuilder<List<dynamic>>(
        future: _usersFuture, // The future you want to listen to
        builder: (context, snapshot) {
          // While waiting for data, show a loading spinner
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          // If there's an error, display it
          else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          // If data has been loaded successfully, build the list
          else if (snapshot.hasData) {
            final users = snapshot.data!;
            return ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                // Assuming your user data has 'name' and 'email' fields
                return ListTile(
                  title: Text(user['name'] ?? 'No Name'),
                  subtitle: Text(user['email'] ?? 'No Email'),
                );
              },
            );
          }
          // Default case (though unlikely with a future)
          else {
            return const Center(child: Text('No users found.'));
          }
        },
      ),
    );
  }
}
