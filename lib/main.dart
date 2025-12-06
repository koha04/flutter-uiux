import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// Make sure these paths are correct in your project structure
import 'screens/iphone_164_screen.dart';
import 'screens/iphone_162_screen.dart';
import 'screens/iphone_166_screen.dart';
import 'screens/iphone_1683_screen.dart';
import 'screens/iphone_165_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      // For iOS status bar icons
      statusBarIconBrightness: Brightness.dark,
      // For Android status bar icons
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const WaterReminderApp());
}

class WaterReminderApp extends StatelessWidget {
  const WaterReminderApp({super.key});

  // Define route names as static constants for better code organization
  static const String initialRoute = '/';
  static const String iphone164Route = '/iphone164';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Water Reminder',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto',
        // Optional: Define visual density for consistent spacing
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // Set the initial route that the app starts on
      initialRoute: initialRoute,

      // Define all named routes the application supports
      routes: {
        // The '/' route maps to the Iphone162 screen (your initial screen)
        initialRoute: (context) => const Iphone1683(),

        // The '/iphone164' route maps to the Iphone164 screen
        iphone164Route: (context) => const Iphone164(),
      },

      // The 'tab' property used previously is not a valid property of MaterialApp
      // when using standard routing. It has been removed.
    );
  }
}

// Example of how you would navigate to the new screen from within a widget:
class SomeWidget extends StatelessWidget {
  const SomeWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        // Use Navigator.pushNamed to go to the other screen
        Navigator.pushNamed(context, WaterReminderApp.iphone164Route);
      },
      child: const Text('Go to Screen 164'),
    );
  }
}
