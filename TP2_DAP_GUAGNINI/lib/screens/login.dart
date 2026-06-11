import 'package:flutter/material.dart';
import 'package:flutter_application_3/entities/objetos.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

String titulo = 'Pagina de inicio de sesion';
String usuario = 'costiguagnini@gmail.com';
String contra = 'Guagnini';

class _LoginScreenState extends State<LoginScreen> {

  TextEditingController username = TextEditingController();
  TextEditingController password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Builder(
        builder: (context) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center, // Asi hago q td este centrado en el medio
              
                children: [ //Este children es del axialigment. Todo lo q este aca va a estar centrado
                  Text(titulo, style: GoogleFonts.playwriteEs(fontSize: 50, color: const Color.fromARGB(88, 0, 8, 255)),),
                  SizedBox( height: 90, width: 250, child: TextField (controller: username, decoration: InputDecoration(labelText: "Email"),)),// TextField para q pueda escribir
                  SizedBox( height: 90, width: 250, child: TextField(obscureText: true, obscuringCharacter: '*', controller:password, decoration: InputDecoration(labelText: ("Contraseña")),)), //SizedBox para acortar esa linea dnd escribo
                  //inputdecoration me sirve para poner en gris atras de la linea, asi el user sabe que tiene que escribir ahi
                  ElevatedButton(
                    onPressed: () {
                      User ingreso = User(
                        email: username.text, 
                        password: password.text, 
                        nombre: "Constantino", 
                        apellido: "Guagnini"
                      );
                      if(ingreso.email.isEmpty || ingreso.password.isEmpty){
                        ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Campos vacios. Ingrese algun dato'),),
                        ); //Snackbar
                      }
                      else if (usuario == (ingreso.email) && contra == (ingreso.password)){
                        ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Inicio de sesion exitoso'),),
                        );//Snackbar
                        context.push('/process', extra: ingreso); //push me deja "volver" a la otra pantalla. "go" solo me manda a la pantalla, no puedo volver
                        //En el extra le mando TODA mi variable tipo "ingreso", ya en la pantalla welcome elijo que quiero usar
                      }
                      else{
                        ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Datos incorrectos'),),
                        ); //Snackbar
                      }
                      setState(() {});
                    }, 
                    child: Text("Ingreso"), //Texto adentro del boton
                  ),
                  
                ], // Children
              )
            ),
          );
        }
      ),
    );
  }
}