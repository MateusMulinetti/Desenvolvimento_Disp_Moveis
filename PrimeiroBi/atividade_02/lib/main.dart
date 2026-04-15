import 'package:flutter/material.dart';
import 'package:atividade_02/CadastroPage.dart';

void main() {
  runApp(const MeuAppCadastro());
}

class MeuAppCadastro extends StatelessWidget {
  const MeuAppCadastro({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Atividade 02',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const CadastroPage(),
    );
  }
}