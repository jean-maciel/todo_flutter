import 'package:flutter/material.dart';
import 'package:todo_app/models/todo.dart';

class TodoHomepage extends StatefulWidget {
  const TodoHomepage({super.key});

  @override
  State<TodoHomepage> createState() => _TodoHomepageState();
}

class _TodoHomepageState extends State<TodoHomepage> {
  final _controller = TextEditingController();
  final List<Todo> _items = [];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _addItem() {
    final text = _controller.text.trim();
    if (text.isEmpty) return; // validação simples
    setState(() {
      _items.add(
        Todo(id: DateTime.now().millisecondsSinceEpoch.toString(), title: text),
      );
      _controller.clear();
    });
  }

  void _toggleDone(Todo todo, bool? value) {
    setState(() => todo.done = value ?? false);
  }

  void _removeItem(String id) {
    setState(() => _items.removeWhere((t) => t.id == id));
  }

  @override
  Widget build(BuildContext context) {
    // Ordena: pendentes primeiro, concluídas depois
    final pending = _items.where((t) => !t.done).toList();
    final done = _items.where((t) => t.done).toList();
    final ordered = [...pending, ...done];

    return Scaffold(
      appBar: AppBar(title: Text('To-Do')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    onSubmitted: (_) => _addItem(),
                    decoration: const InputDecoration(
                      labelText: 'Nova tarefa',
                      hintText: 'Ex.: Estudar widgets',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                FilledButton.icon(
                  onPressed: _addItem,
                  icon: const Icon(Icons.add),
                  label: const Text('Adicionar'),
                ),
              ],
            ),
          ),
          const Divider(height: 1, thickness: 1),
          Expanded(
            child:
                ordered.isEmpty
                    ? const _EmptyState()
                    : ListView.separated(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemCount: ordered.length,
                      separatorBuilder:
                          (_, __) => const Divider(height: 1, thickness: 1),
                      itemBuilder: (context, index) {
                        final todo = ordered[index];
                        return Dismissible(
                          key: ValueKey(todo.id),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: const Icon(Icons.delete),
                          ),
                          onDismissed: (_) => _removeItem(todo.id),
                          child: CheckboxListTile(
                            title: Text(todo.title),
                            value: todo.done,
                            onChanged: (v) => _toggleDone(todo, v),
                            controlAffinity: ListTileControlAffinity.leading,
                            secondary: IconButton(
                              tooltip: 'Remover',
                              icon: const Icon(Icons.close),
                              onPressed: () => _removeItem(todo.id),
                            ),
                          ),
                        );
                      },
                    ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addItem,
        tooltip: 'Adicionar Tarefa',
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.checklist, size: 56),
            const SizedBox(height: 12),
            Text(
              'Sem tarefas por enquanto',
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              'Adicione uma tarefa usando o campo acima ou o botão flutuante.',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
