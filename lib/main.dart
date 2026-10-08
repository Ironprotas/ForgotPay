import 'package:flutter/material.dart';
import 'package:forgot_pay/services/pay_task_service.dart';
import 'package:forgot_pay/ui/colors.dart';
import 'package:forgot_pay/ui/screens/main/start_screen.dart';
import 'services/dbase.dart';

late final AppDatabase db;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  db = AppDatabase();
  await db.customSelect('SELECT 1').get();
  final taskService = PayTaskService(db);
  runApp(MyApp(taskService: taskService));
}

class MyApp extends StatelessWidget {
  final PayTaskService taskService;
  const MyApp({super.key, required this.taskService});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Не забудь оплатить',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color.fromARGB(223, 16, 33, 46),
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.surface),
        textTheme: Typography.whiteCupertino,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(223, 16, 33, 46),
          surfaceTintColor: Color.fromARGB(129, 172, 159, 159),
        ),
      ),
      home: StartScreen(taskService: taskService),
    );
  }
}
