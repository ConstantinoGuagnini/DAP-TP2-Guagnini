import 'package:flutter/material.dart';
import 'package:flutter_application_3/entities/objetos.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

TextEditingController name = TextEditingController();
TextEditingController description = TextEditingController();
TextEditingController price = TextEditingController();
TextEditingController quantity = TextEditingController();

class Procesamiento extends StatefulWidget {
  const Procesamiento({super.key});

  @override
  State<Procesamiento> createState() => _ProcesamientoState();
}

class _ProcesamientoState extends State<Procesamiento> {

  Product productoCaro = Product(nombre: '', descripcion: '', precio: 0, cantidad: 0);
  Product productoBarato = Product(nombre: '', descripcion: '', precio: 0, cantidad: 0);
  Product productoMayorCant = Product(nombre: '', descripcion: '', precio: 0, cantidad: 0);
  Product productoMenorCant = Product(nombre: '', descripcion: '', precio: 0, cantidad: 0);

  int contadorProductos = 0;
  double sumaPrecios = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Ingrese la informacion del producto",style: GoogleFonts.poppins(fontSize: 50, fontWeight: FontWeight.bold),textAlign: TextAlign.center,),
            SizedBox(height: 75,width: 250,child: TextField(controller: name,decoration: const InputDecoration(labelText: "Nombre del producto"),), ),
            SizedBox(height: 75,width: 250,child: TextField(controller: description,decoration: const InputDecoration(labelText: "Breve descripcion"),),),
            SizedBox(height: 75,width: 250,child: TextField(controller: price,decoration: const InputDecoration(labelText: "Precio"),),),
            SizedBox(height: 75,width: 250,child: TextField(controller: quantity,decoration: const InputDecoration(labelText: "Cantidad"),),),

            ElevatedButton(
              onPressed: () {
                double? precioValidado = double.tryParse(price.text);
                int? cantidadValidada = int.tryParse(quantity.text);

                if (name.text.isEmpty || description.text.isEmpty || precioValidado == null || cantidadValidada == null || precioValidado <= 0 || cantidadValidada <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Campos vacíos o formato numérico incorrecto, vuelva a ingresar'),
                    ),
                  );
                } else {
                  setState(() {
                    Product producto = Product(
                      nombre: name.text,
                      descripcion: description.text,
                      precio: precioValidado,
                      cantidad: cantidadValidada,
                    );

                    if (contadorProductos == 0) {
                      productoCaro = producto;
                      productoBarato = producto;
                      productoMayorCant = producto;
                      productoMenorCant = producto;
                    } else {
                      if (producto.precio > productoCaro.precio) {
                        productoCaro = producto;
                      }
                      if (producto.precio < productoBarato.precio) {
                        productoBarato = producto;
                      }
                      if (producto.cantidad > productoMayorCant.cantidad) {
                        productoMayorCant = producto;
                      }
                      if (producto.cantidad < productoMenorCant.cantidad) {
                        productoMenorCant = producto;
                      }
                    }
                    contadorProductos++;
                    sumaPrecios += producto.precio;

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${producto.nombre} agregado')),
                    );

                    name.clear();
                    description.clear();
                    price.clear();
                    quantity.clear();
                  });
                }
              },
              child: const Text("Ingresar"),
            ),

            ElevatedButton(
              // Boton de calculo
              onPressed: () {
                  context.push('/calculation', extra: Resultados(caro: productoCaro, barato: productoBarato, mayor: productoMayorCant, menor: productoMenorCant, promedio: sumaPrecios / contadorProductos,)
                );
              },
              child: const Text("Calcular"),
            ),
          ],
        ),
      ),
    );
  }
}