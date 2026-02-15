import '../entities/proveedor_input.dart';
abstract class ProveedorRepository {
  Future<List<ProveedorEntity>> getProveedores();
  Future<void> addProveedor(ProveedorEntity proveedor);
  Future<void> updateProveedor(ProveedorEntity proveedor, String id);
  Future<void> deleteProveedor(String id);
}
