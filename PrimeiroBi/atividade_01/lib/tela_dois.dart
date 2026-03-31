import 'package:flutter/material.dart';

class TelaDois extends StatelessWidget {
  final String escolhaApp;
  final String escolhaUsuario;
  final String resultado;
  final String imagemResultado;

  const TelaDois({
    super.key,
    required this.escolhaApp,
    required this.escolhaUsuario,
    required this.resultado,
    required this.imagemResultado,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pedra, Papel, Tesoura', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.red,
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 35),
            Container(
              width: 100, height: 100,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage('assets/images/$escolhaApp.png')),
              ),
            ),
            const Text("Escolha do APP", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),

            const SizedBox(height: 45),

            Container(
              width: 100, height: 100,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage('assets/images/$escolhaUsuario.png')),
              ),
            ),
            const Text("Sua Escolha", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),

            const SizedBox(height: 45),

            Container(
              width: 100, height: 100,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/$imagemResultado'),
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Text(
              resultado,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
              ),
              child: const Text("Jogar Novamente"),
            ),
          ],
        ),
      ),
    );
  }
}