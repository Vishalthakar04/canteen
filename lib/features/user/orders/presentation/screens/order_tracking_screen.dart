import 'package:canteen_app/features/user/orders/presentation/widgets/order_status_tile.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart'; // 1. Add import for navigation

class OrderTrackingScreen extends StatelessWidget {
  const OrderTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Tracking'),
        // 2. Explicitly add a back button
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const OrderStatusTile(
              title: 'Preparing',
              subtitle: 'Estimated time: 15 mins',
              status: Status.inProgress,
            ),
            _buildVerticalLine(),
            const OrderStatusTile(
              title: 'Ready',
              subtitle: 'Ready for pickup',
              status: Status.completed,
            ),
            _buildVerticalLine(),
            const OrderStatusTile(
              title: 'Picked Up',
              subtitle: 'Awaiting pickup',
              status: Status.pending,
            ),
            const SizedBox(height: 32),
            _buildNotificationCard(
              context,
              title: 'Your order is ready!',
              subtitle: 'Head to the canteen to pick it up.',
              icon: Icons.check_circle,
              color: Colors.amber.shade100,
              iconColor: Colors.amber.shade800,
            ),
            const SizedBox(height: 16),
            _buildNotificationCard(
              context,
              title: 'Order Delayed',
              subtitle: 'New estimated time: 25 mins.',
              icon: Icons.error,
              color: Colors.red.shade100,
              iconColor: Colors.red.shade800,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVerticalLine() {
    return Container(
      height: 20,
      width: 2,
      color: Colors.grey.shade300,
      margin: const EdgeInsets.only(left: 15, top: 4, bottom: 4),
    );
  }

  Widget _buildNotificationCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required Color iconColor,
  }) {
    return Card(
      color: color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Icon(icon, color: iconColor),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(subtitle),
              ],
            )
          ],
        ),
      ),
    );
  }
}