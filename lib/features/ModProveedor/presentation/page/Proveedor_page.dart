
import 'package:flutter/material.dart';
//import '../provider/Proveedor_Provide.dart';
//import 'package:provider/provider.dart';

class ProveedorReceptorPage extends StatefulWidget {
  const ProveedorReceptorPage({Key? key}) : super(key: key);

  @override
  State<ProveedorReceptorPage> createState() => _ProveedorReceptorPageState();
}

class _ProveedorReceptorPageState extends State<ProveedorReceptorPage> {

  /*@override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProveedorProvider>().cargarEntidades();
    });
  }*/
  final _nombreController = TextEditingController();
  final _nitController = TextEditingController();
  final _direccionController = TextEditingController();
  final _telefonoController = TextEditingController();
  final _correoController = TextEditingController();
  final _representanteController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              labelText: "Nombre",
            ),
            controller: _nombreController,
          ),
        ],
      ),
    );
  }
}