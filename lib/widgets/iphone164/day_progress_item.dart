import 'package:flutter/material.dart';

class DayProgressItem extends StatelessWidget {
  final String label;
  final bool isCompleted;

  const DayProgressItem({
    super.key,
    required this.label,
    required this.isCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30,
      height: 50,
      decoration: BoxDecoration(
        color: isCompleted ? const Color(0xFFA471F6) : const Color(0xFFAEAEAE),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.check_circle,
            size: 16,
            color: Colors.white,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 0.1,
            ),
          ),
        ],
      ),
    );
  }
}
