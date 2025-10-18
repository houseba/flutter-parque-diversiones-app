import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:lab03_u2/pages/tecnicos/tecnicos_agregar_page.dart';
import 'package:lab03_u2/services/tecnicos_service.dart';
import 'package:lab03_u2/utils/app_utils.dart';

class TecnicosPage extends StatefulWidget {
  const TecnicosPage({
    super.key,
  });

  @override
  State<TecnicosPage> createState() => _TecnicosPageState();
}

class _TecnicosPageState extends State<TecnicosPage> {
  final GlobalKey<ScaffoldMessengerState> _scaffoldKey = GlobalKey<ScaffoldMessengerState>();

  Future<void> refrescar() async {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () => refrescar(),
      child: Scaffold(
        key: _scaffoldKey,
        appBar: AppBar(title: Text('Técnicos'), centerTitle: true, backgroundColor: Colors.deepOrange),
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: FutureBuilder(
            future: TecnicosService().tecnicos(),
            builder: (context, AsyncSnapshot snapshot) {
              if (!snapshot.hasData || snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              }
              return ListView.separated(
                separatorBuilder: (context, index) => Divider(),
                itemCount: snapshot.data.length,
                itemBuilder: (context, index) {
                  var persona = snapshot.data[index];
                  return Slidable(
                    endActionPane: ActionPane(
                      motion: ScrollMotion(), 
                      children: [
                        SlidableAction(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          icon: Icons.delete,
                          label: 'Eliminar',
                          onPressed:(context) async {
                            bool aceptarEliminar = await AppUtils.confirmacionDialog(
                              context, 
                              'Eliminar Técnico', 
                              '¿Estás seguro de que deseas eliminar a ${persona['nombre']} ${persona['apellido']}?'
                            );
                            if (aceptarEliminar) {
                              await TecnicosService().eliminar(persona['rut']).then((
                                borradoOk,
                              ){
                                if (borradoOk) {
                                  AppUtils.mostrarSnackBar(
                                    _scaffoldKey.currentContext!, 
                                    'Técnico eliminado correctamente',
                                  );
                                  setState(() {});
                                }
                              });
                            }
                          },
                        )
                      ]
                    ),
                    child: ListTile(
                      leading: Icon(Icons.person), 
                      title: Text('${persona['nombre']} ${persona['apellido']}'), 
                      subtitle: Text('Rut: ${persona['rut']}'),
                    ),
                  );
                },
              );
            },
          ),
        ),
        floatingActionButton: FloatingActionButton(
          heroTag: 'fab_agregar_tecnico',
          backgroundColor: Colors.deepOrange,
          onPressed: () {
            MaterialPageRoute ruta = MaterialPageRoute(
              builder: (context) => TecnicosAgregarPage(),
            );
            Navigator.push(context, ruta).then((value) => setState(() {}));
          },
          child: Icon(Icons.add, color: Colors.black,)
        ),
      ),
    );
  }
}
