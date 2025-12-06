import 'package:flutter/material.dart';
import 'day_progress_item.dart';

class WaterIntakeCard extends StatelessWidget {
  final int weekNumber;

  const WaterIntakeCard({
    super.key,
    required this.weekNumber,
  });

  @override
  Widget build(BuildContext context) {
    final days = [
      {'label': 'Hai', 'completed': 'true'},
      {'label': 'Ba', 'completed': 'true'},
      {'label': 'Tư', 'completed': 'true'},
      {'label': 'Năm', 'completed': 'true'},
      {'label': 'Sáu', 'completed': 'true'},
      {'label': 'Bảy', 'completed': 'false'},
      {'label': 'CN', 'completed': 'true'},
      {'label': 'CN', 'completed': 'true'},
      {'label': 'CN', 'completed': 'false'},
      {'label': 'CN', 'completed': 'false'},
    ];

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFA471F6), width: 0.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 35,
                  height: 27,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE8D4FF),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 16),
                const Icon(
                  Icons.emoji_events,
                  size: 60,
                  color: Color(0xFFA471F6),
                ),
                const SizedBox(width: 16),
                Container(
                  width: 35,
                  height: 27,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE8D4FF),
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Tuần $weekNumber',
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black,
                  letterSpacing: 0.06,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: days
                  .map((day) => DayProgressItem(
                        label: day['label']!,
                        isCompleted: day['completed'] == 'true',
                      ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
