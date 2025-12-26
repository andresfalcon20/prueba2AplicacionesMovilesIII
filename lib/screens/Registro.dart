import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Registroscreen extends StatelessWidget{
  const Registroscreen({super.key});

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
        
        ElevatedButton(onPressed: ()=>Registro(correo, contrasenia, context), child: Text("Registro"))
      ],),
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
    print('No user found for that email.');
  } else if (e.code == 'wrong-password') {
    print('Wrong password provided for that user.');
  }
}
}



