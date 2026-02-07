import 'package:flutter/material.dart';

class Button extends StatelessWidget {
  static const DARK = Color.fromRGBO(82, 82, 82, 1);
  static const DEFAULT = Color.fromRGBO(112, 112, 112, 1);
  static const OPERATION= Color.fromRGBO(252, 123, 3, 1);


  final String text;
  final bool big;
  final Color color;
  final void Function(String) cb;

  Button({
    required this.text,
    this.big = false,
    this.color = DEFAULT,
    required this.cb,

    });

  Button.big({
    required this.text,
    this.big = true,
    this.color = DEFAULT,
    required this.cb,


    });

  Button.operation({
    required this.text,
    this.big = false,
    this.color = OPERATION,
    required this.cb,


    });

  @override
Widget build(BuildContext context) {
  return Expanded(
    flex: big ? 2 : 1,
    child: ElevatedButton(
      onPressed:() => cb (text),
      style: ElevatedButton.styleFrom(
        backgroundColor: color, // Deixa o fundo cinza
        foregroundColor: Colors.white, // Cor do texto/ícone
        elevation: 0, // Remove a sombra para o cinza ficar "plano"
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.zero, // Remove bordas arredondadas se quiser um bloco sólido
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w200,
        ),
      ),
    ),
  );
}
}