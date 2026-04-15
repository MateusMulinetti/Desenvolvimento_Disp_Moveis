import 'package:flutter/material.dart';
import 'package:atividade_02/ConfirmacaoPage.dart';

class CadastroPage extends StatefulWidget {
  const CadastroPage({super.key});

  @override
  State<CadastroPage> createState() => _CadastroPageState();
}

class _CadastroPageState extends State<CadastroPage> {
  final TextEditingController nomeController = TextEditingController();
  final TextEditingController idadeController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  String? sexoSelecionado;
  bool termosAceitos = false;

  void _validarECadastrar() {
    String nome = nomeController.text;
    String idadeTexto = idadeController.text;
    String email = emailController.text;


    String erro = "";

    if (nome.isEmpty) {
      erro = "Nome não pode ser vazio";
    } else if (idadeTexto.isEmpty) {
      erro = "Idade não pode ser vazia";
    }
    else {
      try {
        int idade = int.parse(idadeTexto);
        if (idade < 18) erro = "Idade deve ser maior ou igual a 18";
      } catch (e) {
        erro = "A idade deve ser um número válido";
      }
    }
    if (erro.isEmpty) {
      if (email.isEmpty || !email.contains("@") || !email.contains(".")) {
        erro = "E-mail inválido";
      } else if (sexoSelecionado == null) {
        erro = "Selecione o sexo";
      } else if (!termosAceitos) {
        erro = "Aceite os termos de uso";
      }
    }

    if (erro.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(erro), backgroundColor: Colors.red),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ConfirmacaoPage(
          nome: nome,
          idade: idadeTexto,
          email: email,
          sexo: sexoSelecionado!,
          termos: termosAceitos,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Cadastro de Usuário"),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Preencha os campos abaixo",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              _buildTextField(nomeController, "Nome", TextInputType.text),
              const SizedBox(height: 15),
              _buildTextField(idadeController, "Idade", TextInputType.number),
              const SizedBox(height: 15),
              _buildTextField(emailController, "E-mail", TextInputType.emailAddress),

              const SizedBox(height: 15),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey),
                ),
                child: DropdownButton<String>(
                  value: sexoSelecionado,
                  hint: const Text("Selecione o Sexo"),
                  isExpanded: true,
                  underline: const SizedBox(),
                  items: ["Masculino", "Feminino", "Outro"].map((String value) {
                    return DropdownMenuItem<String>(value: value, child: Text(value));
                  }).toList(),
                  onChanged: (val) => setState(() => sexoSelecionado = val),
                ),
              ),

              const SizedBox(height: 10),

              Row(
                children: [
                  Checkbox(
                    value: termosAceitos,
                    onChanged: (val) => setState(() => termosAceitos = val!),
                  ),
                  const Text("Aceito os termos de uso"),
                ],
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: _validarECadastrar,
                  child: const Text("Cadastrar", style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, TextInputType type) {
    return TextField(
      controller: controller,
      keyboardType: type,
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        labelText: label,
        hintText: "Digite seu $label",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}