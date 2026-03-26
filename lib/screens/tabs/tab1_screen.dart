import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:spendo/widgets/tab1/recent_activity.dart';
import 'package:spendo/widgets/tab1/top_categories.dart';

import '../../services/tab1/dashboard_service.dart';
import '../../widgets/tab1/spend_summary_card.dart';
import '../../widgets/common/sms_tracking_overlay.dart';

import '../../../services/sms_service.dart';
import '../../../services/sms_filter_service.dart';
import '../../../services/api_service.dart';

class Tab1Screen extends StatefulWidget {
  const Tab1Screen({super.key});

  @override
  State<Tab1Screen> createState() => _Tab1ScreenState();
}

class _Tab1ScreenState extends State<Tab1Screen> {
  final DashboardService _dashboardService = DashboardService();

  bool isTracking = true;

  @override
  void initState() {
    super.initState();
    startFlow();
  }

  Future<void> startFlow() async {
    await processSms();

    setState(() {
      isTracking = false;
    });
  }

  Future<void> processSms() async {
    final smsList = await SmsService.getSmsList();

    for (final sms in smsList) {
      bool isTransaction = SmsFilterService.isTransactionSms(sms);
      if (!isTransaction) continue;

      final user = FirebaseAuth.instance.currentUser;
      if (user == null) continue;

      final parsed = await ApiService.parseSms(
        message: sms,
        userId: user.uid,
      );

      if (parsed == null) continue;

      final hash = parsed['hash'];

      final doc = await FirebaseFirestore.instance
          .collection('transactions')
          .doc(hash)
          .get();

      if (doc.exists) continue;

      final now = DateTime.now();

      final dataToSave = {
        ...parsed,
        "created_at": FieldValue.serverTimestamp(),
        "transaction_time": "${now.hour}:${now.minute}",
        "transaction_month": now.month,
        "transaction_year": now.year,
      };

      await FirebaseFirestore.instance
          .collection('transactions')
          .doc(hash)
          .set(dataToSave);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        StreamBuilder<Map<String, double>>(
          stream: _dashboardService.getSpendStream(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }

            final today = snapshot.data!['today'] ?? 0;
            final monthly = snapshot.data!['monthly'] ?? 0;

            return SingleChildScrollView(
              // 🔥 Removed padding here so SpendSummaryCard can touch the edges
              padding: EdgeInsets.zero, 
              child: Column(
                children: [
                  // 🔥 This widget now spans the full width of the screen
                  SpendSummaryCard(
                    todayAmount: today,
                    monthlyAmount: monthly,
                  ),

                  // 🔥 Re-apply padding ONLY to the content below the card
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        const SizedBox(height: 10),
                        const TopCategories(),
                        const SizedBox(height: 25),
                        const RecentActivity(),
                        const SizedBox(height: 100), // Space for floating navbar
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),

        // 🔥 OVERLAY
        SmsTrackingOverlay(isVisible: isTracking),
      ],
    );
  }
}