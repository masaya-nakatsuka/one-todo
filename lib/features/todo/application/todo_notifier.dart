import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/di/providers.dart';
import '../domain/todo.dart';

class TodoNotifier extends Notifier<List<Todo>> {
  @override
  List<Todo> build() {
    return ref.read(todoRepositoryProvider).getTodos();
  }

  void addTodo(String title) {
    final repo = ref.read(todoRepositoryProvider);
    state = repo.addTodo(title);
  }

  void toggleTodo(String id) {
    final repo = ref.read(todoRepositoryProvider);
    state = repo.toggleTodo(id);
  }

  void deleteTodo(String id) {
    final repo = ref.read(todoRepositoryProvider);
    state = repo.deleteTodo(id);
  }

  void reorder(int oldIndex, int newIndex) {
    final repo = ref.read(todoRepositoryProvider);
    state = repo.reorder(oldIndex, newIndex);
  }
}

final todoProvider = NotifierProvider<TodoNotifier, List<Todo>>(
  TodoNotifier.new,
);
