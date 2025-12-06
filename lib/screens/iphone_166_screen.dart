import 'package:flutter/material.dart';
import '../widgets/iphone166/custom_app_bar.dart';
import '../widgets/iphone166/tea_image.dart';
import '../widgets/iphone166/tea_info_card.dart';

class Iphone166 extends StatelessWidget {
  const Iphone166({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const CustomAppBar(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 24),
                    const TeaImage(),
                    const SizedBox(height: 24),
                    TeaInfoCard(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
