import 'package:material_ui/material_ui.dart';
import 'package:actauto1_05_ejer09/screens/pantallaResultado.dart';

class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    String texto = "";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculadora de fechas"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text("Ingrese su fecha de nacimiento:"),
            const SizedBox(height: 10),

            Form(
              key: formKey,
              child: TextFormField(
                maxLength: 10,
                keyboardType: TextInputType.datetime,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "dd/mm/aaaa",
                ),
                onSaved: (valor) {
                  texto = valor ?? "";
                },
              ),
            ),
            
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                formKey.currentState!.save();
                validarFecha(texto, context);
              },
              child: const Text("Calcular"),
            ),
          ],
        ),
      ),
    );
  }

  void validarFecha(String texto, BuildContext context) {
    texto = texto.trim();

    if (!RegExp(r'^\d{2}/\d{2}/\d{4}$').hasMatch(texto)) {
      mostrarError(context, "Ingrese la fecha en formato dd/mm/aaaa.");
      return;
    }

    List<String> partes = texto.split('/');

    int dia = int.parse(partes[0]);
    int mes = int.parse(partes[1]);
    int anio = int.parse(partes[2]);

    if (anio < 1 || mes < 1 || mes > 12) {
      mostrarError(context, "La fecha ingresada no es válida.");
      return;
    }

    int maxDias = diasDelMes(anio, mes);

    if (dia < 1 || dia > maxDias) {
      mostrarError(context, "El día no corresponde al mes ingresado.");
      return;
    }

    DateTime fecha = DateTime(anio, mes, dia);
    DateTime hoy = DateTime.now();

    if (fecha.isAfter(DateTime(hoy.year, hoy.month, hoy.day))) {
      mostrarError(context, "La fecha de nacimiento no puede ser futura.");
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PantallaResultados(
          fechaNacimiento: fecha,
        ),
      ),
    );
  }

  bool esBisiesto(int anio) {
    return anio % 4 == 0 &&
        (anio % 100 != 0 || anio % 400 == 0);
  }

  int diasDelMes(int anio, int mes) {
    if (mes == 2) {
      return esBisiesto(anio) ? 29 : 28;
    }

    if (mes == 4 || mes == 6 || mes == 9 || mes == 11) {
      return 30;
    }

    return 31;
  }

  void mostrarError(BuildContext context, String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensaje)),
    );
  }
}