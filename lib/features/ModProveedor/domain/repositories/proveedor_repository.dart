/*import '../entities/proveedor_Entity.dart';
abstract class ProveedorRepository {
  Future<List<ProveedorEntity>> listaProveedores();
  Future<String> crearProveedor(ProveedorEntity proveedor);
  Future<bool> modificarProveedor(ProveedorEntity proveedor, String id);
  Future<bool> eliminarProveedor(String id);
}
*/

import 'package:frontendhotel/features/ModProveedor/domain/entities/proveedor_Entity.dart';

abstract class ProveedorRepository {
  Future<String> crearProveedor(Map<String,dynamic> input);
  Future<bool> modificarProveedor(Map<String, dynamic> input, String id);
  Future<bool> eliminarProveedor(String id);
  Future<List<ProveedorEntity>> listaProveedores();
}