import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo_list_06flu/home/home_page.dart';
import 'package:todo_list_06flu/onboarding/onboarding_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferences = await SharedPreferences.getInstance();
  final isDarkTheme = preferences.getBool('isDarkTheme') ?? false;
  final isOnboardingViewed = preferences.getBool('isOnboardingViewed') ?? false;
  print("темная тема: $isDarkTheme");

  //не запускать приложение без не подгруженных данных
  await Hive.initFlutter();
  await Hive.openBox('todoBox');

  runApp(
    MyApp(isDarkTheme: isDarkTheme, isOnboardingViewed: isOnboardingViewed),
  );
}

class MyApp extends StatefulWidget {
  final bool isDarkTheme;
  final bool isOnboardingViewed;

  const MyApp({
    super.key,
    required this.isDarkTheme,
    required this.isOnboardingViewed,
  });

  @override
  State<StatefulWidget> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late bool _isDarkTheme;
  late bool _isOnboardingViewed;

  // This widget is the root of your application.
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _isDarkTheme = widget.isDarkTheme;
    _isOnboardingViewed = widget.isOnboardingViewed;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: _isDarkTheme ? ThemeMode.dark : ThemeMode.light,
      home: _isOnboardingViewed
          ? MyHomePage(
              title: 'Flutter Demo Home Page',
              isDarkTheme: _isDarkTheme,
              onThemeChanged: changeTheme,
            )
          : OnboardingPage(onFinished: finishOnboarding),
    );
  }

  void changeTheme(bool value) {
    setState(() {
      _isDarkTheme = value;
    });
  }

  void finishOnboarding() {
    setState(() {
      _isOnboardingViewed = true;
    });
  }
}
