
import 'package:flutter/material.dart';

const colorList = [
  Colors.red,
  Colors.blue,
  Colors.green,
  Colors.yellow,
  Colors.orange,
  Colors.purple,
  Colors.pink,
  Colors.brown,
  Colors.grey,
  Colors.black,
  Colors.white,
];
class AppTheme {
  final int selectedColor;
  
  AppTheme({ 
    this.selectedColor = 0}): assert(selectedColor >= 0, 'selectedColor must be greater than or equal to 0'),
    assert(selectedColor < colorList.length, 'selected color meest be less or eqals than ${colorList.length}');
  ThemeData getTheme() => ThemeData(
   useMaterial3: true,
   colorSchemeSeed: colorList[selectedColor],
    appBarTheme: AppBarTheme(
     centerTitle: true,
    ),

  );
}
