import '../entities/proveedor_Entity.dart';
abstract class ProveedorRepository {
  Future<List<ProveedorEntity>> listaProveedores();
  Future<String> crearProveedor(ProveedorEntity proveedor);
  Future<bool> modificarProveedor(ProveedorEntity proveedor, String id);
  Future<bool> eliminarProveedor(String id);
}
