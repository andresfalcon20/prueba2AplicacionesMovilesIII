import 'package:flutter/material.dart';
import 'package:prueba_2/screens/Deposito.dart';
import 'package:prueba_2/screens/Transferencias.dart';

class Pantalla2Screen extends StatefulWidget {
  const Pantalla2Screen({super.key});

  @override
  State<Pantalla2Screen> createState() => _Pantalla2ScreenState();
}

class _Pantalla2ScreenState extends State<Pantalla2Screen> {
  int indice = 0; 
  List<Widget> paginas = [
    TransferenciaScreen(), 
    DepositoScreen(),    
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Aplicación Bancaria")),
      body: paginas[indice], // Muestra la página seleccionada
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: indice,
        onTap: (value) => setState(() {
          indice = value;
        }),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.swap_horiz), // Icono para Transferencias
            label: "Transferencias",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet), // Icono para Depósitos
            label: "Depósitos",
          ),
        ],
      ),
    );
  }
}