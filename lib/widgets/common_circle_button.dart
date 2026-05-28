import 'package:flutter/material.dart';

class CommonCircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const CommonCircleButton({
    super.key,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withValues(alpha: 0.10),
          border: Border.all(color: Colors.white.withValues(alpha: 0.09)),
        ),
        child: Icon(icon, color: Colors.white, size: 18),
      ),
    );
  }
}
