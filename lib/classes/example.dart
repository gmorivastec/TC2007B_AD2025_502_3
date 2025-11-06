// dart - lenguaje de programación que vamos a utilizar
// lenguaje de uso general hecho por google

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

// 2 tipos de widgets:
// 1. stateful
// 2. stateless

// stateless
class StatelessExampleWidget extends StatelessWidget {
  const StatelessExampleWidget({super.key});

  // stateless widgets tienen un método build que debe ser implementado
  // aquí es donde se construye la UI
  // similar al "render" de los componentes
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("HOLA"),),
      body: StatefulExampleWidget()
    );
  }
}

// stateful widget:
// 1. puede tener diversos UIs asociados a estados
// 2. puedes usar variables de estado entre otras cosas!

class StatefulExampleWidget extends StatefulWidget {
  const StatefulExampleWidget({super.key});

  // no tiene método build
  // regresar un estado que SÍ tiene un método build
  @override
  State<StatefulExampleWidget> createState() => _StatefulExampleWidgetState();
}

// los estados son classe que pertenecen a algún tipo de widget particular
// la relación con el widget se establece por medio de la herencia
class _StatefulExampleWidgetState extends State<StatefulExampleWidget> {

  // vamos a agregar unos datos para desplegar una lista
  final List<String> content = ["a", "b", "c", "d", "e"];
  final TextStyle textStyle = TextStyle(fontSize: 20.0);

  @override
  Widget build(BuildContext context) {

    // toda la construcción de UI puede ir aquí
    // pero es buena idea distribuirlo en varios métodos
    return buildList();
  }

  Widget buildList() {
    
    // https://en.wikipedia.org/wiki/Factory_method_pattern
    return ListView.builder(
      padding: EdgeInsets.all(16.0),
      itemCount: content.length,
      itemBuilder: (context, i) {
        return buildRow(content[i]);
      },
    );
  }

  Widget buildRow(String value) {
    return ListTile(
      title: Text(
        value,
        style: textStyle
      ),
      onTap: () {

        // mostrar el toast
        // (mensajito emergente)
        Fluttertoast.showToast(
          msg: "TOCASTE UN TILE: $value",
          toastLength: Toast.LENGTH_SHORT,
          timeInSecForIosWeb: 2
        );

        // navegación
        Navigator.push(
          context, 
          MaterialPageRoute(
            builder: (context) => DetailViewWidget(externalArg: value)
          )
        );
      }
    );
  }
}

class DetailViewWidget extends StatelessWidget {
  const DetailViewWidget({super.key, required this.externalArg});

  final String externalArg;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("DETAIL VIEW")),
      body: Center(
        child: Text("ALGO DE INFO $externalArg")
      )
    );
  }
}