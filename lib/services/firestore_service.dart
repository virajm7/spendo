import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final _db = FirebaseFirestore.instance;

  Future<void> saveTransaction(Map<String, dynamic> data) async {
    await _db.collection('transactions')
        .doc(data['transaction_id'])
        .set({
      ...data,
      "created_at": FieldValue.serverTimestamp(),
    });
  }

  Future<bool> checkDuplicate(String hash) async {
    final res = await _db
        .collection('transactions')
        .where('hash', isEqualTo: hash)
        .limit(1)
        .get();

    return res.docs.isNotEmpty;
  }
}