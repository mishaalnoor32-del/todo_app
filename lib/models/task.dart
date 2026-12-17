

import 'package:hive/hive.dart';

part 'task.g.dart'; // The generated adapter file lives here

@HiveType(typeId: 0) // typeId must be unique across ALL your Hive models
class Task extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  String description;

  @HiveField(2)
  bool isCompleted;

  @HiveField(3)
  DateTime createdAt;

  /// Optional date/time to send a local notification reminding the user
  /// about this task. Null means "no reminder set". Nullable fields work
  /// fine with Hive/TypeAdapters — no special handling needed.
  @HiveField(4)
  DateTime? reminderTime;

  Task({
    required this.title,
    this.description = '',
    this.isCompleted = false,
    DateTime? createdAt,
    this.reminderTime,
  }) : createdAt = createdAt ?? DateTime.now();
}
// end with a smile 