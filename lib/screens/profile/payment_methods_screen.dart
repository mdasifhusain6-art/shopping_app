import 'package:flutter/material.dart';
import 'add_payment_method_screen.dart';

// Ye screen user ko saved cards aur COD me se active payment mode select karne ka interactive UI deti hai
class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  int _selectedIndex = 0; // Default to the first item (Visa)

  final List<Map<String, dynamic>> methods = [
    {
      'type': 'Visa',
      'number': '**** **** **** 4242',
      'expiry': 'Expires: 12/28',
      'icon': Icons.credit_card,
    },
    {
      'type': 'MasterCard',
      'number': '**** **** **** 8831',
      'expiry': 'Expires: 05/27',
      'icon': Icons.credit_card_outlined,
    },
    {
      'type': 'Cash on Delivery (COD)',
      'number': 'Pay at your doorstep',
      'expiry': '', // No expiry for COD
      'icon': Icons.payments_outlined,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF13171E),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('Payment Methods', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: methods.length,
        itemBuilder: (ctx, index) {
          final method = methods[index];
          final isSelected = index == _selectedIndex;

          return Card(
            color: const Color(0xFF1A1F29),
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(
                color: isSelected ? const Color(0xFF6C63FF) : Colors.transparent,
                width: 2,
              ),
            ),
            elevation: isSelected ? 8 : 3,
            shadowColor: isSelected ? const Color(0xFF6C63FF).withValues(alpha: 0.4) : Colors.black.withValues(alpha: 0.3),
            child: InkWell(
              onTap: () {
                setState(() {
                  _selectedIndex = index;
                });
              },
              borderRadius: BorderRadius.circular(16),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                leading: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2A2A3E),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(method['icon'], color: Colors.white, size: 28),
                ),
                title: Text(
                  method['type'],
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        method['number'],
                        style: const TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                      if ((method['expiry'] as String).isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          method['expiry'],
                          style: const TextStyle(color: Colors.white54, fontSize: 13),
                        ),
                      ]
                    ],
                  ),
                ),
                trailing: isSelected
                    ? const Icon(Icons.check_circle, color: Color(0xFF6C63FF))
                    : const Icon(Icons.radio_button_unchecked, color: Colors.white38),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddPaymentMethodScreen()),
          );
        },
        backgroundColor: const Color(0xFF6C63FF),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Add Card', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
