import 'package:flutter/material.dart';

class WalletLogo extends StatelessWidget {
  final double size;

  const WalletLogo({super.key, this.size = 110});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size * 0.6,
      child: Container(
        width: size,
        height: size * 0.62,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(size * 0.16),
          gradient: const LinearGradient(
            colors: [Color(0xFFFFB300), Color(0xFF2E7D32)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.18),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        alignment: Alignment.center,
        child: Text(
          '₹',
          style: TextStyle(
            fontSize: size * 0.28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
