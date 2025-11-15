import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class BottomNavBar extends StatelessWidget {
  // method
  final void Function(int)? onTabChange;

  // Constructor
  const BottomNavBar({super.key, required this.onTabChange});

  @override
  Widget build(BuildContext context) {
    return GNav(
      color: Theme.of(context).colorScheme.onSecondary,
      activeColor: Theme.of(context).colorScheme.onPrimary,
      hoverColor: Colors.red.shade400,
      onTabChange: (value) => onTabChange!(value),
      tabActiveBorder: Border.all(
        color: Colors.transparent,
      ), // Optional: remove border
      tabMargin: const EdgeInsets.symmetric(
        horizontal: 8,
      ), // Optional: add vertical margin
      gap: 2, // Small gap between icon and text
      tabs: const [
        GButton(icon: Icons.home, text: "Shop"),
        GButton(icon: Icons.shopping_basket_rounded, text: "Cart"),
      ],
    );
  }
}
