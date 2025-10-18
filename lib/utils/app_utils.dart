import 'package:flutter/material.dart';

class AppUtils {

  static mostrarSnackBar(
    BuildContext context,
    String mensaje,
  ) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
        duration: Duration(seconds: 3),
        backgroundColor: Colors.blue,
      )
    );
  }

  static Future <bool> confirmacionDialog(
    BuildContext context,
    String titulo,
    String mensaje,
  ) async {
    final resultado = await showDialog<bool>(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          iconColor: Colors.black,
          title: Text(titulo),
          content: Text(mensaje),
          actions: [
            TextButton(
              child: Text('CANCELAR'),
              onPressed:() => Navigator.pop(context, false),
            ),
            TextButton(
              child: Text('CONFIRMAR'),
              onPressed:() => Navigator.pop(context, true),
            )
          ],
        );
      }
    );
  return resultado ?? false;
  }
}