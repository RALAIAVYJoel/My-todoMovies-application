import 'package:flutter/material.dart';
import 'views/home_page.dart';
//import 'routage/home_page.dart';
void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
        ),

        useMaterial3: true,

        appBarTheme: AppBarTheme(
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),

        scaffoldBackgroundColor: Colors.white,
      ),

      home: HomePage(),
    ),
  );
}
