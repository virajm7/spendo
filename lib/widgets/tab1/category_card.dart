import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final String category;
  final double amount;

  const CategoryCard({
    super.key,
    required this.category,
    required this.amount,
  });

  IconData getIcon() {
    switch (category.toLowerCase()) {
      case 'food':
        return Icons.restaurant;
      case 'transport':
      case 'travel':
        return Icons.flight;
      case 'shopping':
        return Icons.shopping_cart;
      default:
        return Icons.category;
    }
  }

  Color getColor() {
    switch (category.toLowerCase()) {
      case 'food':
        return const Color(0xFFFF4B6E);
      case 'transport':
      case 'travel':
        return const Color(0xFF8B93FF);
      case 'shopping':
        return const Color(0xFF4ADE80);
      default:
        return Colors.white54;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        // 🔥 SUBTLE GRADIENT for a glass effect
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF1C273D), // Slightly lighter top
            const Color(0xFF131B2D), // Original dark navy bottom
          ],
        ),
        borderRadius: BorderRadius.circular(28),
        // 🔥 MICRO-BORDER to catch the light
        border: Border.all(
          color: Colors.white.withOpacity(0.05),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: getColor().withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              getIcon(),
              color: getColor(),
              size: 20,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            category.toUpperCase(),
            style: TextStyle(
              color: Colors.white.withOpacity(0.3),
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "₹${amount.toStringAsFixed(2)}",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 19, // Slightly increased
              fontWeight: FontWeight.w900, // Thicker weight
            ),
          ),
        ],
      ),
    );
  }
}