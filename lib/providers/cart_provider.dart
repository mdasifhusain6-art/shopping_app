import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';

// Ye provider class cart ke objects ko manage aur update karne ka kaam karti hai
class CartProvider with ChangeNotifier {
  // Map use kiya hai taaki product ID se easily item dhoondh sakein
  Map<String, CartItem> _items = {};

  // Cart ke saare items getter se fetch karne ke liye
  Map<String, CartItem> get items {
    return {..._items};
  }

  // Total cart me kitne unique items hain ye return karega
  int get itemCount {
    return _items.length;
  }

  // Cart ka total bill amount calculate karne wala logic
  double get totalAmount {
    var total = 0.0;
    _items.forEach((key, cartItem) {
      total += cartItem.price * cartItem.quantity;
    });
    return total;
  }

  // Naya item cart me daalne ya existing item ki quantity badhane ka logic
  void addItem(String productId, double price, String title) {
    if (_items.containsKey(productId)) {
      // Agar item pehle se hai toh sirf quantity increase karo
      _items.update(
        productId,
        (existingCartItem) => CartItem(
          id: existingCartItem.id,
          productTitle: existingCartItem.productTitle,
          price: existingCartItem.price,
          quantity: existingCartItem.quantity + 1,
        ),
      );
    } else {
      // Agar item first time add ho raha hai toh naya object banao
      _items.putIfAbsent(
        productId,
        () => CartItem(
          id: DateTime.now().toString(),
          productTitle: title,
          price: price,
          quantity: 1,
        ),
      );
    }
    notifyListeners(); // UI ko update ke baare mein notify karo
  }

  // Kisi specific product ko cart se poori tarah hatane ke liye
  void removeItem(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  // Product ki current quantity check karne ke liye (e.g steppers ke liye)
  int getProductQuantity(String productId) {
    if (_items.containsKey(productId)) {
      return _items[productId]!.quantity;
    }
    return 0;
  }

  // Quantity 1 se reduce karna, agar 0 ho jaye toh cart se hata dena
  void removeSingleItem(String productId) {
    if (!_items.containsKey(productId)) {
      return;
    }
    if (_items[productId]!.quantity > 1) {
      _items.update(
        productId,
        (existingCartItem) => CartItem(
          id: existingCartItem.id,
          productTitle: existingCartItem.productTitle,
          price: existingCartItem.price,
          quantity: existingCartItem.quantity - 1,
        ),
      );
    } else {
      _items.remove(productId);
    }
    notifyListeners();
  }

  // Checkout hone ke baad cart ko khali karne wala method
  void clearCart() {
    _items = {};
    notifyListeners();
  }
}
