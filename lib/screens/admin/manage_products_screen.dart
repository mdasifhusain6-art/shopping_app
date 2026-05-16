import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/product.dart';
import '../../providers/products_provider.dart';

/// Manage Products Screen
/// Real products ka list with swipe-to-delete, low-stock highlight, and Add dialog.
class ManageProductsScreen extends StatelessWidget {
  const ManageProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductsProvider>();
    final products = provider.items;

    return Scaffold(
      backgroundColor: const Color(0xFF13171E),
      appBar: AppBar(
        title: Text('Products (${products.length})'),
        backgroundColor: const Color(0xFF1A1F29),
        elevation: 0,
        foregroundColor: Colors.white,
      ),
      body: products.isEmpty
          ? const Center(
              child: Text('No products yet. Add one!', style: TextStyle(color: Colors.white54)),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                final isLowStock = product.stock < 10;

                return Dismissible(
                  key: ValueKey(product.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.redAccent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.delete, color: Colors.white),
                        Text('Delete', style: TextStyle(color: Colors.white, fontSize: 12)),
                      ],
                    ),
                  ),
                  confirmDismiss: (direction) async {
                    return await _confirmDelete(context, product.title);
                  },
                  onDismissed: (direction) {
                    context.read<ProductsProvider>().deleteProduct(product.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('"${product.title}" deleted.'),
                        backgroundColor: const Color(0xFF1A1F29),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  child: Card(
                    color: const Color(0xFF1A1F29),
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: isLowStock
                          ? const BorderSide(color: Colors.orangeAccent, width: 1)
                          : BorderSide.none,
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          product.imageUrl,
                          width: 56,
                          height: 56,
                          fit: BoxFit.cover,
                          errorBuilder: (ctx, e, st) => Container(
                            width: 56,
                            height: 56,
                            color: Colors.white12,
                            child: const Icon(Icons.image, color: Colors.white54),
                          ),
                        ),
                      ),
                      title: Text(
                        product.title,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Row(
                        children: [
                          Text(
                            '₹${product.price.toStringAsFixed(0)}',
                            style: const TextStyle(color: Colors.deepPurpleAccent, fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(width: 12),
                          Icon(
                            Icons.circle,
                            size: 8,
                            color: isLowStock ? Colors.orangeAccent : Colors.greenAccent,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Stock: ${product.stock}',
                            style: TextStyle(
                              color: isLowStock ? Colors.orangeAccent : Colors.white54,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.edit, color: Colors.deepPurple),
                        onPressed: () => _showEditDialog(context, product),
                      ),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.deepPurple,
        onPressed: () => _showAddDialog(context),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Add Product', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  Future<bool?> _confirmDelete(BuildContext context, String title) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1A1F29),
        title: const Text('Delete Product?', style: TextStyle(color: Colors.white)),
        content: Text(
          'Are you sure you want to delete "$title"?',
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel', style: TextStyle(color: Colors.white54)),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete', style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
  }

  void _showAddDialog(BuildContext context) {
    final titleCtrl = TextEditingController();
    final priceCtrl = TextEditingController();
    final stockCtrl = TextEditingController();
    final imageCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1A1F29),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(20, 20, 20, MediaQuery.of(ctx).viewInsets.bottom + 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Add New Product', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _inputField('Product Name', titleCtrl),
            const SizedBox(height: 12),
            _inputField('Price (₹)', priceCtrl, keyboardType: TextInputType.number),
            const SizedBox(height: 12),
            _inputField('Stock Count', stockCtrl, keyboardType: TextInputType.number),
            const SizedBox(height: 12),
            _inputField('Image URL (optional)', imageCtrl),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  if (titleCtrl.text.isEmpty || priceCtrl.text.isEmpty) return;
                  context.read<ProductsProvider>().addProduct(Product(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    title: titleCtrl.text.trim(),
                    description: '',
                    price: double.tryParse(priceCtrl.text) ?? 0,
                    originalPrice: double.tryParse(priceCtrl.text) ?? 0,
                    imageUrl: imageCtrl.text.trim(),
                    rating: 0,
                    reviewCount: 0,
                    category: 'Other',
                    stock: int.tryParse(stockCtrl.text) ?? 0,
                  ));
                  Navigator.of(ctx).pop();
                },
                child: const Text('Add Product', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditDialog(BuildContext context, Product product) {
    final priceCtrl = TextEditingController(text: product.price.toStringAsFixed(0));
    final stockCtrl = TextEditingController(text: product.stock.toString());

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1A1F29),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(20, 20, 20, MediaQuery.of(ctx).viewInsets.bottom + 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Edit: ${product.title}', style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _inputField('Price (₹)', priceCtrl, keyboardType: TextInputType.number),
            const SizedBox(height: 12),
            _inputField('Stock Count', stockCtrl, keyboardType: TextInputType.number),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  context.read<ProductsProvider>().updateProduct(product.id, Product(
                    id: product.id,
                    title: product.title,
                    description: product.description,
                    price: double.tryParse(priceCtrl.text) ?? product.price,
                    originalPrice: product.originalPrice,
                    imageUrl: product.imageUrl,
                    rating: product.rating,
                    reviewCount: product.reviewCount,
                    category: product.category,
                    isFavorite: product.isFavorite,
                    stock: int.tryParse(stockCtrl.text) ?? product.stock,
                  ));
                  Navigator.of(ctx).pop();
                },
                child: const Text('Save Changes', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _inputField(String hint, TextEditingController controller, {TextInputType? keyboardType}) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white38),
        filled: true,
        fillColor: const Color(0xFF13171E),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
