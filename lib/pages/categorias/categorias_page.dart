import 'package:flutter/material.dart';
import 'package:lab03_u2/pages/categorias/agregar_categoria_page.dart';
import 'package:lab03_u2/services/categorias_service.dart';

class CategoriasPage extends StatefulWidget {
  const CategoriasPage({
    super.key,
  });

  @override
  State<CategoriasPage> createState() => _CategoriasPageState();
}

class _CategoriasPageState extends State<CategoriasPage> {
  Future<void> refrescar () async {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(onRefresh: () => refrescar(), 
      child: Scaffold(
        appBar: AppBar(
          title: Text('Categorias'),
          centerTitle: true,
          backgroundColor: Colors.blue,
        ),
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: FutureBuilder(
            future: CategoriasService().categorias(), 
            builder: (context, AsyncSnapshot snapshot) {
              if (!snapshot.hasData || snapshot.connectionState == ConnectionState.waiting) {
                return Center(
                  child: CircularProgressIndicator(),
                );
              }
              return ListView.separated(
                separatorBuilder: (context, index) => Divider(),
                itemCount: snapshot.data.length,
                itemBuilder: (context, index) {
                  var categoria = snapshot.data[index];
                  return ListTile(
                    leading: Icon(Icons.category),
                    title: Text(categoria['nombre']),
                    subtitle: Text('Edad mínima: ${categoria['edad_minima'].toString()}'),
                    trailing: Text(categoria['id'].toString()),
                  );
                }
              );
            }
          ),
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.blue,
          onPressed: () {
            MaterialPageRoute ruta = MaterialPageRoute(
              builder: (context) => AgregarCategoriaPage(),
            );
          Navigator.push(context, ruta).then((value) => setState(() {}));
          },
          child: Icon(Icons.add, color: Colors.white,),
        ),
      ) 
    );
  }
}
