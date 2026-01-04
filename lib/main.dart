import 'package:flutter/material.dart';
import 'package:whatsapp_like/screens/main_screen.dart';
import 'package:whatsapp_like/theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,

      /// ==============================================
      /// Theme Configuration
      /// ==============================================
      themeMode: ThemeMode.dark,
      darkTheme: whatsappDarkTheme,
      home: const MainScreen(),
    );
  }
}

