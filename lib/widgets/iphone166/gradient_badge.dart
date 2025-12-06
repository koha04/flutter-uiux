import 'package:flutter/material.dart';

class GradientBadge extends StatelessWidget {
  final String text;

  const GradientBadge({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFFA471F6).withOpacity(0.5),
            const Color(0xFF731CFF).withOpacity(0.5),
          ],
          stops: const [0.37, 1.0],
        ),
        border: Border.all(
          width: 1,
          color: Colors.transparent,
        ),
      ),
      child: CustomPaint(
        painter: GradientBorderPainter(),
        child: Text(
          text,
          style: const TextStyle(
            fontFamily: 'Roboto',
            fontSize: 20,
            color: Colors.black,
          ),
        ),
      ),
    );
  }
}

class GradientBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final gradient = const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xFF710074),
        Color(0xFFD300DA),
      ],
    );

    final paint = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(5));
    canvas.drawRRect(rrect, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
