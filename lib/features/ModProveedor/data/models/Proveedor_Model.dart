import '../../domain/entities/proveedor_Entity.dart';

class ProveedorModel extends ProveedorEntity{
  ProveedorModel({
    super.id,
    required super.nombre,
    required super.nit,
    super.direccion,
    required super.telefono,
    super.correo,
    required super.representante,
  });

  factory ProveedorModel.fromJson(Map<String, dynamic> json){
    return ProveedorModel(
      id: json["id"],
      nombre: json["nombre"], 
      nit: json["nit"],
      direccion: json["dirreccion"], 
      telefono: json["telefono"], 
      correo: json["correo"],
      representante: json["representante"]
    );
  }
}