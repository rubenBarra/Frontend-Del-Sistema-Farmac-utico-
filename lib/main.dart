import 'package:flutter/material.dart';
import './features/ModProveedor/presentation/page/Proveedor_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Farmacia App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: ProveedorReceptorPage() /*Scaffold(
        body: Center(
          child: Column(
            children: [
              Text('Nombre'),
              //SizedBox(height: 10),
              SizedBox(
                width: 600,
                height: 25,
                 child: TextField(
                  style: TextStyle(
                    fontSize: 15
                  ),
                  decoration: InputDecoration(
                    labelText: 'Nombre',
                    labelStyle: TextStyle(
                      fontSize: 18
                    ),
                    border: OutlineInputBorder(),
                    //isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),*/,
    );
  }
}
