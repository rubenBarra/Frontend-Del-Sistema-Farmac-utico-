import 'package:frontendhotel/features/ModProveedor/domain/entities/proveedor_input.dart';
import '../repositories/proveedor_repository.dart';

class UpdateProveedor {
  final ProveedorRepository repository;

  UpdateProveedor(this.repository);

  Future<void> call(ProveedorEntity proveedor, String id) {
    return repository.updateProveedor(proveedor, id);
  }
}
