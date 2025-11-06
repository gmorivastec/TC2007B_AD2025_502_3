import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// https://bitbucket.org/itesmguillermorivas/partial2/raw/45f22905941b70964102fce8caf882b51e988d23/carros.json

// cuando hacemos request a JSON podemos trabajar directamente con el objeto que obtenemos del parser (Map)
// en este ejemplo vamos a traducirlo a una clase (no es requerido pero queda bonito)

class Car {

  Car({required this.brand, required this.model, required this.year});

  final String brand;
  final String model;
  final int year;

  // vamos a hacer un método fábrica!
  // https://en.wikipedia.org/wiki/Factory_method_pattern
  factory Car.fromJSON(Map<String, dynamic> json) {
    return Car(
      brand: json['marca'],
      model: json['modelo'],
      year: json['anio']
    );
  }
}

// a hacer el request!

Future<List<Car>> getCars() async {

  // hacer el request
  final response = await http.get(
    Uri.parse("https://bitbucket.org/itesmguillermorivas/partial2/raw/45f22905941b70964102fce8caf882b51e988d23/carros.json")
  );

  // https://en.wikipedia.org/wiki/List_of_HTTP_status_codes
  if(response.statusCode == 200) {

    // crear lista de carros a partir de respuesta
    // parsear el json 
    List<dynamic> jsonResult = jsonDecode(response.body);
    
    // declaramos contenedor resultante
    List<Car> cars = [];

    // iterar a través de elementos en el json
    for(var carroActual in jsonResult) {

      // traducir json de carro actual a objeto
      Car resultadoActual = Car.fromJSON(carroActual);
      cars.add(resultadoActual);
    }

    return cars;

  } else {
    throw Exception("ERROR EN REQUEST: ${response.statusCode}");
  }
}