import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class TransferenciaScreen extends StatelessWidget {
  const TransferenciaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: formulario(),
    );
  }
}

Widget formulario() {
  TextEditingController id = TextEditingController();
  TextEditingController nombre = TextEditingController();
  TextEditingController monto = TextEditingController();

  return Column(
    children: [
      TextField(
        controller: id,
        decoration: InputDecoration(label: Text("Id de transferencia")),
      ),
      TextField(
        controller: nombre,
        decoration: InputDecoration(label: Text("Nombre del Destinatario")),
      ),
      TextField(
        controller: monto,
        decoration: InputDecoration(label: Text("Monto a transferir")),
      ),
      FilledButton(
        onPressed: () => guardarTransferencia(id.text, nombre.text, monto.text),
        child: Text("Guardar"),
      ),

    ],
  );
}

Future<void> guardarTransferencia(String id, String nombre, String monto) async {
  DatabaseReference ref = FirebaseDatabase.instance.ref("transferencias/$id");

  await ref.set({
    "destinatario": nombre,
    "monto": monto,
  });
}