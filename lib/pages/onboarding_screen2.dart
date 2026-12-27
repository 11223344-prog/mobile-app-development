import 'package:material_ui/material_ui.dart';

import 'login_screen.dart';
import 'onboarding_screen3.dart';

class OnboardingPage2 extends StatelessWidget {
  const OnboardingPage2({super.key});

  @override
  Widget build(BuildContext context) {
    const purple = Color(0xFF5B49E8);
    final size = MediaQuery.sizeOf(context);
    final isTablet = size.width >= 600;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F7FC),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                const SizedBox(height: 48),
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(
                        horizontal: isTablet ? 56 : 32,
                      ),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: isTablet ? 560 : 380,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          spacing: 10,
                          children: [
                            Text(
                              'Easy Service Booking',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: isTablet ? 34 : 24,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF14142B),
                              ),
                            ),
                            Text(
                              'Schedule home care, physiotherapy, or nursing visits in just a few taps.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: isTablet ? 18 : 15,
                                color: const Color(0xFF6B6B80),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // three dots (middle one is active)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD5D3E2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: 22,
                      height: 7,
                      decoration: BoxDecoration(
                        color: purple,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD5D3E2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                ),

                Padding(
                  padding: EdgeInsets.all(isTablet ? 40 : 24),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: isTablet ? 520 : 380),
                    child: SizedBox(
                      width: double.infinity,
                      height: isTablet ? 56 : 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: purple,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const OnboardingPage3(),
                            ),
                          );
                        },
                        child: const Text(
                          'Next',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              top: 4,
              right: 8,
              child: TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                  );
                },
                child: Text(
                  'Skip',
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: isTablet ? 16 : 14,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
