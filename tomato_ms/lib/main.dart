import 'package:material_ui/material_ui.dart';
import 'package:tomato_ms/features/splash_welcome/welcome_screen.dart';

import 'features/splash_welcome/splash_screen.dart';

void main() {
  runApp(const TomatoFlowApp());
}

class TomatoFlowApp extends StatelessWidget {
  const TomatoFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(nextScreen: const WelcomeScreen()),
    );
  }
}
