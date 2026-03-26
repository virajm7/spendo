import 'package:flutter/material.dart';
import '../../services/tab1/recent_service.dart';
import 'transaction_tile.dart';
import '../../screens/extra/transaction_screen.dart';

class RecentActivity extends StatelessWidget {
  const RecentActivity({super.key});

  @override
  Widget build(BuildContext context) {
    final service = RecentService();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Recent Activity",
              style: TextStyle(
                fontSize: 22,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const TransactionScreen(),
                  ),
                );
              },
              child: const Text(
                "View all",
                style: TextStyle(
                  color: Colors.white38, // Subtle action color
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        StreamBuilder<List<Map<String, dynamic>>>(
          stream: service.getRecentTransactions(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator(color: Colors.white24));
            }

            final data = snapshot.data!;
            if (data.isEmpty) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Text("No transactions yet", style: TextStyle(color: Colors.white24)),
              );
            }

            return Column(
              children: data.map((e) => TransactionTile(data: e)).toList(),
            );
          },
        ),
      ],
    );
  }
}