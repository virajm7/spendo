import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Tab4Screen extends StatelessWidget {
  const Tab4Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const SizedBox(height: 20),
          // Profile Avatar Circle
          Center(
            child: Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF131B2D),
                border: Border.all(color: Colors.white10, width: 2),
              ),
              child: const Icon(Icons.person_rounded, size: 50, color: Colors.white),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            user?.email?.split('@')[0].toUpperCase() ?? "USER",
            style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 1),
          ),
          const SizedBox(height: 30),

          // Account Details Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF131B2D),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                _buildProfileItem(Icons.email_outlined, "Email", user?.email ?? "N/A"),
                const Divider(color: Colors.white10, height: 30),
                _buildProfileItem(Icons.verified_user_outlined, "Account Status", "Active"),
              ],
            ),
          ),
          
          const SizedBox(height: 20),

          // Logout Button
          GestureDetector(
            onTap: () async {
              await FirebaseAuth.instance.signOut();
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFFF5C5C).withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFFF5C5C).withOpacity(0.2)),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.logout_rounded, color: Color(0xFFFF5C5C), size: 20),
                  SizedBox(width: 10),
                  Text(
                    "Logout",
                    style: TextStyle(color: Color(0xFFFF5C5C), fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 40),
          // Version Info
          const Text(
            "Version 1.0.0",
            style: TextStyle(color: Colors.white24, fontSize: 12, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileItem(IconData icon, String title, String value) {
    return Row(
      children: [
        Icon(icon, color: Colors.white38, size: 20),
        const SizedBox(width: 15),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(color: Colors.white38, fontSize: 12)),
            Text(value, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600)),
          ],
        ),
      ],
    );
  }
}