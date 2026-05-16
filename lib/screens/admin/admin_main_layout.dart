import 'package:flutter/material.dart';
import 'admin_dashboard_screen.dart';
import 'manage_products_screen.dart';
import 'manage_orders_screen.dart';
import 'manage_users_screen.dart';

/// AdminMainScreen — Root Navigation Shell
/// ─────────────────────────────────────────
/// Ek standard mobile BottomNavigationBar use karta hai
/// puri tarah se mobile screens ke liye design kiya gaya hai.
/// Web-sidebar wali layout ko completely replace karta hai.
class AdminMainScreen extends StatefulWidget {
  const AdminMainScreen({super.key});

  @override
  State<AdminMainScreen> createState() => _AdminMainScreenState();
}

class _AdminMainScreenState extends State<AdminMainScreen> {
  // Currently selected tab index
  int _selectedIndex = 0;

  // ── The 4 main admin screens ─────────────────────────────────────────────
  // IndexedStack use karte hain taaki state preserve rahe jab tab switch ho
  static const List<Widget> _pages = [
    AdminDashboardScreen(),
    ManageProductsScreen(),
    ManageOrdersScreen(),
    ManageUsersScreen(),
  ];

  void _onTabTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF13171E),

      // ── Body: IndexedStack keeps pages alive across tab switches ──────────
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),

      // ── Bottom Navigation Bar ─────────────────────────────────────────────
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onTabTapped,
        type: BottomNavigationBarType.fixed, // Needed for 4+ items
        backgroundColor: const Color(0xFF1A1F29),
        selectedItemColor: Colors.deepPurpleAccent,
        unselectedItemColor: Colors.white38,
        selectedLabelStyle: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: const TextStyle(fontSize: 10),
        elevation: 12,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_rounded),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory_2_rounded),
            label: 'Products',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_rounded),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people_alt_rounded),
            label: 'Users',
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Backward-compatibility alias:
// Admin ke kuch parts jo AdminMainLayout import karte hain, woh bhi kaam kare.
// ─────────────────────────────────────────────────────────────────────────────
typedef AdminMainLayout = AdminMainScreen;
