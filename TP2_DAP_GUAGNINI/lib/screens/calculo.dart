import 'package:flutter/material.dart';
import 'package:flutter_application_3/entities/objetos.dart';

class Calculo extends StatefulWidget {
  final Resultados resultados;

  const Calculo({super.key, required this.resultados});

  @override
  State<Calculo> createState() => _CalculoState();
}

class _CalculoState extends State<Calculo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Producto Más Caro:",
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Text("Nombre: ${widget.resultados.caro.nombre}"),
            Text("Descripción: ${widget.resultados.caro.descripcion}"),
            Text("Precio: \$${widget.resultados.caro.precio}"),
            
            Text(
              "Producto Más Barato:",
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Text("Nombre: ${widget.resultados.barato.nombre}"),
            Text("Descripción: ${widget.resultados.barato.descripcion}"),
            Text("Precio: \$${widget.resultados.barato.precio}"),

            Text(
              "Mayor Stock:",
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Text("Nombre: ${widget.resultados.mayor.nombre}"),
            Text("Cantidad: ${widget.resultados.mayor.cantidad}"),
            Text("Descripción: ${widget.resultados.mayor.descripcion}"),

            Text(
              "Menor Stock:",
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Text("Nombre: ${widget.resultados.menor.nombre}"),
            Text("Cantidad: ${widget.resultados.menor.cantidad}"),
            Text("Descripción: ${widget.resultados.menor.descripcion}"),


            Text(
              "Promedio de Precios General: \$${widget.resultados.promedio}",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.blue,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    ); 
  }
}