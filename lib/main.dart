import 'package:flutter/material.dart';
import 'package:homework_university/pages/profile_list_page.dart';
import 'package:homework_university/pages/splash_page.dart';

void main(){ 
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(useMaterial3: true),
  darkTheme: ThemeData.dark(useMaterial3: true),
  themeMode: ThemeMode.dark,  
      home: SplashPage(),
    );
  }
}