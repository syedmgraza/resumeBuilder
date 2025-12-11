import 'package:flutter/material.dart';

ThemeData appTheme= ThemeData(
  colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary:Colors.yellow.shade500,
      onPrimary:Colors.white ,
      secondary: Colors.lightBlueAccent.shade200,
      onSecondary: Colors.lightBlueAccent.shade700,
      error: Colors.red.shade100,
      onError: Colors.red.shade700,
      surface: Colors.grey.shade500,
      onSurface: Colors.grey.shade200),

      textTheme: TextTheme(
        headlineMedium: TextStyle(fontSize: 24,fontWeight: FontWeight.bold,color: Colors.black),
        bodyMedium: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: Colors.black),
        bodySmall: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,color: Colors.black)
      ),

);