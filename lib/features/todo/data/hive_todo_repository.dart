import 'package:hive_flutter/hive_flutter.dart';
import '../domain/todo.dart';
import 'todo_repository.dart';

class HiveTodoRepository implements TodoRepository {
  static const todoBoxName = 'todos_box';

  Box<Map> get _box => Hive.box<Map>(todoBoxName);

  @override
  List<Todo> getTodos() {
    final todos = _box.values.map((value) => Todo.fromMap(value)).toList();
    todos.sort((a, b) => a.position.compareTo(b.position));
    return todos;
  }

  @override
  List<Todo> addTodo(String title) {
    if (title.trim().isEmpty) {
      return getTodos();
    }
    final todo = Todo(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.trim(),
      isDone: false,
      position: _box.length,
    );
    _box.put(todo.id, todo.toMap());
    return getTodos();
  }

  @override
  List<Todo> toggleTodo(String id) {
    final existing = _box.get(id);
    if (existing == null) {
      return getTodos();
    }
    final todo = Todo.fromMap(existing);
    _box.put(id, todo.copyWith(isDone: !todo.isDone).toMap());
    return getTodos();
  }

  @override
  List<Todo> deleteTodo(String id) {
    _box.delete(id);
    final todos = getTodos();
    return _persistOrdered(todos);
  }

  @override
  List<Todo> reorder(int oldIndex, int newIndex) {
    final todos = getTodos();
    if (oldIndex < 0 ||
        oldIndex >= todos.length ||
        newIndex < 0 ||
        newIndex > todos.length) {
      return todos;
    }
    var targetIndex = newIndex;
    if (oldIndex < newIndex) {
      targetIndex -= 1;
    }
    final moved = todos.removeAt(oldIndex);
    todos.insert(targetIndex, moved);
    return _persistOrdered(todos);
  }

  List<Todo> _persistOrdered(List<Todo> todos) {
    final updated = <Todo>[];
    for (var i = 0; i < todos.length; i++) {
      final todo = todos[i].copyWith(position: i);
      _box.put(todo.id, todo.toMap());
      updated.add(todo);
    }
    return updated;
  }
}
