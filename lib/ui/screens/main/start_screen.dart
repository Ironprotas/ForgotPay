import 'package:flutter/material.dart';
import 'package:forgot_pay/services/dbase.dart';
import 'package:forgot_pay/services/pay_task_service.dart';
import 'package:forgot_pay/ui/screens/notes/create_note.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:forgot_pay/ui/colors.dart';
import 'package:forgot_pay/ui/screens/view_note.dart';

class StartScreen extends StatefulWidget {
  final PayTaskService taskService;

  const StartScreen({super.key, required this.taskService});

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  DateTime _focusDate = DateTime.now();
  DateTime _selectedDate = DateTime.now();

  CalendarFormat _calendarFormat = CalendarFormat.month;

  PayTaskService get _service => widget.taskService;

  late Stream<List<PayTask>> _tasksStream;

  @override
  void initState() {
    super.initState();
    _tasksStream = _service.watchAll();
  }

  @override
  void didUpdateWidget(covariant StartScreen oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.taskService != widget.taskService) {
      _tasksStream = _service.watchAll();
    }
  }

  List<PayTask> _tasksForDay(List<PayTask> tasks, DateTime day) {
    final selectedDay = DateTime(day.year, day.month, day.day);

    return tasks.where((task) {
      final date = task.notification;
      final startDay = DateTime(date.year, date.month, date.day);

      if (!task.isReplay) {
        return isSameDay(startDay, selectedDay);
      }

      if (selectedDay.isBefore(startDay)) {
        return false;
      }

      final daysInMonth = DateTime(
        selectedDay.year,
        selectedDay.month + 1,
        0,
      ).day;
      final paymentDay = date.day > daysInMonth ? daysInMonth : date.day;

      return selectedDay.day == paymentDay;
    }).toList();
  }

  Future<void> _openNote({PayTask? task}) async {
    await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        child: CreateNote(taskService: _service, task: task),
      ),
    );
  }

  Future<void> _deleteNote(PayTask task) async {
    try {
      await _service.remove(task.id);
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Не удалось удалить заметку.')),
      );
    }
  }

  Future<void> _showNote(PayTask task) async {
    await showDialog<void>(
      context: context,
      builder: (_) => ViewNote(task: task),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Не забудь оплатить')),
      body: SafeArea(
        child: StreamBuilder<List<PayTask>>(
          stream: _tasksStream,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return const Center(child: Text('Не удалось загрузить заметки.'));
            }

            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final tasks = snapshot.data!;
            final selectedTasks = _tasksForDay(tasks, _selectedDate);

            return Column(
              children: [
                const SizedBox(height: 10),

                TableCalendar<PayTask>(
                  firstDay: DateTime.utc(2025, 1, 1),
                  lastDay: DateTime.utc(2050, 1, 1),
                  focusedDay: _focusDate,
                  calendarFormat: _calendarFormat,
                  rowHeight: 40,
                  daysOfWeekHeight: 24,

                  selectedDayPredicate: (day) {
                    return isSameDay(_selectedDate, day);
                  },

                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDate = selectedDay;
                      _focusDate = focusedDay;
                    });
                  },

                  onPageChanged: (focusedDay) {
                    _focusDate = focusedDay;
                  },

                  onFormatChanged: (format) {
                    setState(() {
                      _calendarFormat = format;
                    });
                  },

                  eventLoader: (day) {
                    return _tasksForDay(tasks, day);
                  },

                  calendarStyle: const CalendarStyle(
                    defaultTextStyle: TextStyle(color: AppColors.textPrimary),
                    weekendTextStyle: TextStyle(color: AppColors.primary),
                    outsideTextStyle: TextStyle(color: AppColors.textSecondary),
                    selectedDecoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    selectedTextStyle: TextStyle(
                      color: AppColors.onPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                    todayDecoration: BoxDecoration(
                      color: AppColors.surfaceVariant,
                      shape: BoxShape.circle,
                    ),
                    todayTextStyle: TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                    markersMaxCount: 3,
                    markerDecoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  daysOfWeekStyle: const DaysOfWeekStyle(
                    weekdayStyle: TextStyle(color: AppColors.textSecondary),
                    weekendStyle: TextStyle(color: AppColors.primary),
                  ),
                ),

                const Divider(),

                Expanded(
                  child: selectedTasks.isEmpty
                      ? const Center(child: Text('На этот день заметок нет'))
                      : ListView.builder(
                          itemCount: selectedTasks.length,
                          itemBuilder: (context, index) {
                            final task = selectedTasks[index];

                            return ListTile(
                              title: Text(task.name),
                              subtitle: Text('${task.price} ₽'),
                              onTap: () =>  _showNote(task),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    tooltip: 'Редактировать',
                                    icon: const Icon(Icons.edit),
                                    onPressed: () {
                                      _openNote(task: task);
                                    },
                                  ),
                                  IconButton(
                                    tooltip: 'Удалить',
                                    icon: const Icon(Icons.delete),
                                    onPressed: () {
                                      _deleteNote(task);
                                    },
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),

                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: IconButton(
                    tooltip: 'Создать заметку',
                    iconSize: 48,
                    icon: const Icon(Icons.add),
                    onPressed: () => _openNote(),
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
