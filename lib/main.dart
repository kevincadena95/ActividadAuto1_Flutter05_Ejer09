import 'package:material_ui/material_ui.dart';
import 'package:actauto1_05_ejer09/screens/pantallaInicio.dart';


void main() {
  runApp(const Ejercicio9());
}

class Ejercicio9 extends StatelessWidget {
  const Ejercicio9({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => PantallaInicio(),
      },
    );
  }
}