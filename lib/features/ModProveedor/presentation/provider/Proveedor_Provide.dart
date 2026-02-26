import 'package:flutter/material.dart';
import 'package:frontendhotel/Core/Errors/exceptions.dart';
import 'package:frontendhotel/features/ModProveedor/domain/entities/proveedor_Entity.dart';
import 'package:frontendhotel/features/ModProveedor/domain/usecases/Crear_proveedor.dart';
import 'package:frontendhotel/features/ModProveedor/domain/usecases/Eliminar_proveedor.dart';
import 'package:frontendhotel/features/ModProveedor/domain/usecases/Lista_proveedores.dart';
import 'package:frontendhotel/features/ModProveedor/domain/usecases/Modificar_proveedor.dart';

enum EstadoCarga {inicial, cargando, exito, error}
class ProveedorProvider extends ChangeNotifier{
  final CrearProveedorUseCases crearUseCases;
  final ModificarProveedorUseCases modificarUseCases;
  final EliminarProveedorUseCases eliminarUseCases;
  final ListaProveedoresUseCases listaUseCases;
  ProveedorProvider({
    required this.crearUseCases,
    required this.modificarUseCases,
    required this.eliminarUseCases,
    required this.listaUseCases
  });

  EstadoCarga _estadoActual = EstadoCarga.inicial;
  List<ProveedorEntity> _listaProveedores = [];
  String? _mensajeExito;
  String? _mensajeError;
  List<String>? _listaMensajeError;

  EstadoCarga get estadoActual => _estadoActual;
  List<ProveedorEntity> get listaProveedores => _listaProveedores;
  String? get mensajeExito => _mensajeExito;
  String? get mensajeError => _mensajeError;
  List<String>? get listaMensajeError => _listaMensajeError;
  bool get estadoCargando => _estadoActual == EstadoCarga.cargando;

  Future<bool> crearProveedor(Map<String, dynamic> input) async {
    _cambiarEstado(EstadoCarga.cargando);
    try
    {
      final resp = await crearUseCases(input);
      _mensajeExito = resp;
      _cambiarEstado(EstadoCarga.exito);
      return true;
    }on BusinessException catch (e){
      _manejarError(e.message, e.details);
      return false;
    }
  }
  void _cambiarEstado(EstadoCarga nuevoEstado) {
    _estadoActual = nuevoEstado;
    notifyListeners();
  }

  void _manejarError(String mensaje, [List<String>? detalles]) {
    _estadoActual = EstadoCarga.error;
    _mensajeError = mensaje;
    _listaMensajeError = detalles;
    notifyListeners();
  }
}