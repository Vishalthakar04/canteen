import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
  // The function now returns a Future<List<dynamic>>
  Future<List<dynamic>> fetchUsers() async {
    // Use 10.0.2.2 for the Android emulator to connect to localhost
    final url = Uri.parse('http://10.0.2.2:8080/api/users');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        // If the server returns a 200 OK response, parse the JSON and return it.
        return jsonDecode(response.body);
      } else {
        // If the server did not return a 200 OK response, throw an exception.
        throw Exception(
          'Failed to load users. Status code: ${response.statusCode}',
        );
      }
    } catch (e) {
      // Catch any other exceptions (like network errors) and re-throw.
      throw Exception('Error fetching users: $e');
    }
  }
}
