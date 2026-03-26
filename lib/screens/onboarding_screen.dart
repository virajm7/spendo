import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = AuthService();

    return Scaffold(
      backgroundColor: const Color(0xFF050B18),
      body: Stack(
        children: [
          // 🔥 LAYER 1: AMBIENT MESH GLOW (AI VIBE)
          Positioned(
            top: -100,
            right: -50,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFB8B8FF).withOpacity(0.05),
              ),
            ),
          ),
          
          // LAYER 2: MAIN CONTENT
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF0A1227), Color(0xFF050B18)],
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Column(
                  children: [
                    const Spacer(flex: 3),
                    
                    // 🔥 AI-EXPENSE FUSION ICON
                    // Using "Insights" to represent AI analyzing your money
                    Container(
                      padding: const EdgeInsets.all(28),
                      decoration: BoxDecoration(
                        color: const Color(0xFFB8B8FF).withOpacity(0.03),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFB8B8FF).withOpacity(0.1),
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFB8B8FF).withOpacity(0.05),
                            blurRadius: 40,
                            spreadRadius: 5,
                          )
                        ],
                      ),
                      child: const Icon(
                        Icons.insights_rounded, // 🔥 The "Data Intelligence" Icon
                        size: 76,
                        color: Color(0xFFB8B8FF),
                      ),
                    ),
                    
                    const SizedBox(height: 32),
                    
                    // BRANDING
                    const Text(
                      "SPENDO",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 44,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -1.0,
                      ),
                    ),
                    
                    const SizedBox(height: 12),
                    
                    // AI TAGLINE
                    Text(
                      "Smart tracking for every rupee.\nAI-driven financial clarity.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.5),
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        height: 1.5,
                      ),
                    ),
                    
                    const Spacer(flex: 4),
                    
                    // 🔥 THE ACTION BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 62,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF050B18),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: () async => await auth.signInWithGoogle(),
                        child: const Text(
                          "Get Started with Google",
                          style: TextStyle(
                            fontSize: 17, 
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 12),
                    
                    // SUBTLE STATUS
                    Text(
                      "AUTO-TRACKING READY",
                      style: TextStyle(
                        color: const Color(0xFF4ADE80).withOpacity(0.4),
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.5,
                      ),
                    ),
                    
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}