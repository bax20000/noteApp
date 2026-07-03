import 'package:todo_list_06flu/database/app_repository.dart';
import 'package:todo_list_06flu/database/todo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_list_06flu/home/home_state.dart';

class HomeViewModel extends Cubit<HomeState> {
  final AppRepositoryImpl repo;
  List<Todo> todoList = [];

  HomeViewModel({required this.repo}) : super(HomeState());

  void getTodoList() {
    todoList = repo.getTodoList();

    if (todoList.isEmpty) {
      emit(state.copyWith(status: .empty));
    } else {
      emit(state.copyWith(status: .success));
    }
  }

  void toggleTodo(int index, bool isDone) {
    repo.toggleTodo(index, isDone);
    getTodoList();
  }

  void deleteTodo(int index) {
    repo.deleteTodo(index);
    getTodoList();
  }
}
