import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/calculator.dart';

void main() {
  // 1. OBRIGATÓRIO: Garante que o Flutter carregue antes de travar a orientação
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Trava o app para ficar só "em pé"
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  // 3. Inicia o App
  runApp(Calculator());
}