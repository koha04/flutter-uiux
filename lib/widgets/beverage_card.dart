import 'package:flutter/material.dart';
import '../models/beverage.dart';

class BeverageCard extends StatefulWidget {
  final Beverage beverage;
  final Duration animationDelay;

  const BeverageCard({
    super.key,
    required this.beverage,
    this.animationDelay = Duration.zero,
  });

  @override
  State<BeverageCard> createState() => _BeverageCardState();
}

class _BeverageCardState extends State<BeverageCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, -0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    Future.delayed(widget.animationDelay, () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Container(
          height: 167,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: const Color(0x594E4E4E),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: CustomPaint(
            painter: GradientBorderPainter(),
            child: Stack(
              children: [
                _buildCategoryBadge(),
                _buildImage(),
                _buildContent(),
                _buildCalories(),
                _buildFavoriteButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryBadge() {
    return Positioned(
      top: 0,
      left: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0x80A471F6),
              Color(0x80731CFF),
            ],
          ),
        ),
        child: CustomPaint(
          painter: BadgeBorderPainter(),
          child: Padding(
            padding: const EdgeInsets.all(1),
            child: Text(
              widget.beverage.category,
              style: const TextStyle(
                fontFamily: 'Roboto',
                fontSize: 20,
                color: Colors.black,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImage() {
    return Positioned(
      top: -37,
      right: 16,
      child: Image.network(
        widget.beverage.imageUrl,
        width: 164,
        height: 164,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: 164,
            height: 164,
            color: Colors.grey[200],
            child: const Icon(Icons.local_drink, size: 80),
          );
        },
      ),
    );
  }

  Widget _buildContent() {
    return Positioned(
      top: 71,
      left: 17,
      right: 67,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.beverage.name,
            style: const TextStyle(
              fontFamily: 'Roboto',
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            widget.beverage.description,
            style: const TextStyle(
              fontFamily: 'Roboto',
              fontSize: 14,
              color: Color(0xFF9A9A9A),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalories() {
    return Positioned(
      bottom: 16,
      left: 16,
      child: Row(
        children: [
          const Icon(
            Icons.local_fire_department,
            size: 16,
            color: Colors.black,
          ),
          const SizedBox(width: 8),
          Text(
            widget.beverage.calories,
            style: const TextStyle(
              fontFamily: 'Roboto',
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFavoriteButton() {
    return Positioned(
      bottom: 16,
      right: 16,
      child: IconButton(
        icon: Image.network(
          'https://c.animaapp.com/mitoj8okbcEMrv/img/frame-6.svg',
          width: 21,
          height: 21,
        ),
        onPressed: () {},
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(),
      ),
    );
  }
}

class GradientBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(20));

    final paint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF710074),
          Color(0xFFD300DA),
        ],
      ).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    canvas.drawRRect(rrect, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class BadgeBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final rrect = RRect.fromRectAndCorners(
      rect,
      topLeft: const Radius.circular(20),
      bottomRight: const Radius.circular(20),
    );

    final paint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF710074),
          Color(0xFFD300DA),
        ],
      ).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    canvas.drawRRect(rrect, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
