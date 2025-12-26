import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:prueba_2/main2.dart';
import 'package:prueba_2/screens/Deposito.dart';
import 'package:prueba_2/screens/Login.dart';
import 'package:prueba_2/screens/Registro.dart';
import 'package:prueba_2/screens/Transferencias.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MiAplicacion());
}

class MiAplicacion extends StatelessWidget {
  const MiAplicacion({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        "/login": (context) => LoginScreen(),
        "/registro": (context) => Registroscreen(),
        "/pantalla2": (context) => Pantalla2Screen(),
        "/transferencia": (context) => TransferenciaScreen(),
        "/deposito": (context) => DepositoScreen(),
      },
      home: const Cuerpo(),
    );
  }
}

class Cuerpo extends StatelessWidget {
  const Cuerpo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bienvenido")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Aplicación Bancaria",
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 20),

            FilledButton(
              onPressed: () => Navigator.pushNamed(context, "/login"),
              child: const Text("Login"),
            ),

            const SizedBox(height: 10),

            FilledButton(
              onPressed: () => Navigator.pushNamed(context, "/registro"),
              child: const Text("Registro"),
            ),

            const SizedBox(height: 30),

            const Text("Nombre: Andres Falcon"),
            const Text("GitHub: andresfalcon20"),
          ],
        ),
      ),
    );
  }
}
