import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class RecentService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<List<Map<String, dynamic>>> getRecentTransactions() {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const Stream.empty();
    }

    return _db
        .collection('transactions')
        .where('user_id', isEqualTo: user.uid)
        .snapshots()
        .map((snapshot) {
      final docs = snapshot.docs.map((doc) {
        return doc.data();
      }).toList();

      // 🔥 MANUAL SORT (SAFE)
      docs.sort((a, b) {
        final aTime = a['created_at'];
        final bTime = b['created_at'];

        if (aTime == null || bTime == null) return 0;

        return (bTime as Timestamp)
            .compareTo(aTime as Timestamp);
      });

      return docs.take(5).toList();
    });
  }
}