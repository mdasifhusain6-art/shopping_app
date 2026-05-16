import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../providers/products_provider.dart';
import '../providers/cart_provider.dart';
import '../screens/product_detail_screen.dart';
import '../utils/currency_helper.dart';

/// Horizontal product card for the Shopping tab.
/// Advanced features: Wishlist Overlay, Ratings, Dynamic Strikethrough Pricing, and Quantity Stepper.
// Ye ListCard component explicitly Shopping Tab list view me use ho raha hai for a wider, more detailed UI experience
class ListCard extends StatelessWidget {
  final Product product;

  const ListCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    // Listen to CartProvider to dynamically re-render the Add/Stepper button
    final cart = Provider.of<CartProvider>(context);
    // Listen to ProductsProvider to react to favorite toggling
    final productsProvider = Provider.of<ProductsProvider>(context);
    final currentProduct = productsProvider.findById(product.id);

    final quantity = cart.getProductQuantity(currentProduct.id);
    final hasDiscount = currentProduct.originalPrice > currentProduct.price;
    final discountPercent = hasDiscount
        ? (((currentProduct.originalPrice - currentProduct.price) /
                    currentProduct.originalPrice) *
                100)
            .round()
        : 0;

    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) =>
                ProductDetailScreen(productId: currentProduct.id),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        height: 140, // Fixed height
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E2E), // Dark blue-gray background
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // ── Left Side: Image with Wishlist Stack ─────────────────────────────
            SizedBox(
              width: 140,
              height: 140,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      bottomLeft: Radius.circular(16),
                    ),
                    child: Hero(
                      tag: 'list_${currentProduct.id}', // Unique tag
                      child: Image.network(
                        currentProduct.imageUrl,
                        height: 140,
                        width: 140,
                        fit: BoxFit.cover,
                        // Image fetch hote waqt shimmer/loading indicator dikhata hai
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Container(
                            height: 140,
                            width: 140,
                            color: const Color(0xFF1A1F29),
                            child: const Center(
                              child: CircularProgressIndicator(
                                color: Color(0xFF6C63FF),
                                strokeWidth: 2,
                              ),
                            ),
                          );
                        },
                        // URL fail hone par broken image ki jagah clean fallback dikhata hai
                        errorBuilder: (ctx, err, trace) => Container(
                          height: 140,
                          width: 140,
                          color: const Color(0xFF13171E),
                          child: const Center(
                            child: Icon(
                              Icons.image_not_supported,
                              color: Colors.white38,
                              size: 40,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Heart Icon overlay
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      height: 32,
                      width: 32,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.4),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        iconSize: 18,
                        icon: Icon(
                          currentProduct.isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: currentProduct.isFavorite
                              ? const Color(0xFFFF6B6B)
                              : Colors.white,
                        ),
                        onPressed: () {
                          productsProvider.toggleFavorite(currentProduct.id);
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ── Right Side: Stacked Info Content ──────────────────────────────────
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      currentProduct.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),

                    // Ratings Row
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          '${currentProduct.rating}',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '(${currentProduct.reviewCount})',
                          style: const TextStyle(
                            color: Colors.white38,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    // ── Dynamic Pricing Block ─────────────────────────────────────
                    // Original price aur active discounted price ka calculation base UI render block
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (hasDiscount) // Show strikethrough & tag if discounted
                          Row(
                            children: [
                              Text(
                                formatCurrency(currentProduct.originalPrice),
                                style: const TextStyle(
                                  color: Colors.white38,
                                  fontSize: 12,
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFF6B6B).withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  '$discountPercent% OFF',
                                  style: const TextStyle(
                                    color: Color(0xFFFF6B6B),
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        const SizedBox(height: 2),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            // Current Active Price
                            Expanded(
                              child: Text(
                                formatCurrency(currentProduct.price),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Color(0xFF7DF9C4),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),

                            // ── Dynamic Add Button / Stepper Logic ─────────────────
                            if (quantity == 0)
                              SizedBox(
                                height: 32,
                                child: ElevatedButton(
                                  onPressed: () {
                                    cart.addItem(currentProduct.id,
                                        currentProduct.price, currentProduct.title);
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF6C63FF),
                                    foregroundColor: Colors.white,
                                    elevation: 0,
                                    padding:
                                        const EdgeInsets.symmetric(horizontal: 12),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  child: const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.shopping_cart, size: 14),
                                      SizedBox(width: 4),
                                      Text('Add', style: TextStyle(fontSize: 12)),
                                    ],
                                  ),
                                ),
                              )
                            else
                              Container(
                                height: 32,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF2A2A3E),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: const Color(0xFF6C63FF)),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(
                                          minWidth: 32, minHeight: 32),
                                      icon: const Icon(Icons.remove,
                                          color: Colors.white, size: 16),
                                      onPressed: () {
                                        cart.removeSingleItem(currentProduct.id);
                                      },
                                    ),
                                    Text(
                                      '$quantity',
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14),
                                    ),
                                    IconButton(
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(
                                          minWidth: 32, minHeight: 32),
                                      icon: const Icon(Icons.add,
                                          color: Colors.white, size: 16),
                                      onPressed: () {
                                        cart.addItem(currentProduct.id,
                                            currentProduct.price, currentProduct.title);
                                      },
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
