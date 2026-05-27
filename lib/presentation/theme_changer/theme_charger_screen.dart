import 'package:flutter/material.dart';
import 'package:hello_app/config/theme/app_theme.dart';

class ThemeChargerScreen extends StatelessWidget {
  static const String name = 'Theme-charged';

  const ThemeChargerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Theme Charger'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.light_mode_outlined),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.dark_mode_outlined),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: colorList.length,
        itemBuilder: (context, index) {
          final color = colorList[index];
          return RadioListTile(
            title: Text('color', style: TextStyle(color: color),),
            subtitle: Text('valor'),
            activeColor: Colors.blue,
            value: index,
            onChanged: (value) {}
            ,

          );

        }
          
        ),
      
    
  );}
}