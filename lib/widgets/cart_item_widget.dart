import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/cart_item.dart';
import '../providers/cart_provider.dart';
import '../utils/currency_helper.dart';

/// A widget that represents a single item row in the CartScreen.
// Ye component ek custom ListTile row hai jo cart session me selected item, uski qty aur cumulative price display karta hai
class CartItemWidget extends StatelessWidget {
  final String productId;
  final CartItem cartItem;

  const CartItemWidget({
    super.key,
    required this.productId,
    required this.cartItem,
  });

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context, listen: false);

    return Card(
      color: const Color(0xFF1E1E2E),
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        // Quantity badge on the left
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF6C63FF),
          child: Text(
            'x${cartItem.quantity}',
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        title: Text(
          cartItem.productTitle,
          style: const TextStyle(
              color: Colors.white, fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          'Unit price: ${formatCurrency(cartItem.price)}',
          style: const TextStyle(color: Colors.white54, fontSize: 12),
        ),
        // Subtotal for this item
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              formatCurrency(cartItem.price * cartItem.quantity),
              style: const TextStyle(
                color: Color(0xFF7DF9C4),
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
            const SizedBox(width: 8),
            // Remove item button
            GestureDetector(
              onTap: () => cart.removeItem(productId),
              child: const Icon(Icons.delete_forever_outlined,
                  color: Color(0xFFFF6B6B), size: 22),
            ),
          ],
        ),
      ),
    );
  }
}
