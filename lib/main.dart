import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:smart_note_app/screens/home_screen.dart';

void main (){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Smart Note App",
      theme: ThemeData(
        visualDensity: VisualDensity.adaptivePlatformDensity,
        appBarTheme: AppBarTheme(color: Colors.white),
      ),
      home: HomeScreen(),
    );
  }
}
