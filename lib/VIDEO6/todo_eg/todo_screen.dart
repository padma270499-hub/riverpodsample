import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:novstart/VIDEO6/todo_eg/todo_provider_controller.dart';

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

  Widget build(BuildContext context) {
    final todos = ref.watch(TodoListProvider);
    final Notifier = ref.read(TodoListProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Riverpod Todo List')),
      body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                      child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(labelText: 'New Task'),
                  )),
                  IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: () {
                      final text = _controller.text.trim();
                      if (text.isNotEmpty) {
                        Notifier.add(text);
                        _controller.clear();
                      }
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                  child: ListView.builder(
                      itemCount: todos.length,
                      itemBuilder: (_, i) {
                        final todo = todos[i];
                        return ListTile(
                          leading: Checkbox(
                            value: todo.completed,
                            onChanged: (_) => Notifier.toggle(todo.id),
                          ),
                          trailing: IconButton(
                              onPressed: () {
                                Notifier.remove(todo.id);
                              },
                              icon: Icon(Icons.delete_forever_rounded)),
                          title: Text(
                            "${todo.title}  ${todo.id} ${todo.completed}",
                            style: TextStyle(
                              decoration: todo.completed
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                            ),
                          ),
                        );
                      }))
            ],
          )),
    );
  }
}
