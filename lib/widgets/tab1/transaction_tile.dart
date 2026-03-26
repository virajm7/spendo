import 'package:flutter/material.dart';

class TransactionTile extends StatelessWidget {
  final Map<String, dynamic> data;

  const TransactionTile({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final amount = (data['amount'] ?? 0).toDouble();
    final category = (data['category'] ?? 'others').toString().toUpperCase();
    final merchant = data['merchant'] ?? 'Unknown';
    final type = data['type'] ?? 'debit';
    final time = data['transaction_time'] ?? 'Recently';

    final isDebit = type == 'debit';
    final Color statusColor = isDebit ? const Color(0xFFFF5C5C) : const Color(0xFF4ADE80);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        // 🔥 GRADIENT BACKGROUND for depth
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF1A2436),
            const Color(0xFF131B2D),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.03)), // Micro-border
      ),
      child: Row(
        children: [
          // 🔥 GLOWING ICON CONTAINER
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.05),
              // Subtle glow effect
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 10,
                  spreadRadius: 1,
                )
              ],
            ),
            child: Icon(
              _getCategoryIcon(category),
              color: Colors.white.withOpacity(0.7),
              size: 20,
            ),
          ),
          const SizedBox(width: 14),
          // Merchant & Category Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  merchant,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w800, // Extra bold for high-end look
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "$category • $time",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.3),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
          // Amount & Status Info
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "${isDebit ? '-' : '+'}₹${amount.toStringAsFixed(2)}",
                style: TextStyle(
                  color: statusColor,
                  fontSize: 17,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 2),
              // Status Badge Styling
              Text(
                isDebit ? "SETTLED" : "RECEIVED",
                style: TextStyle(
                  color: statusColor.withOpacity(0.4),
                  fontSize: 9,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'food': return Icons.local_dining_rounded;
      case 'travel':
      case 'transport': return Icons.directions_car_rounded;
      case 'shopping': return Icons.shopping_bag_rounded;
      case 'income': return Icons.account_balance_wallet_rounded;
      default: return Icons.receipt_long_rounded;
    }
  }
}