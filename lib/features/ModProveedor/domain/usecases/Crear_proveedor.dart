import 'package:frontendhotel/features/ModProveedor/domain/entities/proveedor_Entity.dart';
import '../repositories/proveedor_repository.dart';

class AddProveedor {
  final ProveedorRepository repository;

  AddProveedor(this.repository);

  Future<void> call(ProveedorEntity proveedor) {
    return repository.crearProveedor(proveedor);
  }
}
