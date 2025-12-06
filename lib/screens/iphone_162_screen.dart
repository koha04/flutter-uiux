import 'package:flutter/material.dart';
import '../widgets/iphone162/status_bar.dart';
import '../widgets/iphone162/back_button_widget.dart';
import '../widgets/iphone162/water_intake_card.dart';
import '../widgets/iphone162/weekly_goal_card.dart';
import '../widgets/iphone162/reminder_card.dart';
import '../widgets/iphone162/drink_water_button.dart';
import '../widgets/iphone162/add_reminder_button.dart';

class Iphone162 extends StatelessWidget {
  const Iphone162({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                const StatusBar(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        const SizedBox(height: 60),
                        const WaterIntakeCard(),
                        const SizedBox(height: 16),
                        const WeeklyGoalCard(),
                        const SizedBox(height: 16),
                        ReminderCard(
                          time: '9h',
                          hasAlarm: false,
                          isCompleted: false,
                        ),
                        const SizedBox(height: 12),
                        ReminderCard(
                          time: '12h',
                          hasAlarm: false,
                          isCompleted: false,
                        ),
                        const SizedBox(height: 12),
                        ReminderCard(
                          time: '15h',
                          hasAlarm: true,
                          isCompleted: false,
                        ),
                        const SizedBox(height: 12),
                        ReminderCard(
                          time: '9h',
                          hasAlarm: false,
                          isCompleted: false,
                        ),
                        const SizedBox(height: 12),
                        ReminderCard(
                          time: '12h',
                          hasAlarm: false,
                          isCompleted: false,
                        ),
                        const SizedBox(height: 12),
                        ReminderCard(
                          time: '15h',
                          hasAlarm: false,
                          isCompleted: false,
                        ),
                        const SizedBox(height: 120),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const Positioned(
              top: 45,
              left: 33,
              child: BackButtonWidget(),
            ),
            const Positioned(
              bottom: 20,
              right: 184,
              child: AddReminderButton(),
            ),
            const Positioned(
              bottom: 20,
              left: 0,
              right: 0,
              child: DrinkWaterButton(),
            ),
          ],
        ),
      ),
    );
  }
}
