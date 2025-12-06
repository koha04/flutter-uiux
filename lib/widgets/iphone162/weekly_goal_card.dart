import 'package:flutter/material.dart';

class WeeklyGoalCard extends StatelessWidget {
  const WeeklyGoalCard({super.key});

  @override
  Widget build(BuildContext context) {
    final weekDays = [
      {'day': 'Hai', 'amount': '1000ml', 'progress': 1.0},
      {'day': 'Ba', 'amount': '800ml', 'progress': 0.85},
      {'day': 'Tư', 'amount': '400ml', 'progress': 0.4},
      {'day': 'Năm', 'amount': '800ml', 'progress': 0.85},
      {'day': 'Sáu', 'amount': '1000ml', 'progress': 1.0},
      {'day': 'Bảy', 'amount': '1000ml', 'progress': 1.0},
      {'day': 'CN', 'amount': '200ml', 'progress': 0.2},
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFDEE8F5), width: 0.5),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Mục tiêu Tuần',
                style: TextStyle(
                  fontSize: 13,
                  letterSpacing: 0.1,
                ),
              ),
              GestureDetector(
                onTap: () {},
                child: const Text(
                  'Xem chi tiết',
                  style: TextStyle(
                    fontSize: 10,
                    color: Color(0xFF00658C),
                    letterSpacing: 0.1,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: weekDays.map((day) {
              return Container(
                width: 36,
                height: 46,
                decoration: BoxDecoration(
                  color: const Color(0xFFFDFEFF),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: const Color(0xFF327AC9), width: 0.3),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: 46 * (day['progress'] as double),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFA471F6), Color(0xFF604290)],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 8,
                      left: 0,
                      right: 0,
                      child: Text(
                        day['amount'] as String,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 8,
                          color: Color(0xFF21293D),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 8,
                      left: 0,
                      right: 0,
                      child: Text(
                        day['day'] as String,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF2452DB),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          Stack(
            children: [
              Container(
                height: 21,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(color: const Color(0xFFA471F6), width: 0.3),
                ),
              ),
              Container(
                height: 21,
                width: MediaQuery.of(context).size.width * 0.6,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  gradient: const LinearGradient(
                    colors: [Color(0xFFA471F6), Color(0xFF604290)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.25),
                      blurRadius: 4,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          RichText(
            text: const TextSpan(
              style: TextStyle(
                fontSize: 12,
                letterSpacing: 0.1,
                fontFamily: 'Roboto',
              ),
              children: [
                TextSpan(
                  text: 'Tiến độ hoàn thành : ',
                  style: TextStyle(color: Colors.black),
                ),
                TextSpan(
                  text: '60%',
                  style: TextStyle(
                    color: Color(0xFF043FFF),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
