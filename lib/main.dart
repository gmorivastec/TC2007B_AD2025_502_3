import 'package:flutter/material.dart';
import 'classes/example.dart';

// aquí sí tenemos acceso al método main
void main() {
  runApp(const MainApp());
}

// la unidad de construcción de UI de flutter se llama Widget
// (similar al componente de react native)

// los widgets se definen en una clase
// la clase debe heredar de algún tipo de widget
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  // los widgets tienen un ciclo de vida
  // el método requerido del ciclo de vida en el widget es build
  // similar al render de react
  // build debe regresar un widget que construya
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: StatelessExampleWidget()
    );
  }
}
