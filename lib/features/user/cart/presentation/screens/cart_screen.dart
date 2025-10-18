import 'package:canteen_app/features/user/cart/presentation/widgets/cart_item_tile.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // State for add-ons
  bool extraCheese = false;
  bool bacon = false;
  bool avocado = true;

  @override
  Widget build(BuildContext context) {
    // Dummy base total
    double baseTotal = 13.00;
    double addonsTotal = (extraCheese ? 1.00 : 0) +
        (bacon ? 1.50 : 0) +
        (avocado ? 2.00 : 0);
    double finalTotal = baseTotal + addonsTotal;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Cart'),
        // Explicitly added back button
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                const CartItemTile(
                    imageUrl: 'assets/images/burger.jpg',
                    name: 'Classic Burger',
                    price: 8.00),
                const CartItemTile(
                    imageUrl: 'assets/images/fries.jpg',
                    name: 'Fries',
                    price: 3.00),
                const CartItemTile(
                    imageUrl: 'assets/images/cold cofee.jpg', // Add a coke image
                    name: 'Coke',
                    price: 2.00),
                const Divider(height: 32),
                _buildSectionHeader(context, 'Add-ons'),
                _buildAddonSwitch(
                    title: 'Extra Cheese',
                    price: '+\$1.00',
                    value: extraCheese,
                    onChanged: (val) => setState(() => extraCheese = val)),
                _buildAddonSwitch(
                    title: 'Bacon',
                    price: '+\$1.50',
                    value: bacon,
                    onChanged: (val) => setState(() => bacon = val)),
                _buildAddonSwitch(
                    title: 'Avocado',
                    price: '+\$2.00',
                    value: avocado,
                    onChanged: (val) => setState(() => avocado = val)),
                const Divider(height: 32),
                _buildSectionHeader(context, 'Promo Code'),
                _buildPromoCodeField(),
              ],
            ),
          ),
          _buildBottomBar(finalTotal),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Text(title,
        style: Theme.of(context)
            .textTheme
            .titleLarge
            ?.copyWith(fontWeight: FontWeight.bold));
  }

  Widget _buildAddonSwitch(
      {required String title,
      required String price,
      required bool value,
      required ValueChanged<bool> onChanged}) {
    return SwitchListTile(
      title: Text(title),
      subtitle: Text(price),
      value: value,
      onChanged: onChanged,
      activeColor: Theme.of(context).primaryColor,
    );
  }

  Widget _buildPromoCodeField() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: 'STUDENT20',
              filled: true,
              fillColor: Colors.grey[200],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        ElevatedButton(
          onPressed: () {},
          child: const Text('Apply'),
        )
      ],
    );
  }

  Widget _buildBottomBar(double total) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -5))
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total:', style: Theme.of(context).textTheme.titleLarge),
              Text('\$${total.toStringAsFixed(2)}',
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => context.push('/pickup-options'),
              child: const Text('Place Order'),
            ),
          ),
        ],
      ),
    );
  }
}