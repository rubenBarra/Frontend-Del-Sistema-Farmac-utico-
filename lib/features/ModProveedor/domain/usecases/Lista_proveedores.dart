import 'package:frontendhotel/features/ModProveedor/domain/entities/proveedor_Entity.dart';
import '../repositories/proveedor_repository.dart';

class ListaProveedoresUseCases {
  final ProveedorRepository repository;
  ListaProveedoresUseCases(this.repository);

  Future<List<ProveedorEntity>> call() {
    return repository.listaProveedores();
  }
}
