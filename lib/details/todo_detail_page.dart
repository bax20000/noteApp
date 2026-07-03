import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_list_06flu/database/app_database.dart';
import 'package:todo_list_06flu/database/app_repository.dart';
import 'package:todo_list_06flu/database/todo.dart';
import 'package:todo_list_06flu/details/detail_state.dart';
import 'package:todo_list_06flu/details/details_cubit.dart';
import 'package:todo_list_06flu/details/details_view_model.dart';

class TodoDetailPage extends StatefulWidget {
  final AppDatabase database;
  final int index;
  final Todo todo;

  const TodoDetailPage({
    super.key,
    required this.database,
    required this.index,
    required this.todo,
  });

  @override
  State<StatefulWidget> createState() => _TodoDetailPageState();
}

class _TodoDetailPageState extends State<TodoDetailPage> {
  late final TextEditingController _titleController;
  late final DetailsCubit _cubit;
  late final DetailsViewModel _vm;
  late bool _isDone;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.todo.title);
    _cubit = DetailsCubit();
    _vm = DetailsViewModel(repo: AppRepositoryImpl(db: widget.database));
    _isDone = widget.todo.isDone;
    _titleController.addListener(_checkChanges);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: Scaffold(
        appBar: AppBar(title: const Text("Детали задачи")),
        body: BlocBuilder<DetailsCubit, DetailState>(
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _titleController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Название задачи",
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Checkbox(
                        value: _isDone,
                        onChanged: (value) {
                          setState(() {
                            _isDone = value ?? false;
                          });
                          _checkChanges();
                        },
                      ),
                      Text(_isDone ? "Выполнено" : "Еще нужно сделать"),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text("Создано: ${widget.todo.createdAt}"),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: state.isEdited ? _saveTodo : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: state.isEdited
                            ? Colors.blue
                            : Colors.grey,
                        disabledBackgroundColor: Colors.grey,
                        foregroundColor: Colors.white,
                        disabledForegroundColor: Colors.white,
                      ),
                      child: const Text("Сохранить изменения"),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _deleteTodo,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text("Удалить"),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void _checkChanges() {
    final isEdited =
        _titleController.text != widget.todo.title ||
        _isDone != widget.todo.isDone;
    _cubit.changeIsEdited(isEdited);
  }

  Future<void> _saveTodo() async {
    final editedTodo = Todo(
      id: widget.todo.id,
      title: _titleController.text,
      createdAt: widget.todo.createdAt,
      isDone: _isDone,
    );

    _vm.updateTodo(widget.index, editedTodo);
    _cubit.changeIsEdited(false);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Изменения сохранены")));
    await Future.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  Future<void> _deleteTodo() async {
    _vm.deleteTodo(widget.index);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Задача удалена")));
    await Future.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  void dispose() {
    _titleController.removeListener(_checkChanges);
    _titleController.dispose();
    _cubit.close();
    super.dispose();
  }
}
