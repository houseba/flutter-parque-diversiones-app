import 'package:flutter/material.dart';
import 'package:lab03_u2/pages/categorias/categorias_page.dart';
import 'package:lab03_u2/pages/tecnicos/tecnicos_page.dart';

class BasePage extends StatefulWidget {
  const BasePage({
    super.key,
  });

  @override
  State<BasePage> createState() => _BasePageState();
}

class _BasePageState extends State<BasePage> {
  int _paginaSeleccionada = 0;
  final List<Widget> _paginas = [
    CategoriasPage(),
    TecnicosPage()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _paginaSeleccionada,
        children: _paginas,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _paginaSeleccionada,
        onDestinationSelected: (indicePagina){
          setState(() {
            _paginaSeleccionada = indicePagina;
          });
        },
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.category), 
            label: 'Categorías'
          ),
          NavigationDestination(
            icon: Icon(Icons.person),
            label: 'Técnicos'
          )
        ],
      )
    );
  }
}