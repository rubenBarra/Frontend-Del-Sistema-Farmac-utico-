import 'package:frontendhotel/Core/Graphql/graphql_service.dart';
import 'package:frontendhotel/features/ModProveedor/data/models/Proveedor_Model.dart';

class ProveedorDatasources {
  final GraphqlService _cliente;
  ProveedorDatasources(this._cliente);

  Future<String> crearProveedor(Map<String, dynamic> input) async {
    const String mutation = r'''
      mutation CrearProveedor($input: ProveedorInput!) {
        crearProveedor(input: $input) {
          success
          message
        }
      }
    ''';
    final respuesta = await _cliente.mutation(
      mutation,
      variables: {'input': input},
      rootField: 'crearProveedor',
    );

    return respuesta['message'] as String;
  }

  Future<bool> modificarProveedor(Map<String, dynamic> input, String id) async {
    const mutation = r'''
      mutation ModificarProveedor($id: UUID!, $input: ProveedorInput!) {
        modificarProveedor(id: $id, input: $input) {
          success
          message
        }
      }
    ''';
    final respuesta = await _cliente.mutation(
      mutation,
      variables: {'input': input},
      rootField: 'modificarProveedor',
    );
    return respuesta['message'];
  }

  Future<bool> eliminarProveedor(String id) async {
    const mutation = r'''
      mutation EliminarProveedor($id: UUID!) {
        eliminarProveedor(id: $id) {
          success
          message
        }
      }
    ''';
    final respuesta = await _cliente.mutation(
      mutation,
      variables: {'id': id},
      rootField: 'eliminarProveedor',
    );
    return respuesta['message'];
  }

  Future<List<ProveedorModel>> listaProveedores() async {
    const query = r'''
      query {
        queryProveedor {
          id
          nombre
          nit
          direccion
          telefono
          correo
          representante
        }
      }
    ''';
    final respuesta = await _cliente.query(query, rootField: "obtenerTodas");

    return respuesta
        .map((e) => ProveedorModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
