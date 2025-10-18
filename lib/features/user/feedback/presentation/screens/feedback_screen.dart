import 'package:flutter/material.dart';

class FeedbackScreen extends StatelessWidget {
  const FeedbackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rate Your Order'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildOverallExperience(context),
          const SizedBox(height: 24),
          _buildSectionHeader(context, 'Rate Your Food'),
          const SizedBox(height: 8),
          _buildFoodRatingCard(
              'Spicy Delight', 'Chicken Tikka Masala', 'assets/images/burger.jpg'),
          _buildFoodRatingCard(
              'Veggie Feast', 'Vegetable Biryani', 'assets/images/fries.jpg'),
          _buildFoodRatingCard(
              'Sweet Treat', 'Mango Lassi', 'assets/images/cold cofee.jpg'),
          const SizedBox(height: 24),
          _buildSectionHeader(context, 'Additional Feedback'),
          const SizedBox(height: 8),
          _buildFeedbackTextField(),
        ],
      ),
      bottomNavigationBar: _buildSubmitButton(),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Text(title,
        style: Theme.of(context)
            .textTheme
            .titleLarge
            ?.copyWith(fontWeight: FontWeight.bold));
  }

  Widget _buildOverallExperience(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Overall Experience',
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text('4.5',
                style: Theme.of(context)
                    .textTheme
                    .displayLarge
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(width: 8),
            const Text('/ 5'),
          ],
        ),
        const Row(
          children: [
            Icon(Icons.star, color: Colors.amber),
            Icon(Icons.star, color: Colors.amber),
            Icon(Icons.star, color: Colors.amber),
            Icon(Icons.star, color: Colors.amber),
            Icon(Icons.star_half, color: Colors.amber),
          ],
        ),
        const Text('Based on 120 reviews'),
        const SizedBox(height: 16),
        _buildRatingBar('5', 0.4),
        _buildRatingBar('4', 0.3),
        _buildRatingBar('3', 0.15),
        _buildRatingBar('2', 0.1),
        _buildRatingBar('1', 0.05),
      ],
    );
  }

  Widget _buildRatingBar(String label, double percentage) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        children: [
          Text(label),
          const SizedBox(width: 8),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: percentage,
                backgroundColor: Colors.grey[300],
                color: Colors.amber,
                minHeight: 8,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text('${(percentage * 100).toInt()}%'),
        ],
      ),
    );
  }

  Widget _buildFoodRatingCard(String title, String subtitle, String imageUrl) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(imageUrl,
                      width: 50, height: 50, fit: BoxFit.cover),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(subtitle, style: const TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.star_border, color: Colors.grey, size: 30),
                Icon(Icons.star_border, color: Colors.grey, size: 30),
                Icon(Icons.star_border, color: Colors.grey, size: 30),
                Icon(Icons.star_border, color: Colors.grey, size: 30),
                Icon(Icons.star_border, color: Colors.grey, size: 30),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildFeedbackTextField() {
    return TextField(
      maxLines: 4,
      decoration: InputDecoration(
        hintText: 'Tell us more...',
        filled: true,
        fillColor: Colors.grey[100],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildSubmitButton() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ElevatedButton(
        onPressed: () {},
        child: const Text('Submit Feedback'),
      ),
    );
  }
}