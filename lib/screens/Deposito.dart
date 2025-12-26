import 'dart:convert';

import 'package:flutter/material.dart';

class DepositoScreen extends StatelessWidget {
  const DepositoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: listar(context));
  }
}

Future<List<dynamic>> leerLista(BuildContext context) async {
  final jsonString = await DefaultAssetBundle.of(
    context,
  ).loadString("assets/data/depositos.json");

  return json.decode(jsonString) as List<dynamic>;
}

Widget listar(BuildContext context) {
  return FutureBuilder(
    future: leerLista(context),
    builder: (context, snapshot) {
      if (snapshot.hasData) {
        final data = snapshot.data as List;

        return ListView.builder(
          itemCount: data.length > 10 ? 10 : data.length,
          itemBuilder: (context, index) {
            final item = data[index];

            return ListTile(
              title: Text("Monto: ${item["monto"]}"),
              subtitle: Text("Banco: ${item["banco"]}"),
              leading: Image.network(
                item["detalles"]["imagen_comprobante"],
                width: 50,
                height: 50,
              ),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: const Text("Más Información"),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Monto: ${item["monto"]}"),
                          Text("Banco: ${item["banco"]}"),
                          Text("Fecha: ${item["fecha"]}"),
                          Text("Estado: ${item["detalles"]["estado"]}"),
                          Text("Método: ${item["detalles"]["método_pago"]}"),
                        ],
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: const Text("Cerrar"),
                        ),
                      ],
                    );
                  },
                );
              },
            );
          },
        );
      } else {
        return const Center(child: CircularProgressIndicator());
      }
    },
  );
}
