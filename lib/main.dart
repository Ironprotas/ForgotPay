
import 'package:flutter/material.dart';
import 'package:forgot_pay/ui/colors.dart';
import 'package:forgot_pay/ui/screens/main/start_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Не забудь оплатить',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.surface),
        textTheme: Typography.whiteCupertino,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.background,
          surfaceTintColor: Colors.transparent,
        ),
      ),
      home: const StartScreen(),
    );
  }
}
