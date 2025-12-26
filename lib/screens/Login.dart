import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget{
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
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
        
        ElevatedButton(onPressed: ()=>Login(correo, contrasenia, context), child: Text("Login"))
      ],),
    ),
  );
}


Future<void> Login(correo, contrasenia, context) async {
  try {
  final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
    email: correo.text,
    password: contrasenia.text
  );
  Navigator.pushNamed(context, "/pantalla2");
} on FirebaseAuthException catch (e) {
  if (e.code == 'user-not-found') {
    print('No user found for that email.');
  } else if (e.code == 'wrong-password') {
    print('Wrong password provided for that user.');
  }
}
}
