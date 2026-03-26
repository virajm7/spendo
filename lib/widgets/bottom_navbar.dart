import 'package:flutter/material.dart';

class BottomNavbar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavbar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8), // Internal spacing
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildItem(Icons.home_filled, 0),
          _buildItem(Icons.receipt_long, 1),
          _buildItem(Icons.bar_chart_rounded, 2),
          _buildItem(Icons.person_rounded, 3),
        ],
      ),
    );
  }

  Widget _buildItem(IconData icon, int index) {
    final bool isActive = currentIndex == index;

    return GestureDetector(
      onTap: () => onTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          // 🔥 Circular Highlight like the image
          color: isActive ? const Color(0xFFB8B8FF) : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: 24,
          // Dark icon on light background, light icon on navy background
          color: isActive ? const Color(0xFF0A1227) : Colors.white38,
        ),
      ),
    );
  }
}