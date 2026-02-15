import 'package:flutter/material.dart';
// lib/main.dart
//import 'package:flutter/material.dart';
//import 'package:tu_proyecto/core/widgets/botones_notificaciones.dart'; // ← Ajusta la ruta

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sistema SSU',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const EjemploBotonesNotificaciones(), // ← Página de ejemplo
    );
  }
}
// ==================== BOTONES REUTILIZABLES ====================

/// Botón de confirmación (verde claro)
class BotonConfirmacion extends StatelessWidget {
  final VoidCallback alPresionar;
  final String? texto;
  final double? ancho;
  final double? alto;

  const BotonConfirmacion({
    Key? key,
    required this.alPresionar,
    this.texto,
    this.ancho,
    this.alto = 50,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: ancho,
      height: alto,
      child: ElevatedButton(
        onPressed: alPresionar,
        style: ElevatedButton.styleFrom(
          backgroundColor: ColoresBotones.confirmacion,
          foregroundColor: Colors.white,
          elevation: 3,
          shadowColor: ColoresBotones.confirmacion.withOpacity(0.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle_outline, size: 20),
            const SizedBox(width: 8),
            Text(
              texto ?? 'Confirmación',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Botón de peligro (rojo claro)
class BotonPeligro extends StatelessWidget {
  final VoidCallback alPresionar;
  final String? texto;
  final double? ancho;
  final double? alto;

  const BotonPeligro({
    Key? key,
    required this.alPresionar,
    this.texto,
    this.ancho,
    this.alto = 50,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: ancho,
      height: alto,
      child: ElevatedButton(
        onPressed: alPresionar,
        style: ElevatedButton.styleFrom(
          backgroundColor: ColoresBotones.peligro,
          foregroundColor: Colors.white,
          elevation: 3,
          shadowColor: ColoresBotones.peligro.withOpacity(0.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.warning_amber_rounded, size: 20),
            const SizedBox(width: 8),
            Text(
              texto ?? 'Peligro',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== COLORES DE BOTONES ====================

class ColoresBotones {
  /// Color verde claro para confirmación
  static const Color confirmacion = Color(0xFF4CAF50); // Verde claro
  
  /// Color rojo claro para peligro
  static const Color peligro = Color(0xFFEF5350); // Rojo claro
}

// ==================== SISTEMA DE NOTIFICACIONES ====================

/// Servicio para mostrar notificaciones desde el lado derecho
class ServicioNotificaciones {
  /// Muestra una notificación de confirmación (verde)
  static void mostrarConfirmacion(
    BuildContext context, {
    String? mensaje,
    Duration? duracion,
  }) {
    _mostrarNotificacion(
      context,
      mensaje: mensaje ?? 'Usted presionó confirmación',
      color: ColoresBotones.confirmacion,
      icono: Icons.check_circle,
      duracion: duracion,
    );
  }

  /// Muestra una notificación de peligro (rojo)
  static void mostrarPeligro(
    BuildContext context, {
    String? mensaje,
    Duration? duracion,
  }) {
    _mostrarNotificacion(
      context,
      mensaje: mensaje ?? 'Usted presionó peligro',
      color: ColoresBotones.peligro,
      icono: Icons.error,
      duracion: duracion,
    );
  }

  /// Función interna para mostrar la notificación con animación
  static void _mostrarNotificacion(
    BuildContext context, {
    required String mensaje,
    required Color color,
    required IconData icono,
    Duration? duracion,
  }) {
    final overlayState = Overlay.of(context);
    late OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) => _NotificacionDeslizante(
        mensaje: mensaje,
        color: color,
        icono: icono,
        duracion: duracion ?? const Duration(seconds: 3),
        alCerrar: () => overlayEntry.remove(),
      ),
    );

    overlayState.insert(overlayEntry);
  }
}

// ==================== WIDGET DE NOTIFICACIÓN ANIMADA ====================

/// Widget interno que muestra la notificación con animación de deslizamiento
class _NotificacionDeslizante extends StatefulWidget {
  final String mensaje;
  final Color color;
  final IconData icono;
  final Duration duracion;
  final VoidCallback alCerrar;

  const _NotificacionDeslizante({
    required this.mensaje,
    required this.color,
    required this.icono,
    required this.duracion,
    required this.alCerrar,
  });

  @override
  State<_NotificacionDeslizante> createState() =>
      _NotificacionDeslizanteState();
}

class _NotificacionDeslizanteState extends State<_NotificacionDeslizante>
    with SingleTickerProviderStateMixin {
  late AnimationController _controladorAnimacion;
  late Animation<Offset> _animacionDeslizamiento;

  @override
  void initState() {
    super.initState();
    
    // Configurar controlador de animación
    _controladorAnimacion = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    // Animación de deslizamiento desde la derecha
    _animacionDeslizamiento = Tween<Offset>(
      begin: const Offset(1.0, 0.0), // Empieza fuera de la pantalla (derecha)
      end: Offset.zero, // Termina en su posición normal
    ).animate(CurvedAnimation(
      parent: _controladorAnimacion,
      curve: Curves.easeOutCubic,
    ));

    // Iniciar animación de entrada
    _controladorAnimacion.forward();

    // Programar el cierre automático
    Future.delayed(widget.duracion, () {
      if (mounted) {
        _cerrarNotificacion();
      }
    });
  }

  @override
  void dispose() {
    _controladorAnimacion.dispose();
    super.dispose();
  }

  /// Anima el cierre y luego elimina la notificación
  void _cerrarNotificacion() async {
    await _controladorAnimacion.reverse();
    widget.alCerrar();
  }

  @override
  Widget build(BuildContext context) {
    final alturaPantalla = MediaQuery.of(context).size.height;

    return Positioned(
      right: 20, // Posición desde el lado derecho
      top: alturaPantalla * 0.4, // Posición vertical (40% desde arriba, casi en el medio)
      child: SlideTransition(
        position: _animacionDeslizamiento,
        child: Material(
          color: Colors.transparent,
          child: Container(
            constraints: const BoxConstraints(
              maxWidth: 350,
              minWidth: 300,
            ),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: widget.color,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Ícono
                Icon(
                  widget.icono,
                  color: Colors.white,
                  size: 28,
                ),
                const SizedBox(width: 12),
                
                // Mensaje
                Expanded(
                  child: Text(
                    widget.mensaje,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                
                // Botón de cerrar
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white),
                  iconSize: 20,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  onPressed: _cerrarNotificacion,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ==================== EJEMPLO DE USO ====================

/// Ejemplo de página que usa los botones y notificaciones
class EjemploBotonesNotificaciones extends StatelessWidget {
  const EjemploBotonesNotificaciones({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Botones con Notificaciones'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Presiona un botón para ver la notificación',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            
            // Botón de Confirmación
            BotonConfirmacion(
              alPresionar: () {
                ServicioNotificaciones.mostrarConfirmacion(context);
              },
            ),
            
            const SizedBox(height: 20),
            
            // Botón de Peligro
            BotonPeligro(
              alPresionar: () {
                ServicioNotificaciones.mostrarPeligro(context);
              },
            ),
            
            const SizedBox(height: 60),
            
            // Ejemplos con textos personalizados
            const Text(
              'O con textos personalizados:',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            
            BotonConfirmacion(
              texto: 'Guardar',
              alPresionar: () {
                ServicioNotificaciones.mostrarConfirmacion(
                  context,
                  mensaje: '✓ Los datos se guardaron correctamente',
                  duracion: const Duration(seconds: 4),
                );
              },
            ),
            
            const SizedBox(height: 15),
            
            BotonPeligro(
              texto: 'Eliminar',
              alPresionar: () {
                ServicioNotificaciones.mostrarPeligro(
                  context,
                  mensaje: '⚠ ¡Cuidado! Esta acción es irreversible',
                  duracion: const Duration(seconds: 5),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}