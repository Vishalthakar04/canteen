import 'package:canteen_app/data/models/menu_item_model.dart';
import 'package:flutter/material.dart';

class MenuItemCard extends StatelessWidget {
  final MenuItem item;
  final VoidCallback onAddToCart; // 1. Add the callback parameter

  const MenuItemCard({
    super.key,
    required this.item,
    required this.onAddToCart, // 2. Make it required in the constructor
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          ClipRRect(
            borderRadius: BorderRadius.circular(12.0),
            child: Image.asset(
              item.imageUrl!,
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 16),
          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 4),
                Text(item.description, style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 16),
                    Text(' ${item.rating}'),
                    const SizedBox(width: 8),
                    const Icon(Icons.timer_outlined, color: Colors.grey, size: 16),
                    Text(' ${item.prepTime} mins'),
                  ],
                )
              ],
            ),
          ),
          const SizedBox(width: 16),
          // Price and Add Button
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                item.price,
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              // 3. Make the button tappable and use the callback
              InkWell(
                onTap: onAddToCart,
                borderRadius: BorderRadius.circular(20),
                child: CircleAvatar(
                  backgroundColor: Theme.of(context).primaryColor,
                  child: const Icon(Icons.add, color: Colors.black),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}