import 'dart:collection';
import 'dart:convert';
import 'package:lab03_u2/constants.dart';
import 'package:http/http.dart' as http;

class TecnicosService {
  final String _apiUrl = baseURL;

  // Listar técnicos
  Future<List<dynamic>> tecnicos() async {
    var respuesta = await http.get(Uri.parse('${this._apiUrl}/tecnicos'));

    if (respuesta.statusCode == 200) {
      return json.decode(respuesta.body);
    }
    return [];
  }

  // Agregar técnico
  Future<LinkedHashMap<String, dynamic>> agregar(
    String rut,
    String nombre,
    String apellido,
    ) async {
      var respuesta = await http.post(
        Uri.parse('${this._apiUrl}/tecnicos'),
        headers: 
        <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'Accept': 'application/json',
        },
        body: json.encode(
          <String, dynamic>{
            'rut': rut,
            'nombre': nombre,
            'apellido': apellido,
          }
        )
      );
      return json.decode(respuesta.body);
    }
  
  // Eliminar técnico
  Future<bool> eliminar(String rut) async {
    var respuesta = await http.delete(
      Uri.parse('${this._apiUrl}/tecnicos/${rut}'),
    );
    return respuesta.statusCode == 200;
  }
}