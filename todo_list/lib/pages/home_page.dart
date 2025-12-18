import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../service/todo_service.dart';
import '../widgets/todo_item.dart';

enum FilterType { all, done, notDone }

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TodoService service = TodoService();
  List<Todo> todos = [];
  FilterType filter = FilterType.all;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    todos = await service.loadTodos();
    setState(() {});
  }

  Future<void> saveData() async {
    await service.saveTodos(todos);
  }

  void addTodo() {
    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Tambah Todo"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: "Judul todo"),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Batal")),
          ElevatedButton(
            child: const Text("Tambah"),
            onPressed: () {
              if (controller.text.isNotEmpty) {
                setState(() {
                  todos.add(Todo(title: controller.text));
                });
                saveData();
              }
              Navigator.pop(ctx);
            },
          )
        ],
      ),
    );
  }

  void editTodo (int index) {
    TextEditingController controller =
        TextEditingController(text: todos[index].title);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Edit Todo"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: "Edit judul"),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Batal")),
          ElevatedButton(
            child: const Text("Simpan"),
            onPressed: () {
              setState(() {
                todos[index].title = controller.text;
              });
              saveData();
              Navigator.pop(ctx);
            },
          )
        ],
      ),
    );
  }

  List<Todo> getFiltered() {
    switch (filter) {
      case FilterType.done:
        return todos.where((t) => t.isDone).toList();
      case FilterType.notDone:
        return todos.where((t) => !t.isDone).toList();
      default:
        return todos;
    }
  }

  @override
  Widget build(BuildContext context) {
    List<Todo> filtered = getFiltered();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Todo List"),
        actions: [
          PopupMenuButton<FilterType>(
            onSelected: (value) => setState(() => filter = value),
            itemBuilder: (_) => const [
              PopupMenuItem(value: FilterType.all, child: Text("Semua")),
              PopupMenuItem(value: FilterType.done, child: Text("Selesai")),
              PopupMenuItem(value: FilterType.notDone, child: Text("Belum Selesai")),
            ],
          )
        ],
      ),
      body: filtered.isEmpty
          ? const Center(child: Text("Belum ada Todo"))
          : ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, i) {
                int index = todos.indexOf(filtered[i]);
                return TodoItem(
                  todo: filtered[i],
                  onToggle: () {
                    setState(() {
                      todos[index].isDone = !todos[index].isDone;
                    });
                    saveData();
                  },
                  onEdit: () => editTodo(index),
                  onDelete: () {
                    setState(() => todos.removeAt(index));
                    saveData();
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: addTodo,
      ),
    );
  }
}
