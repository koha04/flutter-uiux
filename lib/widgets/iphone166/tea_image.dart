import 'package:flutter/material.dart';

class TeaImage extends StatelessWidget {
  const TeaImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 242,
      height: 238,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        image: const DecorationImage(
          image: NetworkImage(
            'https://vienhuyethoc.vn/wp-content/uploads/2023/01/tra-xanh-117.jpg',
          ),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
