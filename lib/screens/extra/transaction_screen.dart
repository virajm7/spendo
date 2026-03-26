import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../widgets/tab1/transaction_tile.dart';

class TransactionScreen extends StatelessWidget {
  const TransactionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFF050B18),
      appBar: AppBar(
        title: const Text(
          "All Transactions",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('transactions')
            .where('user_id', isEqualTo: user!.uid)
            .snapshots(), // ❌ removed orderBy
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.white24),
            );
          }

          final docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return const Center(
              child: Text(
                "No transactions found",
                style: TextStyle(color: Colors.white30),
              ),
            );
          }

          // 🔥 MANUAL SORT (SAFE)
          final sortedDocs = docs.map((doc) {
            return doc.data() as Map<String, dynamic>;
          }).toList();

          sortedDocs.sort((a, b) {
            final aTime = a['created_at'] as Timestamp?;
            final bTime = b['created_at'] as Timestamp?;

            final aDate =
                aTime?.toDate() ?? DateTime.fromMillisecondsSinceEpoch(0);
            final bDate =
                bTime?.toDate() ?? DateTime.fromMillisecondsSinceEpoch(0);

            return bDate.compareTo(aDate);
          });

          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemCount: sortedDocs.length,
            itemBuilder: (context, index) {
              return TransactionTile(
                data: sortedDocs[index],
              );
            },
          );
        },
      ),
    );
  }
}