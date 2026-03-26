import 'package:flutter/material.dart';

class SpendSummaryCard extends StatelessWidget {
  final double todayAmount;
  final double monthlyAmount;

  const SpendSummaryCard({
    super.key,
    required this.todayAmount,
    required this.monthlyAmount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      padding: const EdgeInsets.symmetric(vertical: 40), // Reduced from 60
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const [0.0, 0.9], 
          colors: [
            const Color(0xFF1A2A4D).withOpacity(0.7), 
            Colors.transparent, 
          ],
        ),
        border: Border(
          top: BorderSide(
            color: Colors.white.withOpacity(0.06),
            width: 0.8,
          ),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "TOTAL SPEND TODAY",
            style: TextStyle(
              color: Colors.white.withOpacity(0.3), 
              fontSize: 10, // Reduced from 11
              letterSpacing: 3.0, // Reduced from 3.5
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8), // Tightened spacing
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                "₹${todayAmount.toStringAsFixed(2)}",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 64, // Reduced from 76
                  fontWeight: FontWeight.w900,
                  letterSpacing: -2.5, // Tightened from -3.5
                ),
              ),
            ),
          ),
          const SizedBox(height: 20), // Tightened spacing
          // Refined Monthly Pill
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10), // Slimmer pill
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(40),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                )
              ],
            ),
            child: RichText(
              text: TextSpan(
                style: const TextStyle(
                  color: Colors.white54, 
                  fontSize: 14, // Reduced from 16
                  fontWeight: FontWeight.w500,
                ),
                children: [
                  const TextSpan(text: "Monthly total "),
                  TextSpan(
                    text: "₹${monthlyAmount.toStringAsFixed(2)}",
                    style: const TextStyle(
                      color: Color(0xFFB8B8FF), 
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}