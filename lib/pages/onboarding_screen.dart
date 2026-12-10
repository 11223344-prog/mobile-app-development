
import 'package:material_ui/material_ui.dart';
import 'package:classwork_2/pages/login_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = PageController();
    int page = 0;
    const purple = Color(0xFF5B49E8);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F7FC),
      body: SafeArea(
        child: StatefulBuilder(
          builder: (context, setState) {
            void goLogin() {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
              );
            }

            void next() {
              if (page == 2) {
                goLogin();
              } else {
                controller.nextPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              }
            }

            Widget dot(int index) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: page == index ? 22 : 7,
                height: 7,
                decoration: BoxDecoration(
                  color: page == index ? purple : const Color(0xFFD5D3E2),
                  borderRadius: BorderRadius.circular(4),
                ),
              );
            }

            Widget texts(String title, String body) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  children: [
                    Text(
                      title,
                      textAlign: .center,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: .bold,
                        color: Color(0xFF14142B),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      body,
                      textAlign: .center,
                      style: const TextStyle(
                        fontSize: 15,
                        color: Color(0xFF6B6B80),
                      ),
                    ),
                  ],
                ),
              );
            }

            Widget card(Widget child) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: const LinearGradient(
                    begin: .topLeft,
                    end: .bottomRight,
                    colors: [Color(0xFFEDE7FF), Color(0xFFB7F5D6)],
                  ),
                ),
                child: child,
              );
            }

            Widget whiteBox(Widget child) {
              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: child,
              );
            }

            Widget day(String name, String number, bool selected) {
              return Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: selected ? purple : const Color(0xFFF1F0F8),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Text(
                        name,
                        style: TextStyle(
                          fontSize: 11,
                          color: selected ? Colors.white : Colors.black54,
                        ),
                      ),
                      Text(
                        number,
                        style: TextStyle(
                          fontWeight: .bold,
                          color: selected ? Colors.white : Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            Widget service(
              IconData icon,
              Color iconBg,
              String title,
              String sub,
              String time,
              Color timeBg,
            ) {
              return Container(
                margin: const EdgeInsets.only(top: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: iconBg,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(icon, size: 20),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            title,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: .bold,
                            ),
                          ),
                          Text(
                            sub,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: timeBg,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        time,
                        style: const TextStyle(fontSize: 11, fontWeight: .w600),
                      ),
                    ),
                  ],
                ),
              );
            }

            // Page 1: Trusted Caregivers
            final page1 = Center(
              child: texts(
                'Trusted Caregivers',
                "Verified, compassionate professionals dedicated to your loved ones' safety and comfort.",
              ),
            );

            // Page 2: Easy Service Booking
            final page2 = Center(
              child: Column(
                mainAxisSize: .min,
                children: [
                  card(
                    Column(
                      children: [
                        whiteBox(
                          Column(
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.calendar_today,
                                    size: 16,
                                    color: purple,
                                  ),
                                  const SizedBox(width: 6),
                                  const Text(
                                    'October 2024',
                                    style: TextStyle(fontWeight: .bold),
                                  ),
                                  const Spacer(),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFB7F5D6),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Text(
                                      'Available',
                                      style: TextStyle(fontSize: 11),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  day('Mon', '14', false),
                                  day('Tue', '15', true),
                                  day('Wed', '16', false),
                                  day('Thu', '17', false),
                                ],
                              ),
                            ],
                          ),
                        ),
                        service(
                          Icons.home_outlined,
                          const Color(0xFFEDE7FF),
                          'Home Care',
                          'Daily living & companionship',
                          '9:00 AM',
                          const Color(0xFFEDE7FF),
                        ),
                        service(
                          Icons.accessibility_new,
                          const Color(0xFFB7F5D6),
                          'Physiotherapy',
                          'Mobility & recovery',
                          '11:30 AM',
                          const Color(0xFFB7F5D6),
                        ),
                        service(
                          Icons.medical_services_outlined,
                          const Color(0xFFFFE3C2),
                          'Nursing',
                          'Vitals & medication care',
                          '2:00 PM',
                          const Color(0xFFFFE3C2),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  texts(
                    'Easy Service Booking',
                    'Schedule home care, physiotherapy, or nursing visits in just a few taps.',
                  ),
                ],
              ),
            );

            // Page 3: Stay Connected Anywhere
            final page3 = Center(
              child: Column(
                mainAxisSize: .min,
                children: [
                  card(
                    Column(
                      children: [
                        whiteBox(
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: const BoxDecoration(
                                  color: Color(0xFFEDE7FF),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.person, color: purple),
                              ),
                              const SizedBox(width: 10),
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: .start,
                                  children: [
                                    Text(
                                      'Elena Rostova, RN',
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: .bold,
                                      ),
                                    ),
                                    Text(
                                      'Video check-in active',
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: Color(0xFF1E8E5A),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: const BoxDecoration(
                                  color: purple,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.call,
                                  size: 18,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Align(
                          alignment: .centerLeft,
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 230),
                            child: whiteBox(
                              const Text(
                                "Good morning! Margaret's vitals look great today. BP is 118/76.",
                                style: TextStyle(fontSize: 13),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Align(
                          alignment: .centerRight,
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: purple,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Text(
                              'Thank you so much for the update!',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFB7F5D6),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.check_circle,
                                color: Color(0xFF1E8E5A),
                              ),
                              const SizedBox(width: 8),
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: .start,
                                  children: [
                                    Text(
                                      'Morning Medication',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: .bold,
                                      ),
                                    ),
                                    Text(
                                      'Completed • 9:00 AM',
                                      style: TextStyle(fontSize: 11),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Text(
                                  'Live',
                                  style: TextStyle(fontSize: 11),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  texts(
                    'Stay Connected Anywhere',
                    "Communicate easily through calls, messages, and real-time updates—even when you're far.",
                  ),
                ],
              ),
            );

            return Column(
              children: [
                Align(
                  alignment: .centerRight,
                  child: TextButton(
                    onPressed: goLogin,
                    child: const Text(
                      'Skip',
                      style: TextStyle(color: Colors.black87),
                    ),
                  ),
                ),
                Expanded(
                  child: PageView(
                    controller: controller,
                    onPageChanged: (index) {
                      setState(() {
                        page = index;
                      });
                    },
                    children: [page1, page2, page3],
                  ),
                ),
                Row(
                  mainAxisAlignment: .center,
                  children: [dot(0), dot(1), dot(2)],
                ),
                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: next,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: purple,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(page == 2 ? 'Get Started' : 'Next'),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
