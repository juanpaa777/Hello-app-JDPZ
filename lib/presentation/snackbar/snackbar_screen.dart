import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SnackbarScreen extends StatelessWidget {
  static const String name = 'snackbar-screen';

  const SnackbarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Animaciones')),
      body: Center(
        child: Column(
          children: [
            FilledButton.tonal(
              onPressed: () {
                showAboutDialog(
                  context: context,
                  applicationIcon: FlutterLogo(),
                  applicationVersion: '1.0.0',
                  children: [
                    Text('En esta aplicación se han usado las siguientes licencias:Qui veniam quis exercitation commodo consequat.'),
                  ],
                );
              },
              child: Text('Licencias usadas'),
            ),
            FilledButton.tonal(onPressed: () => openDialog(context), child: Text('Mostrar el dialogo')),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => ShowCustomSnackbar(context),
        label: Text('Mostrar snackbar'),
        icon: Icon(Icons.remove_red_eye_outlined),
      ),
    );
  }
 
  void openDialog ( BuildContext context) {  
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('data'),
        content: Text('En esta aplicación se han usado las siguientes licencias:'),
        actions: [
          TextButton(onPressed: () => context.pop(), child: Text('Cerrar')),
          FilledButton(onPressed: () => context.pop(), child: Text('Aceptar')),
          
        ],
      )
    );
  }

  // ignore: non_constant_identifier_names
  void ShowCustomSnackbar (BuildContext context) {
    
    ScaffoldMessenger.of(context).clearSnackBars();
    
    final snackbar = SnackBar(
      content: Text('Hola mundo'),
      action: SnackBarAction(label: 'Ok', onPressed: () {}),
      duration: Duration(seconds: 2),
    );
  
    ScaffoldMessenger.of(context).showSnackBar(snackbar);
    //ScaffoldMessenger.of(context).clearSnackBars();
   }
}