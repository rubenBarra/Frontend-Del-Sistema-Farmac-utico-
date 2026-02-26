import '../repositories/proveedor_repository.dart';

class ModificarProveedorUseCases {
  final ProveedorRepository repository;
  ModificarProveedorUseCases(this.repository);

  Future<bool> call(Map<String, dynamic> input, String id) {
    return repository.modificarProveedor(input, id);
  }
}
