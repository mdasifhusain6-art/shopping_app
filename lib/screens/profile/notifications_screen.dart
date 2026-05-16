import 'package:flutter/material.dart';

// Notifications screen — distinct visual treatment for new vs read alerts ke saath
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      {
        'title': 'Order Shipped! 🚚',
        'description': 'Your Apple Watch Ultra 2 has been shipped and is on its way to you.',
        'time': '2 hours ago',
        'icon': Icons.local_shipping_rounded,
        'isNew': true,
        'color': const Color(0xFF6C63FF),
      },
      {
        'title': '50% Off Sale 🔥',
        'description': 'Festive tech sale is live! Grab huge discounts on headphones & laptops.',
        'time': '1 day ago',
        'icon': Icons.local_offer_rounded,
        'isNew': false,
        'color': const Color(0xFFFFC107),
      },
      {
        'title': 'Policy Update 🔒',
        'description': 'We have updated our Terms & Privacy Policy. Tap to review changes.',
        'time': '3 days ago',
        'icon': Icons.security_rounded,
        'isNew': false,
        'color': Colors.white38,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF0D1117),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1F2E),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('Notifications',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text('Mark all read',
                style: TextStyle(color: Color(0xFF6C63FF), fontSize: 13)),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
        itemCount: notifications.length,
        separatorBuilder: (_, i) => const SizedBox(height: 10),
        itemBuilder: (ctx, index) {
          final notif = notifications[index];
          final bool isNew = notif['isNew'] as bool;
          final Color color = notif['color'] as Color;

          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isNew
                  ? const Color(0xFF1E2236)
                  : const Color(0xFF151B2B),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: isNew
                    ? const Color(0xFF6C63FF).withValues(alpha: 0.3)
                    : Colors.white.withValues(alpha: 0.05),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(notif['icon'] as IconData, color: color, size: 22),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              notif['title'] as String,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: isNew
                                    ? FontWeight.bold
                                    : FontWeight.w500,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          if (isNew)
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                  color: Color(0xFF6C63FF),
                                  shape: BoxShape.circle),
                            ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Text(
                        notif['description'] as String,
                        style: const TextStyle(
                            color: Colors.white54, fontSize: 13, height: 1.4),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        notif['time'] as String,
                        style: const TextStyle(
                            color: Colors.white24, fontSize: 11),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
