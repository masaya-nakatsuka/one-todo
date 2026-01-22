import '../domain/todo.dart';

abstract interface class TodoRepository {
  List<Todo> getTodos();
  List<Todo> addTodo(String title);
  List<Todo> toggleTodo(String id);
  List<Todo> deleteTodo(String id);
  List<Todo> reorder(int oldIndex, int newIndex);
}
