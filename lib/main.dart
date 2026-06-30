import 'package:flutter/material.dart';
import 'package:xo_c19/board_screen.dart';
import 'package:xo_c19/board_screen.dart';
import 'package:xo_c19/home_screen.dart';

void main() {
  print("Test git");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      routes: {
        HomeScreen.routeName:(_)=>HomeScreen(),
        BoardScreen.routeName:(_)=>BoardScreen(),
      },
      initialRoute: HomeScreen.routeName,
    );
  }
}

