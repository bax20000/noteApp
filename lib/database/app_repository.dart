import 'package:todo_list_06flu/database/app_database.dart';
import 'package:todo_list_06flu/database/todo.dart';

abstract class AppRepository {
  List<Todo> getTodoList();

  void addTodo(Todo todo);

  void updateTodo(int index, Todo todo);

  void toggleTodo(int index, bool isDone);

  void deleteTodo(int index);
}

class AppRepositoryImpl extends AppRepository {
  final AppDatabase db;

  AppRepositoryImpl({required this.db});

  @override
  List<Todo> getTodoList() => db.getTodoList();

  @override
  void addTodo(Todo todo) {
    db.addTodo(todo);
  }

  @override
  void updateTodo(int index, Todo todo) {
    db.updateTodo(index, todo);
  }

  @override
  void toggleTodo(int index, bool isDone) {
    db.toggleTodo(index, isDone);
  }

  @override
  void deleteTodo(int index) {
    db.deleteTodo(index);
  }
}
