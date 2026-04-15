import 'package:flutter/material.dart';

class ConfirmacaoPage extends StatelessWidget {
  final String nome, idade, email, sexo;
  final bool termos;

  const ConfirmacaoPage({
    super.key,
    required this.nome,
    required this.idade,
    required this.email,
    required this.sexo,
    required this.termos,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Confirmação"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Dados Informados:",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const Divider(),
            Text("Nome: $nome", style: const TextStyle(fontSize: 18)),
            Text("Idade: $idade", style: const TextStyle(fontSize: 18)),
            Text("E-mail: $email", style: const TextStyle(fontSize: 18)),
            Text("Sexo: $sexo", style: const TextStyle(fontSize: 18)),
            Text(
              "Termos aceitos: ${termos ? 'Sim' : 'Não'}",
              style: const TextStyle(fontSize: 18),
            ),

            const Spacer(),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Voltar"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Editar"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
