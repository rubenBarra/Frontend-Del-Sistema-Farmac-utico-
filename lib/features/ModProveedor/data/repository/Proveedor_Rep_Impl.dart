import 'package:frontendhotel/features/ModProveedor/domain/repositories/proveedor_repository.dart';
import '../datasources/Proveedor_DataSourc.dart';
import '../../domain/entities/proveedor_Entity.dart';
class ProveedorRepositoryImpl implements ProveedorRepository{
  final ProveedorDatasources _datasource;
  ProveedorRepositoryImpl(this._datasource);

  @override
  Future<String> crearProveedor(Map<String, dynamic> input) async {
    return await _datasource.crearProveedor(input);
  }

  @override
  Future<bool> modificarProveedor(Map<String,dynamic> input, String id) async {
    return await _datasource.modificarProveedor(input, id);
  }

  @override
  Future<bool> eliminarProveedor(String id) async {
    return await _datasource.eliminarProveedor(id);
  }

  @override
  Future<List<ProveedorEntity>> listaProveedores() async {
    return await _datasource.listaProveedores();
  }
}