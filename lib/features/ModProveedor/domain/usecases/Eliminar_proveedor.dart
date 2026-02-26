import '../repositories/proveedor_repository.dart';

class EliminarProveedorUseCases {
  final ProveedorRepository repository;
  EliminarProveedorUseCases(this.repository);

  Future<bool> call(String id) {
    return repository.eliminarProveedor(id);
  }
}
