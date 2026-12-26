import 'package:material_ui/material_ui.dart';

import 'onboarding_screen1.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isTablet = size.width >= 600;
    final logoSize = isTablet
        ? (size.shortestSide * 0.28).clamp(180.0, 240.0)
        : (size.width * 0.38).clamp(120.0, 165.0);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            top: -size.shortestSide * 0.22,
            right: -size.shortestSide * 0.18,
            child: Container(
              width: size.shortestSide * 0.55,
              height: size.shortestSide * 0.55,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF5B49E8).withValues(alpha: 0.08),
              ),
            ),
          ),
          Positioned(
            bottom: -size.shortestSide * 0.25,
            left: -size.shortestSide * 0.2,
            child: Container(
              width: size.shortestSide * 0.65,
              height: size.shortestSide * 0.65,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF5B49E8).withValues(alpha: 0.06),
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: isTablet ? 56 : 24,
                  vertical: 24,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: isTablet ? 540 : 380),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/images/carebridge_logo.png',
                        width: logoSize,
                        height: logoSize,
                        fit: BoxFit.contain,
                      ),
                      SizedBox(height: isTablet ? 32 : 24),
                      Text(
                        'CareBridge',
                        style: TextStyle(
                          fontSize: isTablet ? 34 : 22,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF14213D),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Care That Stays Close, Even When You're Far",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: isTablet ? 18 : 13,
                          color: const Color(0xFF3D4A66),
                        ),
                      ),
                      SizedBox(height: isTablet ? 48 : 40),
                      SizedBox(
                        width: isTablet ? 280 : 200,
                        height: isTablet ? 56 : 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF5B49E8),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const OnboardingPage1(),
                              ),
                            );
                          },
                          child: Text(
                            'Continue',
                            style: TextStyle(
                              fontSize: isTablet ? 18 : 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
