import 'package:flutter/material.dart';
import 'package:contador/screens/imports.dart';

// This proyect was created by: Alew VR

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: "home",
      //theme: ThemeData.dark(),
      /*theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red,
        ),
      ),*/
      routes: {
        "home": (context) => HomeScreen(),
        "counter": (context) => CounterScreen(),
        "listview": (context) => ListViewScreen(),
        "avatar": (context) => const AvatarScreen(),
      },
    );
  }
}