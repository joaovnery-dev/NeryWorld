import 'package:flutter/material.dart';
import 'package:nery_world/Firebase/FireAuth.dart';
import 'package:nery_world/Reutilizaveis/TextField.dart';
import 'package:nery_world/Reutilizaveis/botao.dart';
import 'package:nery_world/Telas/Home.dart';

class Registro extends StatefulWidget {
  const Registro({super.key});

  @override
  State<Registro> createState() => _RegistroState();
}

class _RegistroState extends State<Registro> {
  AuthService auth = AuthService();
  TextEditingController emailController = TextEditingController();
  TextEditingController senhaController = TextEditingController();
  TextEditingController nomeController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 0, 0, 0),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: IconButton(
                icon: Icon(
                  Icons.arrow_back,
                  color: const Color.fromARGB(255, 255, 0, 0),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
            Image.asset('lib/Imagens/N_imagem.png'),
            SizedBox(height: 20.0),
            Text(
              'Tela de Registro',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20.0),
            Texto(
              dica: "Nome",
              corFundo: Colors.white,
              controlador: nomeController,
              corTexto: Colors.black,
            ),
            SizedBox(height: 20.0),
            Texto(
              dica: "Email",
              corFundo: Colors.white,
              controlador: emailController,
              corTexto: Colors.black,
            ),
            SizedBox(height: 20.0),
            Texto(
              dica: "Senha",
              corFundo: Colors.white,
              controlador: senhaController,
              corTexto: Colors.black,
            ),
            SizedBox(height: 20.0),
            Botao(
              apertar: () async {
                final user = await auth.registro(
                  emailController
                      .text, // Substitua pelo valor do campo de email
                  senhaController
                      .text, // Substitua pelo valor do campo de senha
                  nomeController.text, // Substitua pelo valor do campo de nome
                );
                if (user == null) {
                  // Registro bem-sucedido, redirecionar para a tela principaSca
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Registro bem-sucedido!'),
                      backgroundColor: Colors.green,
                    ),
                  );
                  Future.delayed(Duration(seconds: 2), () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Home()),
                    );
                  });
                } else {
                  // Exibir mensagem de erro
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text('Erro'),
                      content: Text(user),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text('OK'),
                        ),
                      ],
                    ),
                  );
                }
              },
              corBotao: Colors.indigo,
              cordotexto: Colors.white,
              texto: "Cadastrar",
            ),
          ],
        ),
      ),
    );
  }
}
