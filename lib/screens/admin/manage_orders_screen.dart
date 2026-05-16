import 'package:flutter/material.dart';

/// Manage Orders Screen
/// Mock orders with a real dropdown to update order status.
class ManageOrdersScreen extends StatefulWidget {
  const ManageOrdersScreen({super.key});

  @override
  State<ManageOrdersScreen> createState() => _ManageOrdersScreenState();
}

class _ManageOrdersScreenState extends State<ManageOrdersScreen> {
  static const List<String> _statusOptions = ['Pending', 'Processing', 'Shipped', 'Delivered'];

  // Mock orders list — replace with real provider when orders model is added
  final List<Map<String, dynamic>> _orders = List.generate(8, (i) => {
    'id': 'ORD-2026${(1000 + i)}',
    'date': '${26 - i} Mar 2026',
    'amount': 999.0 * (i + 1),
    'status': 'Pending',
    'customer': 'Customer ${i + 1}',
    'items': '${i + 1} item(s)',
  });

  Color _statusColor(String status) {
    switch (status) {
      case 'Delivered': return Colors.greenAccent;
      case 'Shipped':   return Colors.blueAccent;
      case 'Processing': return Colors.orangeAccent;
      default:          return Colors.white38;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF13171E),
      appBar: AppBar(
        title: Text('Manage Orders (${_orders.length})'),
        backgroundColor: const Color(0xFF1A1F29),
        elevation: 0,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _orders.length,
        itemBuilder: (context, index) {
          final order = _orders[index];
          final status = order['status'] as String;

          return Card(
            color: const Color(0xFF1A1F29),
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '#${order['id']}',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                      Text(
                        '₹${(order['amount'] as double).toStringAsFixed(2)}',
                        style: const TextStyle(color: Colors.deepPurpleAccent, fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(order['date'] as String, style: const TextStyle(color: Colors.white54, fontSize: 12)),
                  Text('${order['customer']} • ${order['items']}', style: const TextStyle(color: Colors.white38, fontSize: 12)),
                  const SizedBox(height: 14),

                  // Status Dropdown
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.circle, size: 8, color: _statusColor(status)),
                          const SizedBox(width: 6),
                          Text(
                            'Status',
                            style: const TextStyle(color: Colors.white54, fontSize: 13),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.deepPurple.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.deepPurple.withOpacity(0.5)),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: status,
                            dropdownColor: const Color(0xFF1A1F29),
                            icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
                            isDense: true,
                            onChanged: (String? newValue) {
                              if (newValue != null) {
                                setState(() => _orders[index]['status'] = newValue);
                              }
                            },
                            items: _statusOptions.map((s) => DropdownMenuItem<String>(
                              value: s,
                              child: Text(s, style: TextStyle(color: _statusColor(s))),
                            )).toList(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
