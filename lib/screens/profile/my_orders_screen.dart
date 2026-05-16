import 'package:flutter/material.dart';
import '../../utils/currency_helper.dart';

// Ye order history page hai — timeline-style status cards with gradient aur color-coded indicators ke saath
class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> orders = [
      {
        'id': '#SL10042',
        'item': 'Sony WH-1000XM5 Headphones',
        'date': '22 Mar 2026',
        'amount': 27990.0,
        'status': 'Delivered',
        'statusColor': const Color(0xFF4CAF50),
        'icon': Icons.check_circle_rounded,
      },
      {
        'id': '#SL10039',
        'item': 'Apple Watch Ultra 2',
        'date': '18 Mar 2026',
        'amount': 89900.0,
        'status': 'In Transit',
        'statusColor': const Color(0xFFFFC107),
        'icon': Icons.local_shipping_rounded,
      },
      {
        'id': '#SL10031',
        'item': 'Logitech MX Master 3S',
        'date': '10 Mar 2026',
        'amount': 9995.0,
        'status': 'Processing',
        'statusColor': const Color(0xFF6C63FF),
        'icon': Icons.hourglass_top_rounded,
      },
      {
        'id': '#SL10018',
        'item': 'MacBook Pro M4',
        'date': '28 Feb 2026',
        'amount': 249900.0,
        'status': 'Cancelled',
        'statusColor': const Color(0xFFFF6B6B),
        'icon': Icons.cancel_rounded,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF0D1117),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1F2E),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('My Orders',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
        itemCount: orders.length,
        itemBuilder: (ctx, index) {
          final order = orders[index];
          final Color color = order['statusColor'] as Color;
          return Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1F2E),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.25),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      order['id'] as String,
                      style: const TextStyle(
                          color: Color(0xFF6C63FF),
                          fontWeight: FontWeight.bold,
                          fontSize: 13),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: color.withValues(alpha: 0.4)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(order['icon'] as IconData, color: color, size: 13),
                          const SizedBox(width: 4),
                          Text(
                            order['status'] as String,
                            style: TextStyle(
                                color: color,
                                fontSize: 12,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  order['item'] as String,
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 15),
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      order['date'] as String,
                      style: const TextStyle(color: Colors.white38, fontSize: 12),
                    ),
                    Text(
                      formatCurrency(order['amount'] as double),
                      style: const TextStyle(
                          color: Color(0xFF7DF9C4),
                          fontWeight: FontWeight.bold,
                          fontSize: 15),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
