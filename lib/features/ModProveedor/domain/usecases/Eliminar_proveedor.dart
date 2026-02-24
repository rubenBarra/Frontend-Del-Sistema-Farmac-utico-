import '../repositories/proveedor_repository.dart';

class DeleteProveedor {
  final ProveedorRepository repository;

  DeleteProveedor(this.repository);

  Future<void> call(String id) {
    return repository.eliminarProveedor(id);
  }
}
