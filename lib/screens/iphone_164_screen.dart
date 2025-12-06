import 'package:flutter/material.dart';
import '../widgets/iphone164/status_bar.dart';
import '../widgets/iphone164/app_bar_widget.dart';
import '../widgets/iphone164/motivation_card.dart';
import '../widgets/iphone164/suggestion_item.dart';
import '../widgets/iphone164/weekly_progress_card.dart';
import '../widgets/iphone164/water_intake_card.dart';

class Iphone164 extends StatefulWidget {
  const Iphone164({super.key});

  @override
  State<Iphone164> createState() => _Iphone164State();
}

class _Iphone164State extends State<Iphone164> with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _fadeAnimations;
  late List<Animation<Offset>> _slideAnimations;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
  }

  void _setupAnimations() {
    _controllers = List.generate(
      6,
      (index) => AnimationController(
        duration: const Duration(milliseconds: 600),
        vsync: this,
      ),
    );

    _fadeAnimations = _controllers.map((controller) {
      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: controller, curve: Curves.easeOut),
      );
    }).toList();

    _slideAnimations = _controllers.map((controller) {
      return Tween<Offset>(
        begin: const Offset(0, 0.1),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOut));
    }).toList();

    for (int i = 0; i < _controllers.length; i++) {
      Future.delayed(Duration(milliseconds: i * 200), () {
        if (mounted) _controllers[i].forward();
      });
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const StatusBar(),
            const AppBarWidget(),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    children: [
                      const SizedBox(height: 16),
                      _buildAnimatedWidget(0, const MotivationCard()),
                      const SizedBox(height: 16),
                      _buildAnimatedWidget(
                        1,
                        const Column(
                          children: [
                            SuggestionItem(
                              text: 'Gợi ý nước uống ít Calo - Tăng cường sức khỏe',
                            ),
                            SizedBox(height: 8),
                            SuggestionItem(
                              text: 'Gợi ý bài tập  - Săn chắc sơ thể',
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildAnimatedWidget(
                        2,
                        const WeeklyProgressCard(weekNumber: 1),
                      ),
                      const SizedBox(height: 16),
                      _buildAnimatedWidget(
                        3,
                        const WeeklyProgressCard(weekNumber: 2),
                      ),
                      const SizedBox(height: 16),
                      _buildAnimatedWidget(
                        4,
                        const WaterIntakeCard(weekNumber: 3),
                      ),
                      const SizedBox(height: 16),
                      _buildAnimatedWidget(
                        5,
                        const WeeklyProgressCard(weekNumber: 4),
                      ),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: FloatingActionButton.extended(
          onPressed: () {},
          backgroundColor: const Color(0xFFA471F6),
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          label: const SizedBox(
            width: double.infinity,
            child: Text(
              'Drink Water',
              textAlign: TextAlign.center,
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
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildAnimatedWidget(int index, Widget child) {
    return FadeTransition(
      opacity: _fadeAnimations[index],
      child: SlideTransition(
        position: _slideAnimations[index],
        child: child,
      ),
    );
  }
}
