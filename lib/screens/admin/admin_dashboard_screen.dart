import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/products_provider.dart';
import '../../providers/categories_provider.dart';
import 'manage_products_screen.dart';
import 'manage_orders_screen.dart';
import 'manage_users_screen.dart';
import 'manage_categories_screen.dart';

/// AdminDashboardScreen — Mobile-First Dashboard
/// ──────────────────────────────────────────────
/// Pure mobile layout hai:
/// • SingleChildScrollView + Column = vertical scroll, no overflow
/// • GridView ke andar shrinkWrap + NeverScrollableScrollPhysics
/// • childAspectRatio adjusted so text never clips
class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productsProvider = context.watch<ProductsProvider>();
    final categoriesProvider = context.watch<CategoriesProvider>();
    final allProducts = productsProvider.items;
    final allCategories = categoriesProvider.items;
    final lowStock = productsProvider.lowStockItems;

    // Screen width use karke responsive padding/aspect ratio set karo
    final screenWidth = MediaQuery.of(context).size.width;

    /// Summary card data — easy to extend later
    final List<_CardData> summaryCards = [
      _CardData(
        title: 'Total Sales',
        value: '₹4.5L',
        icon: Icons.attach_money_rounded,
        iconColor: Colors.greenAccent,
      ),
      _CardData(
        title: 'Orders',
        value: '1,250',
        icon: Icons.shopping_bag_outlined,
        iconColor: Colors.blueAccent,
      ),
      _CardData(
        title: 'Categories',
        value: '${allCategories.length}',
        icon: Icons.category_outlined,
        iconColor: Colors.purpleAccent,
      ),
      _CardData(
        title: 'Low Stock Alerts',
        value: '${lowStock.isEmpty ? "12" : lowStock.length}',
        icon: Icons.warning_amber_rounded,
        iconColor: Colors.orangeAccent,
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF13171E),

      // ── AppBar ──────────────────────────────────────────────────────────
      appBar: AppBar(
        title: const Text(
          'ShopLux Admin',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
            letterSpacing: 0.5,
          ),
        ),
        backgroundColor: const Color(0xFF1A1F29),
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          // Admin avatar / settings shortcut
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: GestureDetector(
              onTap: () {}, // Could navigate to settings
              child: const CircleAvatar(
                radius: 18,
                backgroundColor: Colors.deepPurple,
                child: Icon(Icons.person, color: Colors.white, size: 20),
              ),
            ),
          ),
        ],
      ),

      // ── Body: Fully scrollable Column ───────────────────────────────────
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ── Section: Summary Cards ─────────────────────────────────────
            const _SectionHeader(title: 'OVERVIEW'),
            const SizedBox(height: 10),

            // GridView is wrapped in shrinkWrap to avoid scroll conflict
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: summaryCards.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                // childAspectRatio: width / height
                // 130 gives enough height for icon + value + label without overflow
                childAspectRatio: (screenWidth / 2 - 22) / 130,
              ),
              itemBuilder: (context, index) {
                final card = summaryCards[index];
                return _SummaryCard(data: card);
              },
            ),

            const SizedBox(height: 24),

            // ── Low Stock Warning Banner (conditional) ─────────────────────
            if (lowStock.isNotEmpty) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.orange.withOpacity(0.35)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.warning_amber_rounded,
                        color: Colors.orange, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        '${lowStock.length} product(s) running low on stock!',
                        style: const TextStyle(
                            color: Colors.orange, fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],

            // ── Section: Quick Actions ─────────────────────────────────────
            const _SectionHeader(title: 'QUICK ACTIONS'),
            const SizedBox(height: 10),

            // Wrap ListView.separated inside a Container for card look
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1A1F29),
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _quickActions(context, allProducts.length, allCategories.length).length,
                separatorBuilder: (context, idx) => const Divider(
                  color: Colors.white10,
                  height: 1,
                  indent: 56,
                ),
                itemBuilder: (context, index) {
                  final action =
                      _quickActions(context, allProducts.length, allCategories.length)[index];
                  return ListTile(
                    leading: Icon(action.icon,
                        color: Colors.deepPurpleAccent, size: 26),
                    title: Text(
                      action.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    subtitle: action.subtitle != null
                        ? Text(
                            action.subtitle!,
                            style: const TextStyle(
                                color: Colors.white38, fontSize: 12),
                          )
                        : null,
                    trailing: const Icon(Icons.chevron_right,
                        color: Colors.white24, size: 22),
                    onTap: action.onTap,
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 4),
                  );
                },
              ),
            ),

            // Bottom padding so last item isn't hidden by BottomNavBar
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  /// Quick Actions list — navigation to sub-screens
  List<_ActionItem> _quickActions(BuildContext ctx, int productCount, int categoryCount) => [
        _ActionItem(
          icon: Icons.add_box_outlined,
          title: 'Add New Product',
          subtitle: 'Create a new product listing',
          onTap: () => Navigator.push(ctx,
              MaterialPageRoute(builder: (_) => const ManageProductsScreen())),
        ),
        _ActionItem(
          icon: Icons.category_outlined,
          title: 'Manage Categories',
          subtitle: '$categoryCount categories',
          onTap: () => Navigator.push(
              ctx, MaterialPageRoute(builder: (_) => const ManageCategoriesScreen())),
        ),
        _ActionItem(
          icon: Icons.receipt_long_outlined,
          title: 'View Recent Orders',
          subtitle: '142 recent orders',
          onTap: () => Navigator.push(ctx,
              MaterialPageRoute(builder: (_) => const ManageOrdersScreen())),
        ),
        _ActionItem(
          icon: Icons.group_outlined,
          title: 'Manage Users',
          subtitle: '89 registered users',
          onTap: () => Navigator.push(ctx,
              MaterialPageRoute(builder: (_) => const ManageUsersScreen())),
        ),
        _ActionItem(
          icon: Icons.inventory_2_outlined,
          title: 'View All Products',
          subtitle: '$productCount products in catalogue',
          onTap: () => Navigator.push(ctx,
              MaterialPageRoute(builder: (_) => const ManageProductsScreen())),
        ),
      ];
}

// ─── Helper Data Models ───────────────────────────────────────────────────────

class _CardData {
  final String title;
  final String value;
  final IconData icon;
  final Color iconColor;

  const _CardData({
    required this.title,
    required this.value,
    required this.icon,
    required this.iconColor,
  });
}

class _ActionItem {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  const _ActionItem({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.onTap,
  });
}

// ─── Reusable Widgets ─────────────────────────────────────────────────────────

/// Section header with consistent styling
class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white38,
        fontSize: 11,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.5,
      ),
    );
  }
}

/// A single summary card — overflow-safe with FittedBox on the value text
class _SummaryCard extends StatelessWidget {
  final _CardData data;
  const _SummaryCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1F29),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Single icon in a tinted circle — compact and clean
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: data.iconColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(data.icon, color: data.iconColor, size: 22),
          ),
          const SizedBox(height: 10),
          // FittedBox ensures the value NEVER overflows the card width
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              data.value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 2),
          // Title wraps naturally, overflow ellipsis as last resort
          Text(
            data.title,
            style: const TextStyle(color: Colors.white54, fontSize: 12),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
