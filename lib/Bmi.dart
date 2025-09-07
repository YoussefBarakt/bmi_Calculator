import 'package:flutter/material.dart';
import 'package:second_project/screens/first_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xff1C2135),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF24263B),
          centerTitle: true,
          titleTextStyle:TextStyle(
            fontSize: 25,
            color: Colors.white,
            fontWeight: FontWeight.w600
          ) ,
        )
      ),
      home: FirstScreen(),
    );
  }
}

