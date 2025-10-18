import 'package:flutter/material.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rewards'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildProfileHeader(context),
          const SizedBox(height: 24),
          _buildSectionHeader(context, 'Loyalty Points'),
          const SizedBox(height: 8),
          _buildLoyaltyCard(context),
          const SizedBox(height: 24),
          _buildSectionHeader(context, 'Badges'),
          const SizedBox(height: 8),
          _buildBadgesGrid(),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return Column(
      children: [
        const CircleAvatar(
          radius: 50,
          backgroundImage: AssetImage('assets/images/profile.jpg'),
        ),
        const SizedBox(height: 12),
        Text(
          'Ethan Carter',
          style: Theme.of(context)
              .textTheme
              .headlineSmall
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const Text('120 points'),
      ],
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Text(title,
        style: Theme.of(context)
            .textTheme
            .titleLarge
            ?.copyWith(fontWeight: FontWeight.bold));
  }

  Widget _buildLoyaltyCard(BuildContext context) {
    return Card(
      color: Colors.amber.shade50,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Every ₹50 spent = 1 point',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  const Text(
                      'Earn points on every order and redeem them for your favorite items.'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text('Redeem Now'),
                  ),
                ],
              ),
            ),
            Image.asset('assets/images/reward.jpg', height: 80), // Add this image
          ],
        ),
      ),
    );
  }

  Widget _buildBadgesGrid() {
    // Dummy data for badges
    final badges = [
      {'name': 'Burger Lover', 'icon': 'assets/images/burger.jpg', 'progress': 0.8},
      {'name': 'Maggi Fan', 'icon': 'assets/images/fries.jpg', 'progress': 0.6},
      {'name': 'Coffee Connoisseur', 'icon': 'assets/images/cold cofee.jpg', 'progress': 0.4},
      {'name': 'Pizza Pro', 'icon': 'assets/images/burger.jpg', 'progress': 0.9},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: badges.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.9,
      ),
      itemBuilder: (context, index) {
        final badge = badges[index];
        return Card(
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.grey[200],
                  backgroundImage: AssetImage(badge['icon'] as String),
                ),
                const Spacer(),
                Text(badge['name'] as String, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: badge['progress'] as double,
                    backgroundColor: Colors.grey[300],
                    color: Colors.amber,
                    minHeight: 6,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}