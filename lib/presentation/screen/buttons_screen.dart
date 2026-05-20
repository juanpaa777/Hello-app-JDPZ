import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ButtonsScreen extends StatelessWidget {
  static const String name = 'buttons-screen';
  
  const ButtonsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final colors = Theme.of(context).colorScheme;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buttons'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        label: const Text('Volver'),
        onPressed: ()=> context.pop(),
        icon: const Icon(Icons.arrow_back_ios_new_rounded),
      ),
      body: _ButtonView()
    );
  }
}

class _ButtonView extends StatelessWidget {
  const _ButtonView();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 150),
        child: Wrap(
          spacing: 10,
          alignment: WrapAlignment.center,
          children: [
            ElevatedButton(onPressed: () {}, child:  Text('Elevated Button')),
            ElevatedButton(onPressed: null, child:  Text('Elevated Button')),
            ElevatedButton.icon(
              onPressed: () {}, 
              icon: const Icon(Icons.access_alarms_rounded), 
              label: const Text('Elevated Icon')),
            ElevatedButton(onPressed: () {}, child: const Text('Filled Button')),
            ElevatedButton.icon(
              onPressed: () {}, 
              icon: const Icon(Icons.access_alarms_rounded), 
              label: const Text('Filled Icon')),
              
            OutlinedButton(onPressed: () {}, child: Text('Outlined Button')),
            OutlinedButton.icon(
              onPressed: () {}, 
              icon: const Icon(Icons.access_alarms_rounded), 
              label: const Text('Outlined Icon')),

            TextButton(onPressed: () {}, child: const Text('Text Button')),
            TextButton.icon(
              onPressed: () {}, 
              icon: const Icon(Icons.account_balance_outlined), 
              label: const Text('Text Button')),
            
            IconButton(onPressed: () {}, icon: Icon(Icons.minimize)),
            IconButton(
              onPressed: () {}, 
              icon: Icon(Icons.add_box_outlined),
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(Colors.blue),
                iconColor: WidgetStatePropertyAll(Colors.white),
              ),
            )
              
          ],
        ),
      ),
    );
  }
}