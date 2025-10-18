import 'package:flutter/material.dart';

enum Status { completed, inProgress, pending }

class OrderStatusTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final Status status;

  const OrderStatusTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _buildIcon(context),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: status == Status.pending
                        ? Colors.grey
                        : Colors.black)),
            Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
          ],
        )
      ],
    );
  }

  Widget _buildIcon(BuildContext context) {
    switch (status) {
      case Status.completed:
        return CircleAvatar(
          backgroundColor: Colors.green,
          child: const Icon(Icons.check, color: Colors.white),
        );
      case Status.inProgress:
        return CircleAvatar(
          backgroundColor: Theme.of(context).primaryColor,
          child: const Icon(Icons.timer_outlined, color: Colors.black),
        );
      case Status.pending:
        return CircleAvatar(
          backgroundColor: Colors.grey.shade300,
          child: const Icon(Icons.circle_outlined, color: Colors.white),
        );
    }
  }
}