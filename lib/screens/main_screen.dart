import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';
import '../widgets/sculpted_bottom_nav_bar.dart';

import 'products_screen.dart';
import 'shopping_screen.dart';
import 'profile_screen.dart';
import 'cart_screen.dart';
import 'wishlist_screen.dart';

/// Root screen of the app. Holds the global AppBar and the custom BottomNavBar,
/// ensuring the header remains constant while switching tabs.
// Ye app ka root ya main container screen hai jo bottom navigation aur global top app bar ko har sub-tab par static rakhta hai
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // Tracks which tab is currently selected (0 = Home, 1 = Shopping, 2 = Profile)
  int _currentIndex = 0;

  // The screens corresponding to each tab
  static const List<Widget> _screens = [
    ProductsScreen(),   // Tab 0 — Home / Product Catalog (Grid)
    ShoppingScreen(),   // Tab 1 — Shopping (Horizontal List)
    WishlistScreen(),   // Tab 2 — Wishlist
    ProfileScreen(),    // Tab 3 — Profile
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      
      // ── Global App Bar ──────────────────────────────────────────
      // Ye header bar har tab (Home, Shopping, Profile) me stable rehta hai taaki UI jitter na kare
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF1E2236), Color(0xFF151B2B)],
            ),
            border: Border(
              bottom: BorderSide(color: Color(0xFF2A2F42), width: 1),
            ),
          ),
        ),
        elevation: 0,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Custom overlapping bags logo
            SizedBox(
              width: 34,
              height: 34,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    left: 0,
                    top: 2,
                    child: Icon(Icons.shopping_bag,
                        color: const Color(0xFF2DD4BF), size: 24),
                  ),
                  Positioned(
                    left: 10,
                    top: 8,
                    child: Icon(Icons.shopping_bag,
                        color: const Color(0xFFFB7185), size: 24),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            const Text(
              'ShopLux',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 22,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        actions: [
          // Cart button with rounded square border
          Consumer<CartProvider>(
            builder: (ctx, cart, _) => GestureDetector(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const CartScreen()),
              ),
              child: Container(
                margin: const EdgeInsets.only(right: 16),
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.03),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: Colors.white.withValues(alpha: 0.1)),
                      ),
                      child: const Icon(Icons.shopping_bag_outlined,
                          color: Colors.white, size: 22),
                    ),
                    if (cart.itemCount > 0)
                      Positioned(
                        right: -4,
                        top: -4,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF6C63FF),
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: const Color(0xFF151B2B), width: 1.5),
                          ),
                          child: Text(
                            '${cart.itemCount}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              height: 1,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),

      // Display the currently selected screen
      body: _screens[_currentIndex],

      // ── Custom Sculpted Bottom Navigation Bar ────────────────────
      // Ye organic premium bottom bar pages ke beech seamlessly switch karta hai
      bottomNavigationBar: SculptedBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
