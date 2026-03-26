import 'package:flutter/material.dart';
import '../../services/tab1/top_category_service.dart';
import 'category_card.dart';

class TopCategories extends StatelessWidget {
  const TopCategories({super.key});

  @override
  Widget build(BuildContext context) {
    final service = TopCategoryService();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Top Categories",
              style: TextStyle(
                fontSize: 22,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: const Text(
                "VIEW TRENDS",
                style: TextStyle(
                  color: Colors.white38,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        StreamBuilder<List<Map<String, dynamic>>>(
          stream: service.getTopCategories(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator(color: Colors.white24));
            }

            final data = snapshot.data!;
            if (data.isEmpty) return const SizedBox();

            return Row(
              children: data.asMap().entries.map((entry) {
                int idx = entry.key;
                var item = entry.value;

                // 🔥 EXPANDED is now a direct child of ROW
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: idx == 0 ? 0 : 6,
                      right: idx == data.length - 1 ? 0 : 6,
                    ),
                    child: CategoryCard(
                      category: item['category'],
                      amount: item['amount'],
                    ),
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }
}