import 'dart:math';
import 'package:atividade_01/tela_dois.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pedra, Papel, Tesoura',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final _imagemApp = const AssetImage('assets/images/padrao.png');

  void _jogar(String escolhaUsuario) {
    var opcoes = ["pedra", "papel", "tesoura"];
    var numero = Random().nextInt(3);
    var escolhaApp = opcoes[numero];

    String resultado;
    String imgResultado;

    if ((escolhaUsuario == "pedra" && escolhaApp == "tesoura") ||
        (escolhaUsuario == "tesoura" && escolhaApp == "papel") ||
        (escolhaUsuario == "papel" && escolhaApp == "pedra")) {
      resultado = "Você Venceu!";
      imgResultado = "icon_vitoria.png";
    } else if (escolhaUsuario == escolhaApp) {
      resultado = "Empatamos!";
      imgResultado = "icon_aperto_maos.png";
    } else {
      resultado = "Você Perdeu!";
      imgResultado = "icon_derrota.png";
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TelaDois(
          escolhaApp: escolhaApp,
          escolhaUsuario: escolhaUsuario,
          resultado: resultado,
          imagemResultado: imgResultado,
        ),
      ),
    );
  }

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
            const SizedBox(height: 100),
            Container(
              width: 125,
              height: 125,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: _imagemApp,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 10),
            const Text("Escolha do APP", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
            const SizedBox(height: 150),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _botaoEntrada("pedra"),
                const SizedBox(width: 20),
                _botaoEntrada("papel"),
                const SizedBox(width: 20),
                _botaoEntrada("tesoura"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _botaoEntrada(String escolha) {
    return GestureDetector(
      onTap: () => _jogar(escolha),
      child: Container(
        width: 90,
        height: 90,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/$escolha.png'),
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}