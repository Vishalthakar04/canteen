import 'package:canteen_app/data/models/menu_item_model.dart';
import 'package:flutter/material.dart';

class CanteenMenuItemTile extends StatelessWidget {
  final MenuItem item;
  const CanteenMenuItemTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (item.isPopular)
                    Text(
                      'POPULAR',
                      style: TextStyle(
                        color: Colors.redAccent,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  Text(item.name,
                      style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text(item.price,
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.add_shopping_cart, size: 16),
                    label: const Text('Add'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: item.isPopular
                          ? Theme.of(context).primaryColor
                          : Colors.grey[200],
                      foregroundColor: Colors.black87,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            _buildItemImage(item),
          ],
        ),
      ),
    );
  }

  Widget _buildItemImage(MenuItem item) {
    if (item.imageUrl != null && item.imageUrl!.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(item.imageUrl!,
            width: 100, height: 100, fit: BoxFit.cover),
      );
    } else {
      return Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          color: item.placeholderColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(item.placeholderIcon, color: Colors.white, size: 40),
      );
    }
  }
}

// Update the MenuItem model to include these new fields
extension MenuItemExtension on MenuItem {
  bool get isPopular =>
      this.name ==
      'Spicy Chicken Wrap'; // Example logic for determining popularity
  IconData get placeholderIcon =>
      this.name == 'Veggie Burger' ? Icons.lunch_dining : Icons.fastfood;
  Color get placeholderColor =>
      this.name == 'Onion Rings' ? Colors.red.shade100 : Colors.green.shade100;
}