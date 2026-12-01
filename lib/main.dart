import 'package:flutter/material.dart';
import 'page1.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Number Detective',
      theme: ThemeData(
        appBarTheme: AppBarThemeData(
          centerTitle: true,
            backgroundColor: Colors.blue.shade900,
          foregroundColor: Colors.white
        )
      ),
      home: const Page1(),
    );
  }
}
