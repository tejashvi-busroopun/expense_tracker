import 'package:flutter/material.dart';
import 'package:expense_tracker/widgets/expenses.dart';

var kColorScheme = ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 0, 13, 58));
var kDarkColorScheme = ColorScheme.fromSeed(brightness: Brightness.dark,seedColor:Color.fromARGB(255, 0, 13, 34));
void main(){
  runApp(
    MaterialApp(
      darkTheme: ThemeData.dark().copyWith(  brightness: Brightness.dark,
      useMaterial3: true,
      colorScheme: kDarkColorScheme,
       cardTheme: CardThemeData().copyWith(
        color: kDarkColorScheme.secondaryContainer,
        margin: EdgeInsets.all(5)
      ),
       elevatedButtonTheme: ElevatedButtonThemeData(style: ElevatedButton.styleFrom(
        backgroundColor: kDarkColorScheme.primaryContainer,
      ),),
      textTheme: ThemeData().textTheme.copyWith(
        titleLarge: TextStyle(fontWeight: FontWeight.bold, color: kDarkColorScheme.onSecondaryContainer,fontSize: 16),
        
      ),
       appBarTheme:  AppBarTheme().copyWith(
        backgroundColor: kDarkColorScheme.onPrimaryContainer,
        foregroundColor: kDarkColorScheme.onPrimary
      ),
      ),

      theme: ThemeData().copyWith(
      useMaterial3: true,
      colorScheme: kColorScheme,
      appBarTheme:  AppBarTheme().copyWith(
        backgroundColor: kColorScheme.onPrimaryContainer,
        foregroundColor: kColorScheme.onPrimary
      ),
        
      cardTheme: CardThemeData().copyWith(
        color: kColorScheme.secondaryContainer,
        margin: EdgeInsets.symmetric(horizontal: 13, vertical: 5)

      ),
      elevatedButtonTheme: ElevatedButtonThemeData(style: ElevatedButton.styleFrom(
        backgroundColor: kColorScheme.primaryContainer,
      ),),
      textTheme: ThemeData().textTheme.copyWith(
        titleLarge: TextStyle(fontWeight: FontWeight.bold, color: kColorScheme.onSecondaryContainer,fontSize: 16)
      )

      ),
      themeMode: ThemeMode.dark,
      home: Expenses()
    ),
  );
}
