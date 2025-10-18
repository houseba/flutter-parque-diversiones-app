import 'dart:collection';
import 'dart:convert';
import 'package:lab03_u2/constants.dart';
import 'package:http/http.dart' as http;

class CategoriasService {
  final String _apiUrl = baseURL;

  // Listar categorias
  Future<List<dynamic>> categorias() async {
    var respuesta = await http.get(Uri.parse('${this._apiUrl}/categorias'));

    if (respuesta.statusCode == 200) {
      return json.decode(respuesta.body);
    }
    return [];
  }

  // Agregar categoria
  Future<LinkedHashMap<String, dynamic>> agregar(
    String nombre,
    int edadMinima,
  ) async{
    var respuesta = await http.post(
      Uri.parse('${this._apiUrl}/categorias'),
      headers: <String, String>{
        'Content-Type': 'Aplication/json; charset=UTF-8',
        'Accept': 'Aplication/json',
      },
      body: json.encode(
        <String, dynamic> {
          'nombre': nombre,
          'edad_minima': edadMinima,
        }
      )
    );
    return json.decode(respuesta.body);
  }
}