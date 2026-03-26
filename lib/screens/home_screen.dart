import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:spendo/services/sms_processor.dart';

import '../widgets/bottom_navbar.dart';
import 'tabs/tab1_screen.dart';
import 'tabs/tab2_screen.dart';
import 'tabs/tab3_screen.dart';
import 'tabs/tab4_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _tabs = const [
    Tab1Screen(),
    Tab2Screen(),
    Tab3Screen(),
    Tab4Screen(), 
  ];

  @override
  void initState() {
    super.initState();
    startSmsProcessing();
  }

  void startSmsProcessing() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      await SmsProcessor().processAllSms(user.uid);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final username = user?.email?.split('@')[0] ?? "User";

    return Scaffold(
      backgroundColor: const Color(0xFF050B18),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0A1227), Color(0xFF050B18)],
          ),
        ),
        child: SafeArea(
          bottom: false, 
          child: Stack( // 🔥 Using Stack for actual floating
            children: [
              // 1. BACK LAYER: APP BAR + CONTENT
              Column(
                children: [
                  // COMPACT APP BAR
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "WELCOME BACK",
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.4),
                                fontSize: 9, 
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.2,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              "Hi, $username 👋",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 17, 
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFF4ADE80).withOpacity(0.05),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: const Color(0xFF4ADE80).withOpacity(0.15),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 5, height: 5,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF4ADE80), 
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              const Text(
                                "AUTO-TRACKING",
                                style: TextStyle(
                                  color: Color(0xFF4ADE80), 
                                  fontSize: 8, 
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // TAB VIEW (Make sure Tab1Screen has bottom padding so navbar doesn't cover last item)
                  Expanded(
                    child: _tabs[_currentIndex],
                  ),
                ],
              ),

              // 2. FRONT LAYER: FLOATING NAVBAR
              Positioned(
                left: 16,
                right: 16,
                bottom: MediaQuery.of(context).padding.bottom + 20, // Float above the bottom
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0B1E3A), // Solid background
                    borderRadius: BorderRadius.circular(35),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 25,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: BottomNavbar(
                    currentIndex: _currentIndex,
                    onTap: (index) => setState(() => _currentIndex = index),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}