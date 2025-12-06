import 'package:flutter/material.dart';

class DrinkWaterButton extends StatelessWidget {
  const DrinkWaterButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 357,
        height: 49,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFA471F6), Color(0xFF604290)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.25),
              blurRadius: 4,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {},
            borderRadius: BorderRadius.circular(8),
            child: const Center(
              child: Text(
                'Drink Water',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.06,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
