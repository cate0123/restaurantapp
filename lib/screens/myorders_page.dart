
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/notification_service.dart';
import '../services/orders_service.dart';

class MyordersPage extends StatelessWidget {
  const MyordersPage({super.key});

  Color _statusColor(String status) {
    switch (status) {
      case 'Delivered':
        return Colors.green;
      case 'Preparing':
        return Colors.orange;
      case 'Shipped':
        return Colors.purple;
      default:
        return Colors.blue; // Placed
    }
  }

  @override
  Widget build(BuildContext context) {
    // Get the logged-in user's email.
    final email = AuthService.instance.email?.toLowerCase();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('My Orders'),
      ),
      body: ValueListenableBuilder<List<Order>>(
        valueListenable: OrdersService.instance.orders,
        builder: (context, allOrders, _) {
          // Show only orders belonging to the logged-in user.
          final orders = email == null
              ? <Order>[]
              : allOrders
                  .where(
                    (order) =>
                        order.userEmail.toLowerCase() == email,
                  )
                  .toList();

          if (orders.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.receipt_long,
                    size: 72,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'No orders yet',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Your placed orders will show up here.',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];
              final color = _statusColor(order.status);

              return Card(
                margin: const EdgeInsets.symmetric(
                  vertical: 6,
                  horizontal: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                clipBehavior: Clip.antiAlias,
                child: ExpansionTile(
                  shape: const Border(),
                  collapsedShape: const Border(),
                  leading: CircleAvatar(
                    backgroundColor: Colors.blue.shade50,
                    child: Icon(
                      Icons.receipt_long,
                      color: Colors.blue.shade700,
                    ),
                  ),
                  title: Text(
                    'Order #${order.id}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(formatDateTime(order.date)),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: color.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                order.status,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: color,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'R ${order.total.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  childrenPadding: const EdgeInsets.fromLTRB(
                    16, 0, 16, 16,
                  ),
                  expandedCrossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    const Divider(),
                    for (final item in order.items)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                '${item.quantity} x ${item.food.name}',
                              ),
                            ),
                            Text(
                              'R ${item.total.toStringAsFixed(2)}',
                            ),
                          ],
                        ),
                      ),
                    const Divider(),
                    Text('Payment: ${order.paymentMethod}'),
                    const SizedBox(height: 4),
                    Text('Deliver to: ${order.address}'),
                    if (order.notes.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text('Notes: ${order.notes}'),
                    ],
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
