import 'package:drift/drift.dart';
import 'package:drift/native.dart';

@DataClassName("PayTask")
class PayTasks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
  TextColumn get note => text().nullable()();
  IntColumn get price => integer()();
  DateTimeColumn get notification => dateTime()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
