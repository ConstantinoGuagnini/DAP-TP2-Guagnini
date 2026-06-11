import 'package:flutter_application_3/entities/objetos.dart';
import 'package:flutter_application_3/screens/calculo.dart';
import 'package:flutter_application_3/screens/login.dart';
import 'package:flutter_application_3/screens/home.dart';
import 'package:go_router/go_router.dart';


final appRouter = GoRouter(
  initialLocation: "/login",
 
  routes: [
   
  GoRoute(path: "/login", builder: (context, state) => const LoginScreen()),
  GoRoute(path: "/process", builder: (context, state) =>  Procesamiento()),
  GoRoute(path:"/calculation", builder:(context, state) => Calculo(resultados: state.extra as Resultados),)
]
 
);
