import 'package:flutter/material.dart';
import 'package:forgot_pay/ui/colors.dart';
import 'package:table_calendar/table_calendar.dart';

class StartScreen extends StatefulWidget {
  const StartScreen({super.key});

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  final DateTime _focusDate = DateTime.now();
  DateTime? _selectedDate;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Не забудь оплатить')),
      body: Column(
        children: [
          const SizedBox(height: 10),
          TableCalendar(
            rowHeight: 40,
            daysOfWeekHeight: 24.0,
            focusedDay: _focusDate,
            firstDay: DateTime.utc(2025, 01, 01),
            lastDay: DateTime.utc(2050, 01, 01),
            selectedDayPredicate: (day) {
              return isSameDay(_selectedDate, day);
            },
          ),
          Expanded(
            child: ListTileTheme(
              data: const ListTileThemeData(textColor: AppColors.textPrimary),
              child: ListView(
                children: [
                  ListTile(
                    leading: Icon(Icons.access_alarm),
                    title: Text('Заплатить за Yandex'),
                    onTap: () {
                      
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.access_alarm),
                    title: Text('Заплатить за ChatGpt'),
                  ),
                  ListTile(leading: Icon(Icons.access_alarm), title: Text('Заплатить за Cursor')),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
