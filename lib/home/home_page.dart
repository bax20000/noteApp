import 'package:flutter/material.dart';
import 'package:todo_list_06flu/add/add_page.dart';
import 'package:todo_list_06flu/database/app_database.dart';
import 'package:todo_list_06flu/database/app_repository.dart';

import 'package:todo_list_06flu/database/todo.dart';
import 'package:todo_list_06flu/details/todo_detail_page.dart';
import 'package:todo_list_06flu/home/home_state.dart';
import 'package:todo_list_06flu/home/home_view_model.dart';
import 'package:todo_list_06flu/home/todo_tile.dart';
import 'package:todo_list_06flu/settings/settings_page.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class MyHomePage extends StatefulWidget {
  final bool isDarkTheme;
  final Function(bool) onThemeChanged;
  const MyHomePage({
    super.key,
    required this.title,
    required this.isDarkTheme,
    required this.onThemeChanged,
  });

  final String title;

  //выделить память для экрана
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late final HomeViewModel vm;
  late final AppDatabase db;

  //инициализация в памяти(создается в памяти)
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print("Home page - initState");
    //Подгружать данные
    //Начинать таймеры, анимации и т.д
    //Давать значения тем переменным еще нет значения

    //объект1
    db = AppDatabase();
    final repo = AppRepositoryImpl(db: db);
    vm = HomeViewModel(repo: repo);
    vm.getTodoList();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: vm,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Мои задачи"),
          actions: [
            IconButton(
              onPressed: _navigateToSettingsPage,
              icon: Icon(Icons.settings),
            ),
          ],
        ),

        body: BlocBuilder<HomeViewModel, HomeState>(
          builder: (context, state) {
            if (state.status == .empty) {
              return const Center(child: Text('Пока нет задач'));
            } else if (state.status == .success) {
              return ListView.builder(
                itemCount: vm.todoList.length,
                itemBuilder: (context, index) {
                  final todo = vm.todoList[index];
                  return Dismissible(
                    key: ValueKey('${todo.id}-$index'),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      alignment: Alignment.centerRight,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.delete, color: Colors.white),
                    ),
                    onDismissed: (_) => _deleteTodo(index),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      child: GestureDetector(
                        onTap: () => _navigateToDetailsPage(index, todo),
                        child: TodoTile(
                          title: todo.title,
                          date: todo.createdAt,
                          isDone: todo.isDone,
                          onChanged: (value) {
                            vm.toggleTodo(index, value ?? false);
                          },
                        ),
                      ),
                    ),
                  );
                },
              );
            } else {
              return const Center(child: Text('Error bro'));
            }
          },
        ),

        floatingActionButton: FloatingActionButton(
          onPressed: _navigateToAddPage,
          tooltip: 'Increment',
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  // @override
  // Widget build(BuildContext context) {

  //   return BlocProvider(
  //     create: (_) => HomeCubit(),
  //     child: Builder(
  //       builder: (context) {
  //          return Scaffold(
  //           appBar: AppBar(
  //             backgroundColor: Theme.of(context).colorScheme.inversePrimary,
  //             title: Text(widget.title),
  //           ),
  //           body: Center(
  //             child: Column(
  //               mainAxisAlignment: MainAxisAlignment.center,
  //               children: [
  //                 BlocBuilder<HomeCubit, HomeState>(
  //                   builder: (context, state) {
  //                     return  Text(
  //                       state.number.toString(),
  //                       style: const TextStyle(fontSize: 30),

  //                 );
  //                   },
  //                 ),

  //                 const SizedBox(height: 20),

  //                 ElevatedButton(
  //                   onPressed: () {
  //                     context.read<HomeCubit>().increment();
  //                   },
  //                   child: const Text("+"),
  //                 ),

  //                 ElevatedButton(
  //                   onPressed: () {
  //                    context.read<HomeCubit>().decrement();
  //                                        },
  //                   child: const Text("-"),
  //                 ),
  //               ],
  //             ),
  //           ),
  //   );

  //       }
  //      ),
  //   );

  void _navigateToAddPage() async {
    final result = await Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => AddPage(database: db)));
    if (result != null) {
      setState(() {
        vm.getTodoList();
      });
    }
  }

  void _navigateToSettingsPage() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SettingsPage(
          isDarkTheme: widget.isDarkTheme,
          onThemeChanged: widget.onThemeChanged,
        ),
      ),
    );
  }

  void _navigateToDetailsPage(int index, Todo todo) async {
    final result = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TodoDetailPage(database: db, index: index, todo: todo),
      ),
    );

    if (result != null) {
      vm.getTodoList();
    }
  }

  void _deleteTodo(int index) {
    vm.deleteTodo(index);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Задача удалена")));
  }

  @override
  void deactivate() {
    // TODO: implement deactivate
    super.deactivate();
  }

  //уничтожает виджет с памяти
  @override
  void dispose() {
    // TODO: implement dispose
    vm.close();
    super.dispose();
    print("Home page - dispose");
    //останавливать таймеры, либо анимации
    //stream - подписки
  }
}
