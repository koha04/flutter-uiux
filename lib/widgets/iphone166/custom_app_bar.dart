import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: Center(
                  child: Text(
                    '9:41',
                    style: TextStyle(
                      fontFamily: 'SF Pro',
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
              Image.network(
                'https://vienhuyethoc.vn/wp-content/uploads/2023/01/tra-xanh-117.jpg',
                height: 22,
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 27),
          child: Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: const BoxDecoration(
                  color: Color(0xFF9E8DE1),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Image.network(
                    'https://vienhuyethoc.vn/wp-content/uploads/2023/01/tra-xanh-117.jpg',
                    width: 10,
                    height: 19,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              SizedBox(
                width: 20,
                height: 28,
                child: Stack(
                  children: [
                    Positioned(
                      left: 0.65,
                      top: 13.4,
                      child: Image.network(
                        'https://c.animaapp.com/mitpasqyRIGLv4/img/vector-33.svg',
                        width: 13.75,
                      ),
                    ),
                    Positioned(
                      left: 0.76,
                      top: 13.32,
                      child: Image.network(
                        'https://c.animaapp.com/mitpasqyRIGLv4/img/vector-34.svg',
                        width: 5.3,
                        height: 7.43,
                      ),
                    ),
                    Positioned(
                      left: 0.76,
                      top: 5.89,
                      child: Image.network(
                        'https://c.animaapp.com/mitpasqyRIGLv4/img/vector-35.svg',
                        width: 5.3,
                        height: 7.43,
                      ),
                    ),
                  ],
                ),
              ),
              const Expanded(
                child: Center(
                  child: Text(
                    'Trà',
                    style: TextStyle(
                      fontFamily: 'Roboto',
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
