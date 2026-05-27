import 'package:app_transaccional/features/auth/presentation/pages/sign_in_page.dart';
import 'package:app_transaccional/features/users/students/presentation/pages/students_page.dart';
import 'package:app_transaccional/features/users/users/presentation/pages/user_register.dart';
import 'package:app_transaccional/shared/theme/theme.dart';
import 'package:app_transaccional/shared/theme/util.dart';
import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = createTextTheme(context, "Poppins", "Poppins");
    MaterialTheme theme = MaterialTheme(textTheme);

    return MaterialApp(
      title: 'Flutter Demo',
      theme: theme.light(),
      darkTheme: theme.dark(),
      themeMode: ThemeMode.system,
      home: const StudentsPage(),
    );
  }
}