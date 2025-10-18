import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

enum PaymentMethod { upi, wallet, cod }

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  PaymentMethod _selectedMethod = PaymentMethod.upi;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Payment Method',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildPaymentOption(
              title: 'UPI',
              value: PaymentMethod.upi,
            ),
            _buildPaymentOption(
              title: 'Wallet Balance',
              value: PaymentMethod.wallet,
            ),
            _buildPaymentOption(
              title: 'Cash on Delivery',
              value: PaymentMethod.cod,
            ),
            const SizedBox(height: 32),
            Text(
              'Order Summary',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildOrderSummary(),
          ],
        ),
      ),
      bottomNavigationBar: _buildConfirmButton(),
    );
  }

  Widget _buildPaymentOption(
      {required String title, required PaymentMethod value}) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: _selectedMethod == value
              ? Theme.of(context).primaryColor
              : Colors.grey.shade300,
          width: 1.5,
        ),
      ),
      child: RadioListTile<PaymentMethod>(
        title: Text(title),
        value: value,
        groupValue: _selectedMethod,
        onChanged: (PaymentMethod? value) {
          if (value != null) {
            setState(() {
              _selectedMethod = value;
            });
          }
        },
        activeColor: Theme.of(context).primaryColor,
      ),
    );
  }

  Widget _buildOrderSummary() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _summaryRow('Subtotal', '\$12.50'),
            const SizedBox(height: 8),
            _summaryRow('Delivery Fee', '\$2.00'),
            const Divider(height: 24),
            _summaryRow('Total', '\$14.50', isTotal: true),
          ],
        ),
      ),
    );
  }

  Widget _summaryRow(String title, String amount, {bool isTotal = false}) {
    final style = isTotal
        ? Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)
        : Theme.of(context).textTheme.bodyLarge;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: style),
        Text(amount, style: style),
      ],
    );
  }

  Widget _buildConfirmButton() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ElevatedButton(
        onPressed: () {
          // TODO: Implement order confirmation logic
          context.go('/tracking');
        },
        child: const Text('Confirm Order'),
      ),
    );
  }
}