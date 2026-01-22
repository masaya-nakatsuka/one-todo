import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/todo/data/hive_todo_repository.dart';
import '../../features/todo/data/todo_repository.dart';

final todoRepositoryProvider = Provider<TodoRepository>((ref) {
  return HiveTodoRepository();
});
