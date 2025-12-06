import 'package:flutter/material.dart';

class SuggestionItem extends StatelessWidget {
  final String text;

  const SuggestionItem({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 24,
      decoration: BoxDecoration(
        color: const Color(0xFFE4F2FC),
        borderRadius: BorderRadius.circular(8.35),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          color: Colors.black,
          letterSpacing: 0.1,
        ),
      ),
    );
  }
}
