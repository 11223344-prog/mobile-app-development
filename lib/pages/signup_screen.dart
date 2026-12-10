
import 'package:material_ui/material_ui.dart';
import 'package:classwork_2/pages/login_screen.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final username = TextEditingController();
    final email = TextEditingController();
    final password = TextEditingController();
    final role = TextEditingController();

    Widget field(String hint, TextEditingController controller) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: TextField(
          controller: controller,
          obscureText: hint == 'Password',
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: const Color(0xFFD4D3D8),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              mainAxisSize: .min,
              crossAxisAlignment: .stretch,
              children: [
                Center(
                  child: Image.asset(
                    'assets/images/carebridge_logo.png',
                    width: 170,
                    height: 170,
                  ),
                ),
                const SizedBox(height: 24),
                field('Username', username),
                field('Email', email),
                field('Password', password),
                field('Role', role),
                const SizedBox(height: 8),
                Align(
                  alignment: .centerLeft,
                  child: SizedBox(
                    width: 120,
                    height: 44,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF5B2FC0),
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Sign Up'),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    const Text(
                      'Already have an account? ',
                      style: TextStyle(fontSize: 12),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LoginScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        'Login',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF3F3FBF),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
