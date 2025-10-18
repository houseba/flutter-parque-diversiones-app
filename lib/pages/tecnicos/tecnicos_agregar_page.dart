import 'package:flutter/material.dart';
import 'package:lab03_u2/services/tecnicos_service.dart';

class TecnicosAgregarPage extends StatefulWidget {
  const TecnicosAgregarPage({
    super.key,
  });

  @override
  State<TecnicosAgregarPage> createState() => _TecnicosAgregarPageState();
}

class _TecnicosAgregarPageState extends State<TecnicosAgregarPage> {

  TextEditingController rutCtrl = TextEditingController();
  TextEditingController nombreCtrl = TextEditingController();
  TextEditingController apellidoCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Agregar Técnico'),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
      ),
      body: Padding(padding: EdgeInsets.all(10),
      child: Form(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(top: 10),
              child: Text('Rut', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
            TextFormField(
              controller: rutCtrl,
              decoration: InputDecoration(
                labelText: 'Ingrese el rut del técnico',
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 10),
              child: Text('Nombre', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
            TextFormField(
              controller: nombreCtrl,
              decoration: InputDecoration(
                labelText: 'Ingrese el nombre del técnico',
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 10),
              child: Text('Apellido', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
            TextFormField(
              controller: apellidoCtrl,
              decoration: InputDecoration(
                labelText: 'Ingrese el apellido del técnico',
              ),
            ),
            Spacer(),
            // Agregar button
            Container(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () async {
                  await TecnicosService().agregar(
                    rutCtrl.text.trim(),
                    nombreCtrl.text.trim(),
                    apellidoCtrl.text.trim(),
                  );
                  Navigator.pop(context);
                },
                child: Text('Agregar Técnico'),
                style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    side: BorderSide(color: Colors.blue),
                    padding: EdgeInsets.symmetric(vertical: 15),
                  ),
              ),
            ),
            // Cancelar button
            Container(
              padding: EdgeInsets.only(top: 8, bottom: 8),
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Cancelar', style: TextStyle(fontSize: 15),),
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    side: BorderSide(color: Colors.red),
                    padding: EdgeInsets.symmetric(vertical: 15)
                ),
              ),
            ),
          ],
        ),
      )
      ),
    );
  }
}
