import 'package:flutter/material.dart';

// A simple model for dummy data. You'll replace this with your real MenuItem model.
class AdminMenuItem {
  final String name;
  final String price;
  final String imageUrl;
  final bool isAvailable;

  AdminMenuItem({
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.isAvailable,
  });
}

class MenuManagementScreen extends StatefulWidget {
  const MenuManagementScreen({super.key});

  @override
  State<MenuManagementScreen> createState() => _MenuManagementScreenState();
}

class _MenuManagementScreenState extends State<MenuManagementScreen> {
  // 0 for Available, 1 for Out of Stock
  int _selectedFilter = 0;

  // Dummy Data - Replace with data fetched from Firebase
  final List<AdminMenuItem> _allItems = [
    AdminMenuItem(name: 'Chicken Sandwich', price: '\$4.50', imageUrl: 'assets/images/burger.jpg', isAvailable: true),
    AdminMenuItem(name: 'Veggie Wrap', price: '\$3.00', imageUrl: 'assets/images/fries.jpg', isAvailable: true),
    AdminMenuItem(name: 'Fruit Salad', price: '\$2.00', imageUrl: 'assets/images/cold cofee.jpg', isAvailable: false),
    AdminMenuItem(name: 'Iced Coffee', price: '\$1.50', imageUrl: 'assets/images/cold cofee.jpg', isAvailable: true),
    AdminMenuItem(name: 'Bottled Water', price: '\$1.00', imageUrl: 'assets/images/burger.jpg', isAvailable: true),
  ];

  @override
  Widget build(BuildContext context) {
    // Filter the list based on the selected toggle button
    final List<AdminMenuItem> filteredItems = _allItems.where((item) {
      if (_selectedFilter == 0) return item.isAvailable;
      return !item.isAvailable;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu Management'),
      ),
      body: Column(
        children: [
          // --- Filter Buttons ---
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                const Text(
                      'Menu Items',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                Row(
                  children: [
                    
                    const Spacer(),
                    _buildFilterButton(context, 'Available', 0),
                    const SizedBox(width: 8),
                    _buildFilterButton(context, 'Out of Stock', 1),
                  ],
                ),
              ],
            ),
          ),

          // --- Menu List ---
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: filteredItems.length,
              itemBuilder: (context, index) {
                return _buildMenuItemTile(context, filteredItems[index]);
              },
            ),
          ),
        ],
      ),
      // --- Add New Item Button ---
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // TODO: Navigate to the Add/Edit Item screen
        },
        label: const Text('Add New Item'),
        icon: const Icon(Icons.add),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.black,
      ),
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _buildFilterButton(BuildContext context, String text, int index) {
    bool isSelected = _selectedFilter == index;
    return ElevatedButton(
      onPressed: () {
        setState(() {
          _selectedFilter = index;
        });
      },
      child: Text(text),
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? (index == 0 ? Colors.green : Colors.red) : Colors.grey.shade300,
        foregroundColor: isSelected ? Colors.white : Colors.black54,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }

  Widget _buildMenuItemTile(BuildContext context, AdminMenuItem item) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      shadowColor: Colors.black12,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.asset(item.imageUrl, width: 60, height: 60, fit: BoxFit.cover),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text(item.price, style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
            // Status Indicator
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: item.isAvailable ? Colors.green : Colors.red,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 16),
            // Edit Button
            IconButton(
              onPressed: () {
                // TODO: Navigate to Add/Edit screen, passing this item's data
              },
              icon: Icon(Icons.edit_outlined, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }
}