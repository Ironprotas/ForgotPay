import 'package:flutter/material.dart';
import 'package:forgot_pay/services/dbase.dart';
import 'package:forgot_pay/services/pay_task_service.dart';
import 'package:forgot_pay/ui/screens/notes/create_note.dart';
import 'package:table_calendar/table_calendar.dart';

class StartScreen extends StatefulWidget {
  final PayTaskService taskService;
  const StartScreen({super.key, required this.taskService});

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  final DateTime _focusDate = DateTime.now();
  DateTime? _selectedDate;
  PayTaskService get _service => widget.taskService;
  CalendarFormat _calendarFormat = CalendarFormat.month;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Не забудь оплатить')),
      body: Column(
        children: [
          const SizedBox(height: 10),
          TableCalendar(
            calendarFormat: _calendarFormat,
            onFormatChanged: (format) {
              setState(() {
                _calendarFormat = format;
              });
            },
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
            child: StreamBuilder<List<PayTask>>(
              stream: _service.watchForDay(_selectedDate ?? _focusDate),
              builder: (context, snapshot) {
                final tasks = snapshot.data ?? [];
                return ListView(
                  children: [
                    for (final t in tasks)
                      ListTile(
                        title: Text(t.name),
                        subtitle: Text('${t.price} ₽'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () async {
                            await _service.remove(t.id);
                          },
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
          SizedBox(height: 20),
          IconButton(
            iconSize: 48,
            icon: const Icon(Icons.add),
            onPressed: () async {
              final saved = await showDialog<bool>(
                context: context,
                builder: (context) =>
                    Dialog(child: CreateNote(taskService: widget.taskService)),
              );
              if (!mounted) return;
              if (saved == true) {}
            },
          ),
        ],
      ),
    );
  }
}
