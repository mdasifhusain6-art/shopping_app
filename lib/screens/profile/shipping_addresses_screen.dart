import 'package:flutter/material.dart';

// Ye screen user ko multiple saved delivery addresses show karti hai aur naya address add karne ka inline form deti hai
class ShippingAddressesScreen extends StatefulWidget {
  const ShippingAddressesScreen({super.key});

  @override
  State<ShippingAddressesScreen> createState() => _ShippingAddressesScreenState();
}

class _ShippingAddressesScreenState extends State<ShippingAddressesScreen> {
  bool _isAddingNewAddress = false;
  String _selectedAddressType = 'Home'; // Home, Office, Apartment

  final List<Map<String, dynamic>> _addresses = [
    {
      'title': 'Home',
      'address': '124, Lotus Apartments, MG Road\nBangalore, Karnataka, 560001',
      'isDefault': true,
      'icon': Icons.home_outlined
    },
    {
      'title': 'Office',
      'address': 'Tech Park Avenue, Gate 4, Outer Ring Road\nBangalore, Karnataka, 560103',
      'isDefault': false,
      'icon': Icons.work_outline
    },
  ];

  InputDecoration _buildInputDecoration(String hintText) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(color: Colors.white38),
      filled: true,
      fillColor: const Color(0xFF1A1F29),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.white12),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.white12),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFF6C63FF), width: 1.5),
      ),
    );
  }

  Widget _buildAddAddressForm() {
    return Card(
      color: const Color(0xFF1A1F29), // Same background as items
      margin: const EdgeInsets.only(bottom: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFF6C63FF), width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Add New Address',
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            
            // Address Title
            TextFormField(
              style: const TextStyle(color: Colors.white),
              decoration: _buildInputDecoration("Address Title (e.g., Mom's Home, Work)"),
            ),
            const SizedBox(height: 16),
            
            // Address Type Selection
            const Text('Address Type', style: TextStyle(color: Colors.white70, fontSize: 14)),
            const SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildTypeChip('Home', Icons.home_outlined),
                  const SizedBox(width: 8),
                  _buildTypeChip('Office', Icons.work_outline),
                  const SizedBox(width: 8),
                  _buildTypeChip('Apartment', Icons.apartment_outlined),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Form Fields
            TextFormField(
              style: const TextStyle(color: Colors.white),
              decoration: _buildInputDecoration('Street Address (Line 1)'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              style: const TextStyle(color: Colors.white),
              decoration: _buildInputDecoration('Apartment/Unit (Optional, Line 2)'),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    style: const TextStyle(color: Colors.white),
                    decoration: _buildInputDecoration('City'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    style: const TextStyle(color: Colors.white),
                    decoration: _buildInputDecoration('State/Province'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextFormField(
              style: const TextStyle(color: Colors.white),
              keyboardType: TextInputType.number,
              decoration: _buildInputDecoration('Zip Code'),
            ),
            const SizedBox(height: 24),

            // Actions
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () {
                      setState(() {
                        _isAddingNewAddress = false;
                      });
                    },
                    style: TextButton.styleFrom(
                      backgroundColor: const Color(0xFF2A2A3E),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('Cancel', style: TextStyle(color: Colors.white70)),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _isAddingNewAddress = false;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Address Saved Successfully!'), backgroundColor: Colors.green)
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6C63FF),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('Save Address', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildTypeChip(String label, IconData icon) {
    final isSelected = _selectedAddressType == label;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedAddressType = label;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF6C63FF).withValues(alpha: 0.2) : Colors.transparent,
          border: Border.all(color: isSelected ? const Color(0xFF6C63FF) : Colors.white24),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: isSelected ? const Color(0xFF6C63FF) : Colors.white70, size: 16),
            const SizedBox(width: 6),
            Text(label, style: TextStyle(color: isSelected ? const Color(0xFF6C63FF) : Colors.white70, fontSize: 13)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF13171E),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('Shipping Addresses', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView( 
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Inject the inline form at the top if _isAddingNewAddress is true
            // Agar FAB click hua hai toh list ko niche dhakel kar sabse upar naya address save karne ka form dikhega
            if (_isAddingNewAddress)
              _buildAddAddressForm(),
              
            // Existing addresses mapping
            // Form khulne par purani addresses ki opacity dhundhli (dim) ho jati hai taaki main focus form par rahe
            Opacity(
              opacity: _isAddingNewAddress ? 0.4 : 1.0, // Subtly dimmed when adding address
              child: Column(
                children: _addresses.map((address) {
                  return Card(
                    color: const Color(0xFF1A1F29),
                    margin: const EdgeInsets.only(bottom: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(
                        color: address['isDefault'] ? const Color(0xFF6C63FF) : Colors.transparent,
                        width: 2,
                      )
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFF2A2A3E),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(address['icon'], color: Colors.white, size: 28),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      address['title'],
                                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                                    ),
                                    const SizedBox(width: 12),
                                    if (address['isDefault'])
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF6C63FF).withValues(alpha: 0.2),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: const Text(
                                          'DEFAULT',
                                          style: TextStyle(color: Color(0xFF6C63FF), fontSize: 10, fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  address['address'],
                                  style: const TextStyle(color: Colors.white70, fontSize: 14, height: 1.4),
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.more_vert, color: Colors.white54),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
      // Hide the FAB when the inline form is active to focus the user
      floatingActionButton: _isAddingNewAddress ? null : FloatingActionButton(
        onPressed: () {
          setState(() {
            _isAddingNewAddress = true;
          });
        },
        backgroundColor: const Color(0xFF6C63FF),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
