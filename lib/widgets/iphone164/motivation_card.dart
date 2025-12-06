import 'package:flutter/material.dart';

class MotivationCard extends StatelessWidget {
  const MotivationCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFDEE8F5), width: 0.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Lượng nước uống',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.black,
                    letterSpacing: 0.1,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE4F2FC),
                    borderRadius: BorderRadius.circular(8.35),
                  ),
                  child: const Text(
                    'Sửa',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.black,
                      letterSpacing: 0.05,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              height: 46,
              decoration: BoxDecoration(
                color: const Color(0xFFFDFEFF),
                borderRadius: BorderRadius.circular(23),
                border: Border.all(color: const Color(0xFF327AC9), width: 0.3),
              ),
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(23),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF327AC9), Color(0xFF5BA3E8)],
                      ),
                    ),
                  ),
                  FractionallySizedBox(
                    widthFactor: 0.58,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(23),
                        gradient: const LinearGradient(
                          colors: [Color(0xFF0EAD69), Color(0xFF4DD99C)],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildWaterLabel('0ml', const Color(0xFFFF6154)),
                _buildWaterLabel('200ml', const Color(0xFF327AC9)),
                const Spacer(),
                _buildWaterLabel('1000ml', const Color(0xFF0EAD69)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWaterLabel(String text, Color color) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 8,
        color: color,
        fontWeight: text == '1000ml' ? FontWeight.w600 : FontWeight.w500,
        letterSpacing: 0.1,
      ),
    );
  }
}
