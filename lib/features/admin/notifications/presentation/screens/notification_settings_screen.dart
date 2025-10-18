import 'package:flutter/material.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() => _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState extends State<NotificationSettingsScreen> {
  // State variables to hold the value of each switch
  bool _newOrders = true;
  bool _orderReady = false;
  bool _orderPickedUp = true;
  bool _orderCancelled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildSectionHeader(context, 'Order Alerts'),
          const SizedBox(height: 8),
          _buildNotificationToggle(
            title: 'New Orders',
            subtitle: 'Receive alerts for new orders',
            value: _newOrders,
            onChanged: (newValue) {
              setState(() => _newOrders = newValue);
              // TODO: Save this preference to the database
            },
          ),
          const SizedBox(height: 24),
          _buildSectionHeader(context, 'Order Status'),
          const SizedBox(height: 8),
          _buildNotificationToggle(
            title: 'Order Ready',
            subtitle: 'Notify students when their order is ready',
            value: _orderReady,
            onChanged: (newValue) {
              setState(() => _orderReady = newValue);
              // TODO: Save this preference to the database
            },
          ),
          _buildNotificationToggle(
            title: 'Order Picked Up',
            subtitle: 'Notify students when their order is picked up',
            value: _orderPickedUp,
            onChanged: (newValue) {
              setState(() => _orderPickedUp = newValue);
              // TODO: Save this preference to the database
            },
          ),
          _buildNotificationToggle(
            title: 'Order Cancelled',
            subtitle: 'Notify students when their order is cancelled',
            value: _orderCancelled,
            onChanged: (newValue) {
              setState(() => _orderCancelled = newValue);
              // TODO: Save this preference to the database
            },
          ),
        ],
      ),
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
    );
  }

  Widget _buildNotificationToggle({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    // SwitchListTile is the perfect widget for a setting with a title, subtitle, and a toggle.
    return SwitchListTile(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
      value: value,
      onChanged: onChanged,
      activeColor: Theme.of(context).primaryColor,
      contentPadding: EdgeInsets.zero,
    );
  }
}