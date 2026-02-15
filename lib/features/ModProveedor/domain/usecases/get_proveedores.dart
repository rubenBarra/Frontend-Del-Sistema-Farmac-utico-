import 'package:frontendhotel/features/ModProveedor/domain/entities/proveedor_input.dart';
import '../repositories/proveedor_repository.dart';

class GetProveedores {
  final ProveedorRepository repository;

  GetProveedores(this.repository);

  Future<List<ProveedorEntity>> call() {
    return repository.getProveedores();
  }
}
