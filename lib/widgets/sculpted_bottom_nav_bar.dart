import 'package:flutter/material.dart';

/// A heavily customized, highly premium 3D sculpted bottom navigation bar.
/// It features a fluid neon-lit metallic wave, a glowing floating active icon,
/// and smooth bezier curve animations as detailed in the user UI mockup.
class SculptedBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const SculptedBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final navItems = [
      {'icon': Icons.home_outlined, 'active': Icons.home, 'label': 'Home'},
      {'icon': Icons.storefront_outlined, 'active': Icons.storefront, 'label': 'Shopping'},
      {'icon': Icons.favorite_border, 'active': Icons.favorite, 'label': 'Wishlist'},
      {'icon': Icons.person_outline, 'active': Icons.person, 'label': 'Profile'},
    ];

    return SizedBox(
      height: 90, // Defines the entire bottom interactive zone including the floating overhead
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // 1. Core Background Wave Painter (Animates horizontally on tab switch)
          Positioned(
            bottom: 0, left: 0, right: 0,
            height: 70, // Base height of the bar itself
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: currentIndex.toDouble(), end: currentIndex.toDouble()),
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeOutBack,
              builder: (context, value, _) {
                return CustomPaint(
                  painter: _BottomNavCurvePainter(value, navItems.length),
                );
              },
            ),
          ),

          // 2. Static Unselected Labels & Icons over the painted bar
          Positioned(
            bottom: 0, left: 0, right: 0,
            height: 70,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(navItems.length, (index) {
                final isSelected = currentIndex == index;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => onTap(index),
                    behavior: HitTestBehavior.opaque,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 8.0), // Padding offset from very bottom screen edge
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          if (!isSelected)
                            Icon(
                              navItems[index]['icon'] as IconData,
                              color: Colors.white38, // Subdued matte gray as requested
                              size: 26,
                            ),
                          const SizedBox(height: 4),
                          Text(
                            navItems[index]['label'] as String,
                            style: TextStyle(
                              color: isSelected ? const Color(0xFFB5A8FF) : Colors.white38,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                              fontSize: isSelected ? 13 : 11,
                              shadows: isSelected
                                  ? [
                                      const BoxShadow(
                                        color: Color(0xFF6C63FF),
                                        blurRadius: 10,
                                      )
                                    ]
                                  : null,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),

          // 3. Floating 3D Active Icon (Slides horizontally)
          TweenAnimationBuilder<double>(
            tween: Tween(begin: currentIndex.toDouble(), end: currentIndex.toDouble()),
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeOutBack,
            builder: (context, value, _) {
              final tabWidth = MediaQuery.of(context).size.width / navItems.length;
              final centerX = (value * tabWidth) + (tabWidth / 2);
              
              return Positioned(
                bottom: 35, // Floats completely out of the bar into the dip
                left: centerX - 30, // Centers the 60x60 container perfectly over the tab
                child: SizedBox(
                  width: 60,
                  height: 60,
                  child: Center(
                    child: Icon(
                      navItems[currentIndex]['active'] as IconData,
                      size: 34,
                      color: const Color(0xFFCABAFF), // Bright glowing center core
                      shadows: [
                        // Core intense neon glow
                        BoxShadow(
                          color: const Color(0xFF6C63FF).withValues(alpha: 0.9),
                          blurRadius: 16,
                          spreadRadius: 4,
                        ),
                        // Soft ambient 3D metallic edge
                        const BoxShadow(
                          color: Colors.white60,
                          blurRadius: 4,
                          offset: Offset(-1, -1),
                        ),
                        const BoxShadow(
                          color: Color(0xFF251A85), // Deep organic drop shadow
                          blurRadius: 10,
                          offset: Offset(2, 4),
                        )
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

/// The CustomPainter responsible for drawing the "sculpted metallic wavy top edge".
class _BottomNavCurvePainter extends CustomPainter {
  final double loc;      // Animated index location (e.g. 1.5 halfway between tabs 1 and 2)
  final int count;       // Total number of tabs

  _BottomNavCurvePainter(this.loc, this.count);

  @override
  void paint(Canvas canvas, Size size) {
    // 1. Premium Background Material (Dark charcoal to navy)
    final fillPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF2C3140), Color(0xFF13171E)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    // 2. Extravagant top-edge light reflection (Subtle cyan + deep purple)
    final topReflectPaint = Paint()
      ..shader = const LinearGradient(
        colors: [
          Color(0xFF1E1E2E), // Fade out edges
          Color(0xFF6C63FF), // Purple streak
          Color(0xFF00E5FF), // Cyan streak
          Color(0xFF6C63FF), // Purple streak
          Color(0xFF1E1E2E), // Fade out edges
        ],
        stops: [0.0, 0.2, 0.5, 0.8, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, size.width, 2))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final path = Path();
    final tabWidth = size.width / count;
    final center = (loc * tabWidth) + (tabWidth / 2); // Exact dynamic center of the wave dip

    // Constructing the organic sculpted curve
    path.moveTo(0, 0); // Start top-left
    
    // Line to start of the dip
    path.lineTo(center - 50, 0);

    // Left cubic curve sloping downward
    path.cubicTo(
      center - 20, 0,     // control point 1
      center - 30, 32,    // control point 2
      center, 32,         // anchor (bottom of the dip)
    );
    // Right cubic curve sloping upward
    path.cubicTo(
      center + 30, 32,    // control point 1
      center + 20, 0,     // control point 2
      center + 50, 0,     // anchor (back to top edge)
    );

    // Line to top-right
    path.lineTo(size.width, 0);
    // Close the shape box down and left
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    // Render underlying soft ambient shadow first
    canvas.drawShadow(path, Colors.black87, 16, true);
    
    // Fill the dense metallic body
    canvas.drawPath(path, fillPaint);
    
    // Stroke the light-reflective edge
    canvas.drawPath(path, topReflectPaint);
  }

  @override
  bool shouldRepaint(covariant _BottomNavCurvePainter oldDelegate) {
    // Repaints continuously during the 350ms tick of TweenAnimationBuilder
    return oldDelegate.loc != loc;
  }
}
