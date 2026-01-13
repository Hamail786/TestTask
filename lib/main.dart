import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:testtask/core/theme/theme.dart';
import 'package:testtask/features/presentation/views/navbar/navbar_view.dart';
import 'package:testtask/features/presentation/views/task/task_view.dart';
import 'injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Test Task App',
      theme: appTheme,
      home: const CustomNavbar(),
      debugShowCheckedModeBanner: false,
    );
  }
}