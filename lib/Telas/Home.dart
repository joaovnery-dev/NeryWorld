import 'package:flutter/material.dart';
import 'package:nery_world/Firebase/FireAuth.dart';
import 'package:nery_world/Reutilizaveis/botao.dart';
import 'package:nery_world/Telas/Mapa.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  AuthService _auth = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 0, 0, 0),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,

              children: [
                Image.asset('lib/Imagens/N_imagem.png'),
                SizedBox(height: 60.0),

                Text(
                  'Bem-vindo, ${_auth.fire.currentUser?.displayName ?? "Usuário"}!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 40),
                Text(
                  "Deseja ver sua localização no mapa?",
                  style: TextStyle(fontSize: 30, color: Colors.white),
                ),
                Text(
                  "  Clique no botão a baixo  ",
                  style: TextStyle(fontSize: 30, color: Colors.white),
                ),

                Botao(
                  apertar: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Mapa()),
                    );
                  },
                  corBotao: Colors.white,
                  cordotexto: Colors.black,
                  texto: "Ver mapa",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
