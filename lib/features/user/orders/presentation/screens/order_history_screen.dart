import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy data
    final List<Map<String, dynamic>> pastOrders = [
      {
        'id': '#12345',
        'items': '2 items',
        'price': '\$12.50',
        'color': Colors.red.shade100
      },
      {
        'id': '#67890',
        'items': '3 items',
        'price': '\$18.75',
        'color': Colors.green.shade100
      },
      {
        'id': '#11223',
        'items': '1 item',
        'price': '\$6.25',
        'color': Colors.amber.shade100
      },
      {
        'id': '#44556',
        'items': '4 items',
        'price': '\$25.00',
        'color': Colors.blue.shade100
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Orders'),
        // The line 'automaticallyImplyLeading: false' has been removed.
        // A back button will now appear automatically when this screen is pushed.
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: pastOrders.length,
        itemBuilder: (context, index) {
          final order = pastOrders[index];
          return _buildOrderCard(context, order);
        },
      ),
    );
  }

  Widget _buildOrderCard(BuildContext context, Map<String, dynamic> order) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () => context.push('/feedback'),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: order['color'],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.receipt_long, color: Colors.black54),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Order ${order['id']}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text('${order['items']} - ${order['price']}'),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () {},
                child: const Text('Reorder'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}