import 'package:material_ui/material_ui.dart';
import 'package:classwork_2/pages/signup_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final username = TextEditingController();
    final password = TextEditingController();
    bool hidePassword = true;

    // MediaQuery: screen width
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // circle 1 (behind)
            Positioned(
              top: -width * 0.1,
              left: -width * 0.1,
              child: CircleAvatar(
                radius: width * 0.25,
                backgroundColor: Colors.purple.shade50,
              ),
            ),

            // circle 2 (behind)
            Positioned(
              bottom: -width * 0.1,
              right: -width * 0.1,
              child: CircleAvatar(
                radius: width * 0.25,
                backgroundColor: Colors.purple.shade50,
              ),
            ),

            // login form
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: SizedBox(
                  width: 380,
                  child: StatefulBuilder(
                    builder: (context, setState) {
                      return Column(
                        mainAxisSize: .min,
                        crossAxisAlignment: .stretch,
                        children: [
                          const SizedBox(height: 32),
                          Image.asset(
                            'assets/images/carebridge_logo.png',
                            width: 150,
                            height: 150,
                          ),
                          const Text(
                            'Welcome Back',
                            textAlign: .center,
                            style: TextStyle(fontSize: 26, fontWeight: .bold),
                          ),
                          const SizedBox(height: 40),
                          TextField(
                            controller: username,
                            decoration: InputDecoration(
                              labelText: 'Username',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          TextField(
                            controller: password,
                            decoration: InputDecoration(
                              labelText: 'Password',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  hidePassword
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                ),
                                onPressed: () {
                                  setState(() {
                                    hidePassword = !hidePassword;
                                  });
                                },
                              ),
                            ),
                          ),
                          Align(
                            alignment: .centerRight,
                            child: TextButton(
                              onPressed: () {},
                              child: const Text('Forgot Password ?'),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Center(
                            child: SizedBox(
                              width: 170,
                              height: 46,
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF5B2FC0),
                                  foregroundColor: Colors.white,
                                ),
                                child: const Text('Login'),
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          Row(
                            mainAxisAlignment: .center,
                            children: [
                              const Text(
                                "Don't have an account?",
                                style: TextStyle(fontSize: 12),
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => SignupScreen(),
                                    ),
                                  );
                                },
                                child: const Text('sign up'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // GridView: 2 columns
                          SizedBox(
                            height: 260,
                            child: GridView.count(
                              crossAxisCount: 2,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                              childAspectRatio: 1.5,
                              children: [
                                Container(
                                  color: Colors.purple.shade50,
                                  child: const Column(
                                    mainAxisAlignment: .center,
                                    children: [
                                      Icon(Icons.home),
                                      Text('Home Care'),
                                    ],
                                  ),
                                ),
                                Container(
                                  color: Colors.purple.shade50,
                                  child: const Column(
                                    mainAxisAlignment: .center,
                                    children: [
                                      Icon(Icons.accessibility_new),
                                      Text('Physiotherapy'),
                                    ],
                                  ),
                                ),
                                Container(
                                  color: Colors.purple.shade50,
                                  child: const Column(
                                    mainAxisAlignment: .center,
                                    children: [
                                      Icon(Icons.medical_services),
                                      Text('Nursing'),
                                    ],
                                  ),
                                ),
                                Container(
                                  color: Colors.purple.shade50,
                                  child: const Column(
                                    mainAxisAlignment: .center,
                                    children: [
                                      Icon(Icons.chat),
                                      Text('Companionship'),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                        ],
                      );
                    },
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
