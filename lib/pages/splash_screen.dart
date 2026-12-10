import 'package:material_ui/material_ui.dart';
import 'package:classwork_2/pages/onboarding_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: .topCenter,
            end: .bottomCenter,
            colors: [Color(0xFFEDE7FF), Color(0xFFEAF4FF), Color(0xFFB7F5D6)],
          ),
        ),
        child: Column(
          crossAxisAlignment: .center,
          children: [
            const Spacer(),
            Image.asset(
              'assets/images/carebridge_logo.png',
              width: 200,
              height: 200,
            ),
            const SizedBox(height: 20),
            const Text(
              'CareBridge',
              style: TextStyle(fontSize: 24, fontWeight: .bold),
            ),
            const Text("Care That Stays Close, Even When You're Far"),
            const Spacer(),
            SizedBox(
              width: 120,
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(seconds: 5),
                onEnd: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => OnboardingScreen()),
                  );
                },
                builder: (context, value, child) {
                  return LinearProgressIndicator(value: value);
                },
              ),
            ),
            const SizedBox(height: 8),
            const Text('Connecting care...'),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
