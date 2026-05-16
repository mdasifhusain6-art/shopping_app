import 'package:flutter/material.dart';
import '../models/category.dart';

class CategoriesProvider with ChangeNotifier {
  final List<Category> _items = [
    Category(id: 'c1', title: 'Electronics', icon: Icons.devices),
    Category(id: 'c2', title: 'Fashion', icon: Icons.checkroom),
    Category(id: 'c3', title: 'Home', icon: Icons.home),
    Category(id: 'c4', title: 'Beauty', icon: Icons.face),
    Category(id: 'c5', title: 'Sports', icon: Icons.sports_basketball),
  ];

  List<Category> get items => [..._items];

  void addCategory(String title, IconData icon) {
    final newCategory = Category(
      id: DateTime.now().toString(),
      title: title,
      icon: icon,
    );
    _items.add(newCategory);
    notifyListeners();
  }

  void updateCategory(String id, String newTitle, IconData newIcon) {
    final index = _items.indexWhere((cat) => cat.id == id);
    if (index >= 0) {
      _items[index] = Category(id: id, title: newTitle, icon: newIcon);
      notifyListeners();
    }
  }

  void deleteCategory(String id) {
    _items.removeWhere((cat) => cat.id == id);
    notifyListeners();
  }
}
