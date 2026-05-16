import 'package:flutter/material.dart';

import '../services/mock_auth_service.dart';
import 'login_screen.dart';
import 'admin/admin_dashboard_screen.dart';
import 'profile/my_orders_screen.dart';
import 'profile/shipping_addresses_screen.dart';
import 'profile/payment_methods_screen.dart';
import 'profile/notifications_screen.dart';
import 'profile/legal_screens.dart';

// Profile hub — gradient avatar glow, stats row, glassmorphism settings tiles
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _authService = MockAuthService();
  String _userName = 'Loading...';
  String _userEmail = 'Loading...';
  String _userRole = 'user';
  String _initials = 'U';

  @override
  void initState() {
    super.initState();
    _loadUserDetails();
  }

  Future<void> _loadUserDetails() async {
    final details = await _authService.getUserDetails();
    if (!mounted) return;
    setState(() {
      _userName = details['name']!;
      _userEmail = details['email']!;
      _userRole = details['role'] ?? 'user';
      
      String initials = 'U';
      if (_userName.isNotEmpty && _userName != 'User') {
        final parts = _userName.trim().split(' ');
        if (parts.length > 1) {
          initials = '${parts[0][0]}${parts[1][0]}'.toUpperCase();
        } else {
          initials = _userName.substring(0, _userName.length >= 2 ? 2 : 1).toUpperCase();
        }
      } else if (_userEmail.isNotEmpty) {
        initials = _userEmail.substring(0, 1).toUpperCase();
      }
      _initials = initials;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ── Gradient Header Section ─────────────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 40, 24, 30),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF1E2236), Color(0xFF151B2B)],
                ),
              ),
              child: Column(
                children: [
                  // Avatar with glow
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [Color(0xFF6C63FF), Color(0xFF00E5FF)],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF6C63FF).withValues(alpha: 0.5),
                              blurRadius: 20,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.all(3),
                        child: ClipOval(
                          child: Image.network(
                            'https://placehold.co/200x200/2A2A3E/FFFFFF.png?text=$_initials',
                            fit: BoxFit.cover,
                            errorBuilder: (ctx, e, st) => const Center(
                                child: Icon(Icons.person_rounded,
                                    color: Colors.white, size: 50)),
                          ),
                        ),
                      ),
                      Container(
                        width: 28,
                        height: 28,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFF6C63FF),
                        ),
                        child: const Icon(Icons.edit_rounded,
                            color: Colors.white, size: 14),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _userName,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _userEmail,
                    style: const TextStyle(color: Colors.white54, fontSize: 14),
                  ),
                  const SizedBox(height: 20),

                  // Stats Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _statItem('12', 'Orders'),
                      _statDivider(),
                      _statItem('3', 'Addresses'),
                      _statDivider(),
                      _statItem('28', 'Wishlist'),
                    ],
                  ),
                ],
              ),
            ),

            // ── Settings Tiles ──────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionLabel('Account'),
                  const SizedBox(height: 10),
                  if (_userRole == 'admin')
                    _settingsTile(
                      context,
                      icon: Icons.admin_panel_settings_rounded,
                      iconColor: const Color(0xFF6C63FF),
                      title: 'Admin Panel',
                      subtitle: 'Manage products, orders & users',
                      onTap: () => Navigator.push(context,
                          MaterialPageRoute(builder: (_) => const AdminDashboardScreen())),
                    ),
                  _settingsTile(
                    context,
                    icon: Icons.local_shipping_outlined,
                    iconColor: const Color(0xFF6C63FF),
                    title: 'My Orders',
                    subtitle: 'Track, return, or buy again',
                    onTap: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const MyOrdersScreen())),
                  ),
                  _settingsTile(
                    context,
                    icon: Icons.location_on_outlined,
                    iconColor: const Color(0xFF00E5FF),
                    title: 'Shipping Addresses',
                    subtitle: 'Manage delivery locations',
                    onTap: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const ShippingAddressesScreen())),
                  ),
                  _settingsTile(
                    context,
                    icon: Icons.credit_card_rounded,
                    iconColor: const Color(0xFF4CAF50),
                    title: 'Payment Methods',
                    subtitle: 'Manage your saved cards',
                    onTap: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const PaymentMethodsScreen())),
                  ),
                  _settingsTile(
                    context,
                    icon: Icons.notifications_outlined,
                    iconColor: const Color(0xFFFFC107),
                    title: 'Notifications',
                    subtitle: 'Review push alerts & emails',
                    onTap: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const NotificationsScreen())),
                  ),
                  const SizedBox(height: 20),
                  _sectionLabel('Legal'),
                  const SizedBox(height: 10),
                  _settingsTile(
                    context,
                    icon: Icons.description_outlined,
                    iconColor: Colors.white54,
                    title: 'Terms & Conditions',
                    subtitle: 'Read our platform rules',
                    onTap: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const TermsConditionsScreen())),
                  ),
                  _settingsTile(
                    context,
                    icon: Icons.privacy_tip_outlined,
                    iconColor: Colors.white54,
                    title: 'Privacy Policy',
                    subtitle: 'How we handle your data',
                    onTap: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen())),
                  ),
                  _settingsTile(
                    context,
                    icon: Icons.assignment_return_outlined,
                    iconColor: Colors.white54,
                    title: 'Refund Policy',
                    subtitle: '30-day easy return promise',
                    onTap: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const RefundPolicyScreen())),
                  ),
                  const SizedBox(height: 24),

                  // Log Out button
                  GestureDetector(
                    onTap: () async {
                      await _authService.logout();
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Logged out successfully.'),
                          backgroundColor: Color(0xFF1A1F2E),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                        (route) => false,
                      );
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF6B6B).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color: const Color(0xFFFF6B6B).withValues(alpha: 0.4)),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.logout_rounded,
                              color: Color(0xFFFF6B6B), size: 20),
                          SizedBox(width: 8),
                          Text(
                            'Log Out',
                            style: TextStyle(
                                color: Color(0xFFFF6B6B),
                                fontWeight: FontWeight.bold,
                                fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statItem(String value, String label) {
    return Column(
      children: [
        Text(value,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 2),
        Text(label,
            style: const TextStyle(color: Colors.white54, fontSize: 12)),
      ],
    );
  }

  Widget _statDivider() {
    return Container(
      height: 30,
      width: 1,
      margin: const EdgeInsets.symmetric(horizontal: 24),
      color: Colors.white12,
    );
  }

  Widget _sectionLabel(String label) {
    return Text(
      label.toUpperCase(),
      style: const TextStyle(
          color: Colors.white38,
          fontSize: 11,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.5),
    );
  }

  Widget _settingsTile(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1F2E),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 15)),
                  const SizedBox(height: 2),
                  Text(subtitle,
                      style: const TextStyle(
                          color: Colors.white38, fontSize: 12)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded,
                color: Colors.white24, size: 22),
          ],
        ),
      ),
    );
  }
}

// ── Generic Coming Soon Screen ─────────────────────────────────────────────
class GenericComingSoonScreen extends StatelessWidget {
  final String title;
  const GenericComingSoonScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(title,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.handyman_rounded, color: Colors.white24, size: 80),
            SizedBox(height: 24),
            Text('Coming Soon',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text('This feature is under development.',
                style: TextStyle(color: Colors.white54, fontSize: 15)),
          ],
        ),
      ),
    );
  }
}
