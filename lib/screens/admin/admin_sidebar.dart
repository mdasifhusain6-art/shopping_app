import 'package:flutter/material.dart';

class AdminSidebar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;

  const AdminSidebar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250, // Fixed width for the sidebar
      color: const Color(0xFF1A1F29), // Surface/Cards Color
      child: Column(
        children: [
          // Sidebar Top Header
          Container(
            height: 80,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: const Text(
              'ShopLux Admin',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
          ),
          // Divider for aesthetics
          const Divider(
            color: Colors.white10,
            height: 1,
            thickness: 1,
          ),
          const SizedBox(height: 10),
          // Menu Items List
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                _buildMenuItem(0, Icons.dashboard_rounded, 'Dashboard'),
                _buildMenuItem(1, Icons.inventory_2_rounded, 'Products'),
                _buildMenuItem(2, Icons.category_rounded, 'Categories'),
                _buildMenuItem(3, Icons.shopping_cart_rounded, 'Orders'),
                _buildMenuItem(4, Icons.people_alt_rounded, 'Users'),
                _buildMenuItem(5, Icons.settings_rounded, 'Settings'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Helper method to build a sleek menu item
  Widget _buildMenuItem(int index, IconData icon, String title) {
    final isSelected = selectedIndex == index;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isSelected ? Colors.deepPurple : Colors.transparent, // Active state background
        borderRadius: BorderRadius.circular(10), // Rounded corners
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isSelected ? Colors.white : Colors.grey, // Active state icon color
          size: 22,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey, // Active state text color
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
        onTap: () => onItemSelected(index),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
        dense: true,
      ),
    );
  }
}
