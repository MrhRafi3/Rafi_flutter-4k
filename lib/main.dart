import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import 'login_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: Get.key,
      debugShowCheckedModeBanner: false,
      title: 'ShopNest',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFF6342)),
        scaffoldBackgroundColor: const Color(0xFFFAF9F7),
      ),
      home: const LoginScreen(),
    );
  }
}
