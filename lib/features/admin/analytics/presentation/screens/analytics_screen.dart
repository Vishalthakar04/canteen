import 'package:flutter/material.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Analytics'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildSectionHeader(context, 'Daily Sales'),
          const SizedBox(height: 8),
          _buildDailySales(),
          const SizedBox(height: 24),

          _buildSectionHeader(context, 'Sales Trend'),
          const SizedBox(height: 8),
          _buildSalesTrendChart(context),
          const SizedBox(height: 24),

          _buildSectionHeader(context, 'Popular Items'),
          const SizedBox(height: 8),
          _buildPopularItems(context),
          const SizedBox(height: 24),

          _buildSectionHeader(context, 'Payment Insights'),
          const SizedBox(height: 8),
          _buildPaymentInsights(),
        ],
      ),
      // --- The extra BottomNavigationBar has been removed from here ---
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
    );
  }

  Widget _buildDailySales() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            title: 'Total Sales',
            value: '₹8,450',
            color: Colors.amber.shade50,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildStatCard(
            title: 'Total Orders',
            value: '125',
            color: Colors.green.shade50,
          ),
        ),
      ],
    );
  }

  Widget _buildSalesTrendChart(BuildContext context) {
    // Placeholder for the chart. You would use a package like fl_chart here.
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      shadowColor: Colors.black12,
      child: Container(
        height: 200,
        padding: const EdgeInsets.all(16),
        child: const Center(
          child: Text(
            'Sales chart will be displayed here',
            style: TextStyle(color: Colors.grey),
          ),
        ),
      ),
    );
  }

  Widget _buildPopularItems(BuildContext context) {
    return Column(
      children: [
        _buildPopularItemTile(
          rank: '#1',
          name: 'Cheese Pizza',
          orderCount: 38,
          imageUrl: 'assets/images/burger.jpg',
        ),
        _buildPopularItemTile(
          rank: '#2',
          name: 'Veg Burger',
          orderCount: 25,
          imageUrl: 'assets/images/burger.jpg',
        ),
        _buildPopularItemTile(
          rank: '#3',
          name: 'Red Sauce Pasta',
          orderCount: 18,
          imageUrl: 'assets/images/burger.jpg',
        ),
      ],
    );
  }

  Widget _buildPaymentInsights() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            title: 'Online Payments',
            value: '₹6,200',
            color: Colors.amber.shade50,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildStatCard(
            title: 'Cash Payments',
            value: '₹2,250',
            color: Colors.red.shade50,
          ),
        ),
      ],
    );
  }

  // --- REUSABLE HELPER WIDGETS ---

  Widget _buildStatCard({required String title, required String value, required Color color}) {
    return Card(
      color: color,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(color: Colors.black54)),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPopularItemTile({
    required String rank,
    required String name,
    required int orderCount,
    required String imageUrl,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 1,
      shadowColor: Colors.black12,
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(imageUrl, width: 50, height: 50, fit: BoxFit.cover),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('$orderCount orders'),
        trailing: Text(
          rank,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.grey),
        ),
      ),
    );
  }
}