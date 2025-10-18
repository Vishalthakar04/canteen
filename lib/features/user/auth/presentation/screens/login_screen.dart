import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart'; // 1. Add this import for navigation

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Icon(
                Icons.fastfood_rounded,
                size: 60,
                color: Theme.of(context).primaryColor,
              ),
              const SizedBox(height: 24),
              Text(
                'Welcome to Campus Eats',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                'Your college canteen, one tap away.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
              ),
              const SizedBox(height: 48),
              // Google Sign-In Button
              ElevatedButton.icon(
                onPressed: () {
                  // Temporarily disabled
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Google Sign-In coming soon!')),
                  );
                },
                icon: const Icon(Icons.g_mobiledata_rounded, color: Colors.redAccent),
                label: const Text('Continue with Google'),
                style: Theme.of(context).elevatedButtonTheme.style,
              ),
              const SizedBox(height: 24),
              Text(
                'OR',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 24),
              // College Email Button
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.email_outlined),
                label: const Text('Use College Email ID'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFF3CD),
                  foregroundColor: Colors.black87,
                ),
              ),
              const SizedBox(height: 16),
              // Phone Number Button
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.phone_outlined),
                label: const Text('Use Phone Number'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFF3CD),
                  foregroundColor: Colors.black87,
                ),
              ),

              // --- Start of Added Temporary Button ---
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  // 2. Add navigation logic
                  context.go('/home');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[300], // Distinct style
                ),
                child: const Text('Temp: Go to Home'),
              ),
              // --- End of Added Temporary Button ---

              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}