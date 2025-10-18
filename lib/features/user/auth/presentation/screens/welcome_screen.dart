import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Using MediaQuery to make the layout responsive
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.08),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(flex: 2),

              // Image section
              Image.asset(
                'assets/images/undraw_welcoming_42an.png',
                height: screenHeight * 0.35, // Responsive height
                errorBuilder: (context, error, stackTrace) {
                  // This will show a placeholder if the image fails to load
                  return Container(
                    height: screenHeight * 0.35,
                    color: Colors.grey[200],
                    child: const Center(child: Text('Image not found')),
                  );
                },
              ),

              const Spacer(),

              // Text content section
              Text(
                'Hungry?',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 16),
              Text(
                'Order fresh & fast food from the campus canteen right from your phone.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
              ),

              const Spacer(flex: 2),

              // Button section
              ElevatedButton(
                onPressed: () {
                  // We'll add navigation later. For now, this will go to the home screen.
                  context.push('/login');
                },
                child: const Text('Get Started'),
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}