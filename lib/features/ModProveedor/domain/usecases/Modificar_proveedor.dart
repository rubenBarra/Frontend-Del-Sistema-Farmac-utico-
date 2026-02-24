import 'package:frontendhotel/features/ModProveedor/domain/entities/proveedor_Entity.dart';
import '../repositories/proveedor_repository.dart';

class UpdateProveedor {
  final ProveedorRepository repository;

  UpdateProveedor(this.repository);

  Future<void> call(ProveedorEntity proveedor, String id) {
    return repository.modificarProveedor(proveedor, id);
  }
}
