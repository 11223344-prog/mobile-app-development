// import 'package:classwork_2/pages/dashboard_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:classwork_2/pages/splash_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false,
     home: SplashScreen(),
     );
  }
}
