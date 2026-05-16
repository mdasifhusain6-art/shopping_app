// Ye class shopping cart me add hone wale har ek item ko represent karti hai
class CartItem {
  final String id;
  final String productTitle;
  final int quantity;
  final double price;

  CartItem({
    required this.id,
    required this.productTitle,
    required this.quantity,
    required this.price,
  });
}
