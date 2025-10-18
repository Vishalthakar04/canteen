import 'package:flutter/material.dart';

// Enum to represent the different order statuses for clarity
enum OrderStatus { cooking, readyForPickup }

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Canteen Dashboard'),
        actions: [
          IconButton(
            onPressed: () {
              // TODO: Navigate to Admin Settings screen
            },
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // --- New Orders Section ---
          _buildSectionHeader(context, 'New Orders'),
          const SizedBox(height: 8),
          _buildNewOrderCard(
            context,
            orderId: '#1234',
            customerName: 'Ethan Carter',
            itemCount: 2,
            time: '12:30 PM',
            imageUrl: 'assets/images/burger.jpg', // Use your asset
          ),
          _buildNewOrderCard(
            context,
            orderId: '#1235',
            customerName: 'Olivia Bennett',
            itemCount: 3,
            time: '12:35 PM',
            imageUrl: 'assets/images/fries.jpg', // Use your asset
          ),
          const SizedBox(height: 24),

          // --- In Progress Section ---
          _buildSectionHeader(context, 'In Progress'),
          const SizedBox(height: 8),
          _buildInProgressCard(
            context,
            orderId: '#1236',
            customerName: 'Noah Thompson',
            itemCount: 1,
            time: '12:40 PM',
            status: OrderStatus.cooking,
            imageUrl: 'assets/images/burger.jpg', // Use your asset
          ),
          _buildInProgressCard(
            context,
            orderId: '#1237',
            customerName: 'Ava Martinez',
            itemCount: 4,
            time: '12:45 PM',
            status: OrderStatus.readyForPickup,
            imageUrl: 'assets/images/fries.jpg', // Use your asset
          ),
          const SizedBox(height: 24),

          // --- Completed Section ---
          _buildSectionHeader(context, 'Completed'),
          const SizedBox(height: 8),
          _buildCompletedOrderCard(
            context,
            orderId: '#1238',
            customerName: 'Liam Anderson',
            itemCount: 2,
            time: '12:50 PM',
            imageUrl: 'assets/images/cold cofee.jpg', // Use your asset
          ),
        ],
      ),
      // TODO: Add the Admin Bottom Navigation Bar
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
    );
  }

  Widget _buildNewOrderCard(
    BuildContext context, {
    required String orderId,
    required String customerName,
    required int itemCount,
    required String time,
    required String imageUrl,
  }) {
    return Card(
      color: Colors.amber.shade50,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Order $orderId', style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text(customerName, style: Theme.of(context).textTheme.titleMedium),
                      Text('$itemCount items | $time', style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.asset(imageUrl, width: 60, height: 60, fit: BoxFit.cover),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // TODO: Implement Accept logic
                    },
                    icon: const Icon(Icons.check, size: 16),
                    label: const Text('Accept'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).primaryColor,
                      foregroundColor: Colors.black,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // TODO: Implement Reject logic
                    },
                    icon: const Icon(Icons.close, size: 16),
                    label: const Text('Reject'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey.shade300,
                      foregroundColor: Colors.black54,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInProgressCard(
    BuildContext context, {
    required String orderId,
    required String customerName,
    required int itemCount,
    required String time,
    required String imageUrl,
    required OrderStatus status,
  }) {
    final bool isCooking = status == OrderStatus.cooking;
    return Card(
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Order $orderId', style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text(customerName, style: Theme.of(context).textTheme.titleMedium),
                      Text('$itemCount items | $time', style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.asset(imageUrl, width: 60, height: 60, fit: BoxFit.cover),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  // TODO: Implement status change logic
                },
                icon: Icon(isCooking ? Icons.outdoor_grill_outlined : Icons.shopping_bag_outlined, size: 16),
                label: Text(isCooking ? 'Cooking' : 'Ready for Pickup'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isCooking ? Colors.red.shade400 : Colors.green.shade400,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompletedOrderCard(
    BuildContext context, {
    required String orderId,
    required String customerName,
    required int itemCount,
    required String time,
    required String imageUrl,
  }) {
    return Card(
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.asset(imageUrl, width: 60, height: 60, fit: BoxFit.cover),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Order $orderId', style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(customerName, style: Theme.of(context).textTheme.titleMedium),
                  Text('$itemCount items | $time', style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
            const CircleAvatar(
              backgroundColor: Colors.green,
              child: Icon(Icons.check, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}