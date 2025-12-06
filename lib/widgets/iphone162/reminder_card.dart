import 'package:flutter/material.dart';

class ReminderCard extends StatelessWidget {
  final String time;
  final bool hasAlarm;
  final bool isCompleted;

  const ReminderCard({
    super.key,
    required this.time,
    required this.hasAlarm,
    required this.isCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFDEE8F5), width: 0.5),
      ),
      child: Row(
        children: [
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(
                  fontSize: 14,
                  letterSpacing: 0.01,
                  fontFamily: 'Roboto',
                ),
                children: [
                  const TextSpan(
                    text: 'Nhắc nhở uống nước lúc',
                    style: TextStyle(color: Colors.black),
                  ),
                  TextSpan(
                    text: ' $time',
                    style: const TextStyle(
                      color: Color(0xFF0D45FC),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Row(
            children: [
              Icon(
                hasAlarm ? Icons.alarm : Icons.alarm_off,
                size: 24,
                color: Colors.grey[600],
              ),
              const SizedBox(width: 8),
              Icon(
                isCompleted ? Icons.check_circle : Icons.check_circle_outline,
                size: 24,
                color: Colors.grey[600],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
