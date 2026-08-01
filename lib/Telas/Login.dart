import 'package:flutter/material.dart';
import 'package:nery_world/Reutilizaveis/TextField.dart';

class Login extends StatefulWidget {
  State<Login> createState() => LoginState();
}

class LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 0, 0, 0),
      body: Padding(
        padding: EdgeInsets.all(16.0),

        child: Center(
          child: Column(
            children: [
              Image.asset('lib/Imagens/N_imagem.png'),
              SizedBox(height: 60.0),
              Texto(
                dica: "Email",
                corFundo: Colors.white,
                controlador: emailController,
                corTexto: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
