import 'package:flutter/material.dart';
import 'storage/subscription_storage.dart';
import 'screens/onboarding/onboarding_screen.dart';
import 'screens/home/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final storage = SubscriptionStorage();
  final isPurchased = await storage.isPurchased();

  runApp(MyApp(isPurchased: isPurchased));
}

class MyApp extends StatelessWidget {
  final bool isPurchased;

  const MyApp({super.key, required this.isPurchased});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Подписка',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
          centerTitle: true,
        ),
      ),
      home: isPurchased ? const HomeScreen() : const OnboardingScreen(),
    );
  }
}
