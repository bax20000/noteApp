import 'package:todo_list_06flu/database/app_repository.dart';
import 'package:todo_list_06flu/database/todo.dart';

class AddViewModel {
  final AppRepositoryImpl repo;

  AddViewModel({required this.repo});

  void addTodo(String title) {
    final now = DateTime.now();
    final todo = Todo(
      id: now.millisecondsSinceEpoch,
      title: title,
      createdAt: now.toString(),
      isDone: false,
    );
    repo.addTodo(todo);
  }
}
