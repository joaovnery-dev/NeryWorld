import 'package:flutter/material.dart';
import 'package:nery_world/Reutilizaveis/TextField.dart';
import 'package:nery_world/Firebase/FireAuth.dart';
import 'package:nery_world/Reutilizaveis/botao.dart';
import 'package:nery_world/Telas/Home.dart';
import 'package:nery_world/Telas/TelaRegistro.dart';

class Login extends StatefulWidget {
  State<Login> createState() => LoginState();
}

class LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    TextEditingController senhaController = TextEditingController();
    AuthService auth = AuthService();
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 0, 0, 0),
      body: Padding(
        padding: EdgeInsets.all(16.0),

        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Image.asset('lib/Imagens/N_imagem.png'),
              SizedBox(height: 60.0),
              Texto(
                dica: "Email",
                corFundo: Colors.white,
                controlador: emailController,
                corTexto: Colors.black,
              ),
              SizedBox(height: 40.0),

              Texto(
                dica: "Senha",
                corFundo: Colors.white,
                controlador: senhaController,
                corTexto: Colors.black,
              ),

              SizedBox(height: 40.0),

              Botao(
                apertar: () async {
                  String? resultado = await auth.login(
                    emailController.text,
                    senhaController.text,
                  );
                  if (resultado == null) {
                    // Login bem-sucedido, redirecionar para a tela principal
                    await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Home()),
                    );
                  } else {
                    // Exibir mensagem de erro
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text('Erro'),
                        content: Text(resultado),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text('OK'),
                          ),
                        ],
                      ),
                    );
                  }
                },
                corBotao: Colors.indigo,
                cordotexto: Colors.white,
                texto: "Entrar",
              ),
              SizedBox(height: 20.0),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Registro()),
                  );
                },
                child: Text(
                  'Não tem uma conta? Cadastre-se',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
