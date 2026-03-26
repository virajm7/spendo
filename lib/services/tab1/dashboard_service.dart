import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DashboardService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<Map<String, double>> getSpendStream() {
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
      final startOfToday = DateTime(now.year, now.month, now.day);
      final last30Days = now.subtract(const Duration(days: 30));

      double todayTotal = 0;
      double monthlyTotal = 0;

      for (var doc in snapshot.docs) {
        final data = doc.data();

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

        if (txTime.isAfter(startOfToday)) {
          todayTotal += amount;
        }

        if (txTime.isAfter(last30Days)) {
          monthlyTotal += amount;
        }
      }

      return {
        "today": todayTotal,
        "monthly": monthlyTotal,
      };
    });
  }
}