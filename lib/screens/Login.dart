import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: formulario(context),
    );
  }
}

Widget formulario(context) {
  TextEditingController correo = TextEditingController();
  TextEditingController contrasenia = TextEditingController();

  return Center(
    child: Container(
      height: 200,
      child: Column(
        children: [
          TextField(
            controller: correo,
            decoration: InputDecoration(label: Text("Ingresar correo")),
          ),

          TextField(
            controller: contrasenia,
            decoration: InputDecoration(label: Text("Ingresar contrasenia")),
          ),

          ElevatedButton(
            onPressed: () => Login(correo, contrasenia, context),
            child: Text("Login"),
          ),
        ],
      ),
    ),
  );
}

void mostrarAlerta(BuildContext context, String titulo, String mensaje) {
  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: Text(titulo),
      content: Text(mensaje),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("OK"),
        ),
      ],
    ),
  );
}

Future<void> Login(correo, contrasenia, context) async {
  try {
    final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: correo.text,
      password: contrasenia.text,
    );
    Navigator.pushNamed(context, "/pantalla2");
  } on FirebaseAuthException catch (e) {
    if (e.code == 'user-not-found') {
      mostrarAlerta(context, "Error", "El correo no está registrado");
    } else if (e.code == 'wrong-password') {
      mostrarAlerta(context, "Error", "La contraseña es incorrecta");
    } else if (e.code == 'invalid-email') {
      mostrarAlerta(context, "Error", "El correo no es válido");
    } else if (e.code == 'user-disabled') {
      mostrarAlerta(context, "Error", "Este usuario está deshabilitado");
    } else {
      mostrarAlerta(context, "Error", e.message ?? "Error desconocido");
    }
  }
}
