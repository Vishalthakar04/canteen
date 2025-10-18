import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PickupDeliveryScreen extends StatefulWidget {
  const PickupDeliveryScreen({super.key});

  @override
  State<PickupDeliveryScreen> createState() => _PickupDeliveryScreenState();
}

class _PickupDeliveryScreenState extends State<PickupDeliveryScreen> {
  // 0 for Self-pickup, 1 for Delivery
  int _selectedOption = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose Option'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Segmented Button for Pickup/Delivery
            _buildSegmentedControl(),
            const SizedBox(height: 24),

            // --- Start of Interactive Section ---
            // The content here will change based on the selected option
            if (_selectedOption == 0)
              _buildSelfPickupInfo()
            else
              _buildDeliveryInfo(),
            // --- End of Interactive Section ---
          ],
        ),
      ),
      bottomNavigationBar: _buildContinueButton(),
    );
  }

  Widget _buildSegmentedControl() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
      ),
      child: ToggleButtons(
        isSelected: [_selectedOption == 0, _selectedOption == 1],
        onPressed: (index) {
          setState(() {
            _selectedOption = index;
          });
        },
        borderRadius: BorderRadius.circular(12),
        selectedColor: Colors.black,
        color: Colors.grey[600],
        fillColor: Colors.white,
        renderBorder: false,
        children: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 48.0),
            child: Text('Self-pickup', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 48.0),
            child: Text('Delivery', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  // Widget shown when "Self-pickup" is selected
  Widget _buildSelfPickupInfo() {
    return Column(
      children: [
        Text(
          'Your order will be ready for pickup at the canteen. Please check the estimated time below.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 24),
        Card(
          color: Colors.grey[100],
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: const ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.storefront_outlined, color: Colors.grey),
            ),
            title: Text('Canteen', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('Estimated time: 15-20 minutes'),
          ),
        ),
      ],
    );
  }

  // Widget shown when "Delivery" is selected
  Widget _buildDeliveryInfo() {
    return Column(
      children: [
        Text(
          'Your order will be delivered to your location. Please provide the details below.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 24),
        Card(
          color: Colors.grey[100],
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  decoration: InputDecoration(
                    labelText: 'Hostel Name / Building',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  decoration: InputDecoration(
                    labelText: 'Room Number',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContinueButton() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ElevatedButton(
        onPressed: () {
          // Navigate to the actual payment screen
          context.push('/payment');
        },
        child: const Text('Continue to Payment'),
      ),
    );
  }
}