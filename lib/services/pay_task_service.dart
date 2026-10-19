import 'package:drift/drift.dart';
import 'package:forgot_pay/services/dbase.dart';

class PayTaskService {
  final AppDatabase _db;
  PayTaskService(this._db);

  Future<int> add({
    required String name,
    String? description,
    String? note,
    required int price,
    required DateTime notification,
    bool isReplay = true,
  }) {
    return _db
        .into(_db.payTasks)
        .insert(
          PayTasksCompanion.insert(
            name: name,
            description: Value(description),
            note: Value(note),
            price: price,
            notification: notification,
            isReplay: Value(isReplay),
          ),
        );
  }

  Future<int> remove(int id) {
    return (_db.delete(_db.payTasks)..where((t) => t.id.equals(id))).go();
  }

  Future<PayTask?> getById(int id) {
    return (_db.select(
      _db.payTasks,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<List<PayTask>> getAll() {
    return (_db.select(
      _db.payTasks,
    )..orderBy([(t) => OrderingTerm.asc(t.notification)])).get();
  }

  Stream<List<PayTask>> watchAll() {
    return (_db.select(
      _db.payTasks,
    )..orderBy([(t) => OrderingTerm.asc(t.notification)])).watch();
  }

  Stream<List<PayTask>> watchForDay(DateTime day) {
    final start = DateTime(day.year, day.month, day.day);
    final end = start.add(const Duration(days: 1));
    return (_db.select(_db.payTasks)
          ..where(
            (t) =>
                t.notification.isBiggerOrEqualValue(start) &
                t.notification.isSmallerThanValue(end),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.notification)]))
        .watch();
  }

  Future<void> update({
    required int id,
    required String name,
    String? description,
    String? note,
    required int price,
    required DateTime notification,
    required bool isReplay,
  }) async {
    await (_db.update(
      _db.payTasks,
    )..where((table) => table.id.equals(id))).write(
      PayTasksCompanion(
        name: Value(name),
        description: Value(description),
        note: Value(note),
        price: Value(price),
        notification: Value(notification),
        isReplay: Value(isReplay),
      ),
    );
  }
}
