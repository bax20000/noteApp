import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

import 'package:todo_list_06flu/main.dart';

void main() {
  testWidgets('Todo app opens home page', (WidgetTester tester) async {
    final tempDir = await Directory.systemTemp.createTemp('todo_test_');
    Hive.init(tempDir.path);
    await Hive.openBox('todoBox');

    await tester.pumpWidget(
      const MyApp(isDarkTheme: false, isOnboardingViewed: true),
    );

    expect(find.text('Мои задачи'), findsOneWidget);
    expect(find.text('Пока нет задач'), findsOneWidget);

    await Hive.close();
    await tempDir.delete(recursive: true);
  });
}
