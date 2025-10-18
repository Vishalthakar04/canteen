import 'package:flutter/material.dart';

class DealsScreen extends StatelessWidget {
  const DealsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Canteen Deals'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: const [
          DealCard(
            imageUrl: 'assets/images/burger.jpg', // Add this image
            title: 'Combo Meal',
            description:
                'Enjoy our special combo meal featuring a juicy burger, crispy fries, and a refreshing drink. Perfect for a quick and satisfying lunch!',
            price: '\$5.99',
          ),
          SizedBox(height: 16),
          DealCard(
            imageUrl: 'assets/images/fries.jpg', // Add this image
            title: 'Daily Special',
            description:
                'Our daily special is a delicious pasta dish made with fresh ingredients and a flavorful sauce. A perfect choice for a hearty and satisfying meal.',
            price: '\$7.50',
          ),
        ],
      ),
    );
  }
}

class DealCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String description;
  final String price;

  const DealCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image with overlay text
          Stack(
            alignment: Alignment.bottomLeft,
            children: [
              Image.asset(
                imageUrl,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Container(
                height: 180,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.black.withOpacity(0.6), Colors.transparent],
                    begin: Alignment.bottomCenter,
                    end: Alignment.center,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
            ],
          ),

          // Description and Price/Button
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      price,
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      child: const Text('Add to Cart'),
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}