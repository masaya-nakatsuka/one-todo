import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../application/todo_notifier.dart';

class TodoScreen extends ConsumerStatefulWidget {
  const TodoScreen({super.key});

  @override
  ConsumerState<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends ConsumerState<TodoScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _controller.text;
    ref.read(todoProvider.notifier).addTodo(text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final todos = ref.watch(todoProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('TODO')),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => FocusScope.of(context).unfocus(),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: const InputDecoration(hintText: 'やることを入力'),
                      onSubmitted: (_) => _submit(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(onPressed: _submit, child: const Text('追加')),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: todos.isEmpty
                    ? const Center(child: Text('まだTODOはありません'))
                    : ReorderableListView.builder(
                        buildDefaultDragHandles: false,
                        itemCount: todos.length,
                        onReorder: (oldIndex, newIndex) => ref
                            .read(todoProvider.notifier)
                            .reorder(oldIndex, newIndex),
                        itemBuilder: (context, index) {
                          final todo = todos[index];
                          return ListTile(
                            key: ValueKey(todo.id),
                            leading: Checkbox(
                              value: todo.isDone,
                              onChanged: (_) => ref
                                  .read(todoProvider.notifier)
                                  .toggleTodo(todo.id),
                            ),
                            title: Text(
                              todo.title,
                              style: TextStyle(
                                decoration: todo.isDone
                                    ? TextDecoration.lineThrough
                                    : null,
                              ),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.delete_outline),
                                  tooltip: '削除',
                                  onPressed: () => ref
                                      .read(todoProvider.notifier)
                                      .deleteTodo(todo.id),
                                ),
                                ReorderableDragStartListener(
                                  index: index,
                                  child: const Icon(Icons.drag_handle),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
