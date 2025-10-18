import 'package:canteen_app/data/models/menu_item_model.dart';
import 'package:canteen_app/features/user/home/presentation/widgets/menu_item_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MenuBrowsingScreen extends StatefulWidget {
  const MenuBrowsingScreen({super.key});

  @override
  State<MenuBrowsingScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<MenuBrowsingScreen> {
  // State to track the selected filter chip index
  int _selectedFilterIndex = 0;

  // Master list of all items (with 'category' added to the MenuItem model)
  final List<MenuItem> _allItems = const [
    MenuItem(
      imageUrl: 'assets/images/fries.jpg',
      name: 'Chicken Biryani',
      description: 'Spicy and flavorful rice dish',
      rating: 4.8,
      prepTime: 30,
      price: '₹150',
      category: 'Non-Veg', // Category Added
    ),
    MenuItem(
      imageUrl: 'assets/images/fries.jpg',
      name: 'Veg Pulao',
      description: 'Aromatic rice with vegetables',
      rating: 4.5,
      prepTime: 20,
      price: '₹80',
      category: 'Veg', // Category Added
    ),
    MenuItem(
      imageUrl: 'assets/images/fries.jpg',
      name: 'Paneer Tikka',
      description: 'Grilled cottage cheese cubes',
      rating: 4.7,
      prepTime: 25,
      price: '₹120',
      category: 'Veg', // Category Added
    ),
  ];

  // List to be displayed on the screen, initialized in initState
  late List<MenuItem> _filteredItems;

  @override
  void initState() {
    super.initState();
    // Initially, show all items
    _filteredItems = _allItems;
  }

  // Filtering function to update _filteredItems based on the selected chip
  void _filterItems() {
    setState(() {
      // The filter names must match the categories used in the _allItems list
      final selectedCategory = [
        'All',
        'Veg',
        'Non-Veg',
        'Budget',
      ][_selectedFilterIndex];

      if (selectedCategory == 'All') {
        _filteredItems = _allItems;
      } else {
        // Note: The 'Budget' filter is not implemented here and will currently return an empty list
        // unless you add 'Budget' as a category to your items.
        _filteredItems = _allItems
            .where((item) => item.category == selectedCategory)
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Dummy data for popular items (horizontal list) - categories are optional here
    final List<MenuItem> popularItems = [
      MenuItem(
        imageUrl: 'assets/images/burger.jpg',
        name: 'Classic Burger',
        description: '',
        rating: 0,
        prepTime: 0,
        price: '₹99',
        category: 'Non-Veg',
      ),
      MenuItem(
        imageUrl: 'assets/images/fries.jpg',
        name: 'Pepperoni Pizza',
        description: '',
        rating: 0,
        prepTime: 0,
        price: '₹180',
        category: 'Non-Veg',
      ),
      MenuItem(
        imageUrl: 'assets/images/cold cofee.jpg',
        name: 'Iced Coffee',
        description: '',
        rating: 0,
        prepTime: 0,
        price: '₹120',
        category: 'Veg',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Canteen'),
        actions: [
          IconButton(
            onPressed: () => context.push('/cart'),
            icon: const Icon(Icons.shopping_cart_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Today's Special Banner
          _buildBanner(context),
          const SizedBox(height: 24),

          // Search Bar
          _buildSearchBar(),
          const SizedBox(height: 24),

          // Filter Chips
          _buildFilterChips(),
          const SizedBox(height: 24),

          // Popular Items
          _buildSectionHeader(context, 'Popular Items'),
          const SizedBox(height: 16),
          _buildPopularItemsList(popularItems),
          const SizedBox(height: 24),

          // All Items
          _buildSectionHeader(context, 'All Items'),
          const SizedBox(height: 16),

          // Use the filtered list here
          ..._filteredItems
              .map(
                (item) => MenuItemCard(
                  item: item,
                  onAddToCart: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${item.name} added to cart!')),
                    );
                  },
                ),
              )
              .toList(),

          // --- TEMPORARY DEV BUTTON ---
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () => context.go('/admin/dashboard'),
            child: const Text('(Dev) Go to Admin Panel'),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
          ),
          const SizedBox(height: 16),
          // --------------------------
        ],
      ),
    );
  }

  Widget _buildBanner(BuildContext context) {
    return InkWell(
      onTap: () => context.push('/home/menu'), // Corrected nested route
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          alignment: Alignment.bottomLeft,
          children: [
            Image.asset(
              'assets/images/c burger.jpg', // Add a banner image
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 180,
                  color: Colors.grey[300],
                  alignment: Alignment.center,
                  child: const Text('Image not found'),
                );
              },
            ),
            Container(
              height: 180,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.black.withOpacity(0.6), Colors.transparent],
                  begin: Alignment.bottomCenter,
                  end: Alignment.center,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                "Today's Special",
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search for food...',
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: Colors.grey[200],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildFilterChips() {
    final filters = ['All', 'Veg', 'Non-Veg', 'Budget'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List<Widget>.generate(filters.length, (index) {
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: ChoiceChip(
              label: Text(filters[index]),
              selected: _selectedFilterIndex == index,
              onSelected: (bool selected) {
                if (selected) {
                  // Update state and call filter function to update the list
                  setState(() {
                    _selectedFilterIndex = index;
                    _filterItems();
                  });
                }
              },
              selectedColor: Theme.of(context).primaryColor,
              backgroundColor: Colors.grey[200],
              labelStyle: TextStyle(
                color: _selectedFilterIndex == index
                    ? Colors.black
                    : Colors.grey[700],
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: const BorderSide(color: Colors.transparent),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(
        context,
      ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
    );
  }

  Widget _buildPopularItemsList(List<MenuItem> items) {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Container(
            width: 140,
            margin: const EdgeInsets.only(right: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    item.imageUrl!,
                    height: 120,
                    width: 140,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  item.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(item.price),
              ],
            ),
          );
        },
      ),
    );
  }
}
