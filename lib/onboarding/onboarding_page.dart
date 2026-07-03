import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingPage extends StatefulWidget {
  final VoidCallback onFinished;

  const OnboardingPage({super.key, required this.onFinished});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  @override
  void initState() {
    super.initState();
    _saveOnboardingViewed();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              const Icon(Icons.check_circle, size: 72, color: Colors.blue),
              const SizedBox(height: 24),
              Text(
                "Добро пожаловать",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 12),
              const Text(
                "Создавай задачи, отмечай выполненные и редактируй детали в одном месте.",
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: widget.onFinished,
                  child: const Text("Начать"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _saveOnboardingViewed() async {
    final preferences = await SharedPreferences.getInstance();
    preferences.setBool('isOnboardingViewed', true);
  }
}
