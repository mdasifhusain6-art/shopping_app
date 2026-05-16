import 'package:flutter/foundation.dart';
import '../models/product.dart';

// Ye provider pure app ke products listing aur favorites tracking ko manage karta hai
class ProductsProvider with ChangeNotifier {
  // Initially list empty aayegi; aage chal ke API fetch par list update hogi
  List<Product> _items = [];

  // API call fetch hone ka loading state track karne ke liye indicator
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // Placeholder static dummy data jab real backend se connect na ho toh UI fetch karne ke liye
  static final List<Product> _dummyData = [
    // ── Audio ──────────────────────────────────────────────────────────────
    Product(
      id: 'p1',
      title: 'Sony WH-1000XM5 Headphones',
      description: 'Industry-leading noise cancellation with 30-hour battery life and premium sound.',
      price: 27990.00,
      originalPrice: 34990.00,
      imageUrl: 'https://images.unsplash.com/photo-1618366712010-f4ae9c647dcb?w=600&q=80',
      rating: 4.8,
      reviewCount: 342,
      category: 'Audio',
      stock: 28,
    ),
    Product(
      id: 'p6',
      title: 'Bose QuietComfort 45',
      description: 'Balanced, clear sound with TriPort acoustic architecture and 24h battery.',
      price: 24990.00,
      originalPrice: 29900.00,
      imageUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600&q=80',
      rating: 4.6,
      reviewCount: 215,
      category: 'Audio',
      stock: 15,
    ),

    // ── Wearables ──────────────────────────────────────────────────────────
    Product(
      id: 'p2',
      title: 'Apple Watch Ultra 2',
      description: 'Precision dual-frequency GPS, 60h battery, titanium case for extreme adventures.',
      price: 89900.00,
      originalPrice: 96900.00,
      imageUrl: 'https://images.unsplash.com/photo-1551816230-ef5deaed4a26?w=600&q=80',
      rating: 4.9,
      reviewCount: 1205,
      category: 'Wearables',
      stock: 9,
    ),
    Product(
      id: 'p7',
      title: 'Samsung Galaxy Watch 7',
      description: 'Advanced health tracking with BioActive Sensor, 40h battery, and sleep analytics.',
      price: 29999.00,
      originalPrice: 34999.00,
      imageUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&q=80',
      rating: 4.5,
      reviewCount: 438,
      category: 'Wearables',
      stock: 42,
    ),

    // ── Computing ──────────────────────────────────────────────────────────
    Product(
      id: 'p3',
      title: 'MacBook Pro M4',
      description: '14" Liquid Retina XDR, M4 chip, 18GB unified memory, 22h battery life.',
      price: 169900.00,
      originalPrice: 189900.00,
      imageUrl: 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=600&q=80',
      rating: 4.9,
      reviewCount: 892,
      category: 'Computing',
      stock: 5,
    ),
    Product(
      id: 'p4',
      title: 'Keychron Q1 Pro Keyboard',
      description: 'Wireless QMK/VIA mechanical keyboard with aluminum body and RGB backlight.',
      price: 16999.00,
      originalPrice: 19999.00,
      imageUrl: 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=600&q=80',
      rating: 4.6,
      reviewCount: 89,
      category: 'Computing',
      stock: 50,
    ),
    Product(
      id: 'p5',
      title: 'Logitech MX Master 3S Mouse',
      description: '8K DPI optical sensor, near-silent clicks, MagSpeed scroll — works on glass.',
      price: 8499.00,
      originalPrice: 10995.00,
      imageUrl: 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?w=600&q=80',
      rating: 4.8,
      reviewCount: 456,
      category: 'Computing',
      stock: 3,
    ),
  ];

  // Async method to simulate network delay aur products load karna
  Future<void> fetchAndSetProducts() async {
    // Agar list pehle hi popualte ho chuki hai toh duplicate API request rokne ke liye
    if (_items.isNotEmpty) return;

    _isLoading = true;
    notifyListeners(); // UI spinner shuru karne ke liye signal

    try {
      // 1. Backend network delay ko exact simulate kar rahe hain
      await Future.delayed(const Duration(milliseconds: 1500));

      // 2. Data load karna dummyData list se (real scenario me JSON parser use hota)
      _items = List.from(_dummyData);
    } catch (error) {
      // 3. Error UI tak proper propagate karne ke liye throw karna
      rethrow;
    } finally {
      // 4. Loading process terminate karna, chahe success ho ya error
      _isLoading = false;
      notifyListeners();
    }
  }

  // Bahari widget tree me original reference pasand na aaye isliye copy (spread operator) return kar rahe
  List<Product> get items {
    return [..._items];
  }

  // Sirf specifically favorite items ko filter karke list pass karna (WishlistScreen ke liye)
  List<Product> get favoriteItems {
    return _items.where((prod) => prod.isFavorite).toList();
  }

  // Kisi single product detail nikaalne ke liye iteration method
  Product findById(String id) {
    return _items.firstWhere((prod) => prod.id == id);
  }

  // Product screen pe heart icon press karne par state toggle aur persist karna
  void toggleFavorite(String id) {
    final curProduct = findById(id);
    curProduct.isFavorite = !curProduct.isFavorite;
    notifyListeners();
  }

  // ── Admin CRUD Methods ───────────────────────────────────────────────────

  /// Naya product add karna (Admin Panel ke liye)
  void addProduct(Product product) {
    _items.add(product);
    notifyListeners();
  }

  /// Existing product delete karna ID ke basis par
  void deleteProduct(String id) {
    _items.removeWhere((p) => p.id == id);
    notifyListeners();
  }

  /// Existing product ko update karna (price, stock, title etc.)
  void updateProduct(String id, Product updatedProduct) {
    final index = _items.indexWhere((p) => p.id == id);
    if (index >= 0) {
      _items[index] = updatedProduct;
      notifyListeners();
    }
  }

  // Low stock products — Admin Dashboard card ke liye (stock < 10)
  List<Product> get lowStockItems {
    return _items.where((p) => p.stock < 10).toList();
  }
}
