import 'package:flutter/material.dart';

void main() {
  runApp(const HabitTrackerApp());
}

class HabitTrackerApp extends StatelessWidget {
  const HabitTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'تتبع العادات',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const HabitTrackerHomeScreen(),
    );
  }
}

class HabitTrackerHomeScreen extends StatefulWidget {
  const HabitTrackerHomeScreen({super.key});

  @override
  State<HabitTrackerHomeScreen> createState() => _HabitTrackerHomeScreenState();
}

class _HabitTrackerHomeScreenState extends State<HabitTrackerHomeScreen> {
  // قائمة تجريبية للعادات
  final List<Map<String, dynamic>> _habits = [
    {'name': 'قراءة القرآن', 'completed': false},
    {'name': 'الرياضة الصباحية', 'completed': true},
    {'name': 'شرب الماء بانتظام', 'completed': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تطبيق تتبع العادات 🚀'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: _habits.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            child: ListTile(
              title: Text(
                _habits[index]['name'],
                style: TextStyle(
                  decoration: _habits[index]['completed']
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                ),
              ),
              trailing: Checkbox(
                value: _habits[index]['completed'],
                onChanged: (bool? value) {
                  setState(() {
                    _habits[index]['completed'] = value!;
                  });
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
