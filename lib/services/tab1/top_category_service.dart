import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class TopCategoryService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<List<Map<String, dynamic>>> getTopCategories() {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const Stream.empty();
    }

    return _db
        .collection('transactions')
        .where('user_id', isEqualTo: user.uid)
        .snapshots()
        .map((snapshot) {
      final now = DateTime.now();
      final last30Days = now.subtract(const Duration(days: 30));

      Map<String, double> categoryTotals = {};

      for (var doc in snapshot.docs) {
        final data = doc.data();

        if (data['type'] != 'debit') continue;

        final category = (data['category'] ?? '').toString().toLowerCase();

        if (category.isEmpty ||
            category == 'transfer' ||
            category == 'others' ||
            category == 'unknown') continue;

        final amount = (data['amount'] is num)
            ? (data['amount'] as num).toDouble()
            : 0.0;

        DateTime? txTime;

        if (data['timestamp'] != null) {
          txTime = DateTime.tryParse(data['timestamp']);
        } else if (data['local_timestamp'] != null) {
          txTime = DateTime.tryParse(data['local_timestamp']);
        }

        if (txTime == null) continue;

        if (!txTime.isAfter(last30Days)) continue;

        categoryTotals[category] =
            (categoryTotals[category] ?? 0) + amount;
      }

      final sorted = categoryTotals.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));

      return sorted.take(2).map((e) {
        return {
          "category": e.key,
          "amount": e.value,
        };
      }).toList();
    });
  }
}