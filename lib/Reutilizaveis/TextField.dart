import 'package:flutter/material.dart';

class Texto extends StatefulWidget {
  final String dica;
  Color corFundo;
  Color corTexto;
  TextEditingController controlador;

  Texto({
    required this.dica,
    required this.corFundo,
    required this.controlador,
    required this.corTexto,
  });
  @override
  State<Texto> createState() => TextoState();
}

class TextoState extends State<Texto> {
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controlador,
      style: TextStyle(color: widget.corTexto),

      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            30.0,
          ), // Valor alto para tornar bem circular
          borderSide:
              BorderSide.none, // Remove a borda padrão se quiser apenas o fundo
        ),

        // Opcional: Mantém o arredondamento quando clicado
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30.0),
        ),

        // Opcional: Mantém o arredondamento quando desabilitado
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30.0),
          borderSide: BorderSide(color: Colors.transparent),
        ),
        labelText: widget.dica,
        filled: true,
        fillColor: widget.corFundo,
      ),
    );
  }
}
