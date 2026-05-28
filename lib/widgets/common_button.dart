import 'package:flutter/material.dart';

class CommonButton extends StatefulWidget {
  final VoidCallback? onTap;
  const CommonButton({super.key, this.onTap});

  @override
  State<CommonButton> createState() => _CommonButtonState();
}

class _CommonButtonState extends State<CommonButton> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: const Color.fromARGB(255, 38, 133, 43)
        ),
        alignment: Alignment.center,
        child: const Text(
          'Add Money',
          style: TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
