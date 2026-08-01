import 'package:flutter/material.dart';

class Botao extends StatelessWidget {
  VoidCallback apertar;
  String texto;
  Color cordotexto;
  Color corBotao;

  Botao({
    required this.apertar,
    required this.corBotao,
    required this.cordotexto,
    required this.texto,
  });
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: corBotao, // Cor de fundo
        foregroundColor: cordotexto,
        elevation: 6, // Profundidade da sombra
        shadowColor: Colors.indigo.withOpacity(0.4), // Sombra colorida suave
        padding: const EdgeInsets.symmetric(
          horizontal: 32,
          vertical: 16,
        ), // Mais espaço interno
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12), // Cantos arredondados
        ), // Cor do texto
      ),
      onPressed: apertar,
      child: Text(texto, style: TextStyle(color: cordotexto)),
    );
  }
}
