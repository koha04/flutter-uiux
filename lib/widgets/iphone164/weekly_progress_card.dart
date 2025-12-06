import 'package:flutter/material.dart';
import 'day_progress_item.dart';

class WeeklyProgressCard extends StatelessWidget {
  final int weekNumber;

  const WeeklyProgressCard({
    super.key,
    required this.weekNumber,
  });

  @override
  Widget build(BuildContext context) {
    final days = _getDaysForWeek(weekNumber);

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
            Stack(
              alignment: Alignment.center,
              children: [
                const Icon(
                  Icons.emoji_events,
                  size: 60,
                  color: Color(0xFFA471F6),
                ),
                Positioned(
                  left: 0,
                  child: Container(
                    width: 35,
                    height: 27,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE8D4FF),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Positioned(
                  right: 0,
                  child: Container(
                    width: 35,
                    height: 27,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE8D4FF),
                      shape: BoxShape.circle,
                    ),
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

  List<Map<String, String>> _getDaysForWeek(int week) {
    switch (week) {
      case 1:
        return [
          {'label': 'Hai', 'completed': 'true'},
          {'label': 'Ba', 'completed': 'true'},
          {'label': 'Tư', 'completed': 'true'},
          {'label': 'Năm', 'completed': 'true'},
          {'label': 'Sáu', 'completed': 'true'},
          {'label': 'Bảy', 'completed': 'true'},
          {'label': 'CN', 'completed': 'true'},
          {'label': 'CN', 'completed': 'true'},
          {'label': 'CN', 'completed': 'true'},
        ];
      case 2:
        return [
          {'label': 'Hai', 'completed': 'true'},
          {'label': 'Ba', 'completed': 'true'},
          {'label': 'Tư', 'completed': 'false'},
          {'label': 'Năm', 'completed': 'true'},
          {'label': 'Sáu', 'completed': 'true'},
          {'label': 'Bảy', 'completed': 'true'},
          {'label': 'CN', 'completed': 'true'},
          {'label': 'CN', 'completed': 'true'},
          {'label': 'CN', 'completed': 'true'},
          {'label': 'CN', 'completed': 'true'},
        ];
      case 4:
        return [
          {'label': 'Hai', 'completed': 'true'},
          {'label': 'Ba', 'completed': 'false'},
          {'label': 'Tư', 'completed': 'true'},
          {'label': 'Năm', 'completed': 'true'},
          {'label': 'Sáu', 'completed': 'true'},
          {'label': 'Bảy', 'completed': 'true'},
          {'label': 'CN', 'completed': 'true'},
          {'label': 'CN', 'completed': 'true'},
          {'label': 'CN', 'completed': 'true'},
          {'label': 'CN', 'completed': 'true'},
        ];
      default:
        return [];
    }
  }
}
