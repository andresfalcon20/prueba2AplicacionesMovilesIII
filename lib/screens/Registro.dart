import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Registroscreen extends StatelessWidget{
  const Registroscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registro")),
      body: formulario(context),
    );

  }
}


Widget formulario(context){
  TextEditingController correo = TextEditingController();
  TextEditingController contrasenia = TextEditingController();

  return Center(
    child: Container(
      height: 200,
      child: Column( children: [
        TextField(
          controller: correo ,
          decoration: InputDecoration(
            label: Text("Ingresar correo")
          ),
        ),
      
        TextField(
          controller: contrasenia,
          decoration: InputDecoration(
            label: Text("Ingresar contrasenia")
          ),
        ),
        
        ElevatedButton(onPressed: ()=>Registro(correo, contrasenia, context), child: Text("Registro"))
      ],),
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

Future<void> Registro(correo, contrasenia, context) async {
  try {
  final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
    email: correo.text,
    password: contrasenia.text
  );
  Navigator.pushNamed(context, "/login");
} on FirebaseAuthException catch (e) {
   if (e.code == 'user-not-found') {
      mostrarAlerta(context, "Error", "No se encontró usuario con ese correo.");
    } else if (e.code == 'wrong-password') {
      mostrarAlerta(context, "Error", "Contraseña incorrecta.");
    } else if (e.code == 'email-already-in-use') {
      mostrarAlerta(context, "Error", "El correo ya está registrado.");
    } else if (e.code == 'weak-password') {
      mostrarAlerta(context, "Error", "La contraseña es muy débil.");
    } else {
      mostrarAlerta(
        context,
        "Error",
        e.message ?? "Ocurrió un error desconocido.",
      );
    }
  }
}


