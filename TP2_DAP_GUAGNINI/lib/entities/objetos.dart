class User {
  // atributos
  String email;
  String password;
  String nombre;
  String apellido;

  User({
    required this.email,
    required this.password,
    required this.nombre,
    required this.apellido,
  });
}

class Product {
  String nombre;
  String descripcion;
  double precio;
  int cantidad;

  Product({
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.cantidad,
  });
}

class Resultados {
  Product caro;
  Product barato;
  Product mayor;
  Product menor;
  double promedio;

  Resultados({
    required this.caro,
    required this.barato,
    required this.mayor,
    required this.menor,
    required this.promedio,
  });
}