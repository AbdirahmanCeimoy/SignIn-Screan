import 'package:flutter/material.dart';
import 'welcome_screen.dart';
import 'sign_in_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login UI Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.pink,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto',
      ),
      initialRoute: '/', 
      routes: {'/': (_) => WelcomeScreen(), '/signin': (_) => SignInScreen()},
    );
  }
}

SignInScreen() {}
