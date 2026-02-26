import '../repositories/proveedor_repository.dart';

class CrearProveedorUseCases {
  final ProveedorRepository repository;
  CrearProveedorUseCases(this.repository);

  Future<String> call(Map<String, dynamic> input) {
    return repository.crearProveedor(input);
  }
}



