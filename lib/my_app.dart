import 'package:flutter/material.dart';
import 'package:start_up/home_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
      theme: ThemeData.light().copyWith(
        appBarTheme: AppBarThemeData(backgroundColor: Colors.blue, foregroundColor: Colors.white),
      ),
      darkTheme: ThemeData.dark().copyWith(
        appBarTheme: AppBarThemeData(backgroundColor: Colors.purple),
      ),
      themeMode: ThemeMode.light,
    );
  }
}
