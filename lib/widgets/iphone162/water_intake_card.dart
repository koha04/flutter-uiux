import 'package:flutter/material.dart';

class WaterIntakeCard extends StatelessWidget {
  const WaterIntakeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFDEE8F5), width: 0.5),
      ),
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
                  letterSpacing: 0.1,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFE4F2FC),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Sửa',
                  style: TextStyle(
                    fontSize: 12,
                    letterSpacing: 0.05,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Stack(
            children: [
              Container(
                height: 46,
                decoration: BoxDecoration(
                  color: const Color(0xFFFDFEFF),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: const Color(0xFF327AC9), width: 0.3),
                ),
              ),
              Container(
                height: 46,
                width: 85,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  gradient: const LinearGradient(
                    colors: [Color(0xFFA471F6), Color(0xFF604290)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                '0ml',
                style: TextStyle(
                  fontSize: 8,
                  color: Color(0xFFFF6154),
                  fontWeight: FontWeight.w500,
                ),
              ),
              Row(
                children: [
                  const Text(
                    '200ml',
                    style: TextStyle(
                      fontSize: 8,
                      color: Color(0xFF327AC9),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Image.asset(
                    'assets/images/water_drop.png',
                    width: 9,
                    height: 9,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.water_drop, size: 9, color: Color(0xFF327AC9));
                    },
                  ),
                ],
              ),
              const Text(
                '1000ml',
                style: TextStyle(
                  fontSize: 8,
                  color: Color(0xFF0EAD69),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
