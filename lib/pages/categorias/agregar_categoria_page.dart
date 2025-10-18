import 'package:flutter/material.dart';
import 'package:lab03_u2/services/categorias_service.dart';

class AgregarCategoriaPage extends StatefulWidget {
  const AgregarCategoriaPage({
    super.key,
  });

  @override
  State<AgregarCategoriaPage> createState() => _AgregarCategoriaPageState();
}

class _AgregarCategoriaPageState extends State<AgregarCategoriaPage> {

  TextEditingController nombreCtrl = TextEditingController();
  TextEditingController edadMinimaCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Agregar Categoría'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Form(
          child: Column(
            children: [
              Text(
                'Nombre Categoría',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextFormField(
                controller: nombreCtrl,
                decoration: InputDecoration(
                  labelText: 'Ingrese el nombre de la categoría',
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: 20),
                child: Text(
                  'Edad Mínima', 
                  style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold
                  )
                ),
              ),
              TextFormField(
                controller: edadMinimaCtrl,
                decoration: InputDecoration(
                  labelText: 'Ingrese la edad mínima',
                ),
              ),
              Spacer(),
              Container(
                padding: EdgeInsets.all(5),
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () async {
                    await CategoriasService().agregar(
                      nombreCtrl.text.trim(),
                      int.parse(edadMinimaCtrl.text.trim()),
                    );  
                    Navigator.pop(context);
                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    side: BorderSide(color: Colors.blue),
                    padding: EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: Text(
                    'AGREGAR CATEGORÍA',
                    style: TextStyle(fontSize: 15)
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.all(5),
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    side: BorderSide(color: Colors.red),
                    padding: EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: Text(
                    'CANCELAR',
                    style: TextStyle(fontSize: 15)
                  ),
                ),
              )
            ],
          )
        )
      ),
    );
  }
}
