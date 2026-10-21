import 'dart:math';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  final _plugin = FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  static const _details = NotificationDetails(
    android: AndroidNotificationDetails(
      'payment_reminders',
      'Напоминания об оплате',
      channelDescription: 'Предстоящие платежи',
      importance: Importance.high,
      priority: Priority.high,
    ),
  );

  Future<void> init() async {
    if (_initialized) return;

    tz_data.initializeTimeZones();

    final timezone = await FlutterTimezone.getLocalTimezone();
    final identifier = timezone.identifier;

    final location = identifier == 'GMT' || identifier == 'UTC'
        ? tz.UTC
        : tz.getLocation(identifier);

    tz.setLocalLocation(location);

    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      ),
    );

    _initialized = true;
  }

  Future<bool> requestPermission() async {
    await init();

    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    return await android?.requestNotificationsPermission() ?? false;
  }

  Future<void> scheduleForTask({
    required int taskId,
    required String title,
    required int price,
    required DateTime date,
    required bool isReplay,
    int hour = 9,
    int minute = 0,
  }) async {
    await init();

    if (taskId < 0 || taskId > 21474835) {
      throw ArgumentError('Слишком большой или отрицательный taskId');
    }

    if (hour < 0 || hour > 23 || minute < 0 || minute > 59) {
      throw ArgumentError('Некорректное время');
    }
    await cancelForTask(taskId);

    final now = tz.TZDateTime.now(tz.local);
    final startMonth = DateTime(date.year, date.month);
    final currentMonth = DateTime(now.year, now.month);

    final firstMonth = isReplay && startMonth.isBefore(currentMonth)
        ? currentMonth
        : startMonth;

    final count = isReplay ? 12 : 1;

    for (var index = 0; index < count; index++) {
      final month = DateTime(firstMonth.year, firstMonth.month + index);

      final daysInMonth = DateTime(month.year, month.month + 1, 0).day;

      final day = min(date.day, daysInMonth);

      final paymentDate = tz.TZDateTime(
        tz.local,
        month.year,
        month.month,
        day,
        hour,
        minute,
      );
      final dayBefore = tz.TZDateTime(
        tz.local,
        paymentDate.year,
        paymentDate.month,
        paymentDate.day - 1,
        hour,
        minute,
      );

      await _schedule(
        id: _notificationId(taskId, index, false),
        title: 'Оплата завтра',
        body: '$title — $price ₽',
        when: dayBefore,
        now: now,
        taskId: taskId,
      );

      await _schedule(
        id: _notificationId(taskId, index, true),
        title: 'Оплата сегодня',
        body: '$title — $price ₽',
        when: paymentDate,
        now: now,
        taskId: taskId,
      );
    }
  }

  Future<void> _schedule({
    required int id,
    required String title,
    required String body,
    required tz.TZDateTime when,
    required tz.TZDateTime now,
    required int taskId,
  }) async {
    if (!when.isAfter(now)) return;

    await _plugin.zonedSchedule(
      id: id,
      title: title,
      body: body,
      scheduledDate: when,
      notificationDetails: _details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      payload: 'pay_task:$taskId',
    );
  }

  Future<void> cancelForTask(int taskId) async {
    await init();

    for (var index = 0; index < 12; index++) {
      await _plugin.cancel(id: _notificationId(taskId, index, false));

      await _plugin.cancel(id: _notificationId(taskId, index, true));
    }
  }

  int _notificationId(int taskId, int monthIndex, bool paymentDay) {
    return taskId * 100 + monthIndex * 2 + (paymentDay ? 1 : 0);
  }
}
