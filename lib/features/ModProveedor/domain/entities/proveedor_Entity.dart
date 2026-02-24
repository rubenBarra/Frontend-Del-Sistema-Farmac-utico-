class ProveedorEntity {
  final String? id;
  final String nombre;
  final String nit;
  final String? direccion;
  final String telefono;
  final String? correo;
  final String representante;

  ProveedorEntity({
    this.id,
    required this.nombre,
    required this.nit,
    this.direccion,
    required this.telefono,
    this.correo,
    required this.representante,
  });
}
