import 'package:material_ui/material_ui.dart';

class PantallaResultados extends StatelessWidget {
  final DateTime fechaNacimiento;

  const PantallaResultados({
    super.key,
    required this.fechaNacimiento,
  });

  @override
  Widget build(BuildContext context) {

    final ahora = DateTime.now();
    final hoy = DateTime(ahora.year, ahora.month, ahora.day);

    final edad = calcularEdad(fechaNacimiento, hoy);
    final diasCumple = calcularDiasCumple(fechaNacimiento, hoy);

    final diaZeller = calcularDiaZeller(fechaNacimiento);
    final diaDateTime = calcularDiaDateTime(fechaNacimiento);

    final signo = calcularSigno(fechaNacimiento);
    final estacion = calcularEstacion(fechaNacimiento);
    final bisiestos = contarBisiestos(fechaNacimiento, hoy);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Información de nacimiento"),
        ),
        body: TabBarView(
          children: [
            vistaEdad(edad, diasCumple),
            vistaCalendario(diaZeller, diaDateTime),
            vistaCuriosidades(signo, estacion, bisiestos),
          ],
        ),
        bottomNavigationBar: const Material(
          child: TabBar(
            tabs: [
              Tab(text: "Edad"),
              Tab(text: "Calendario"),
              Tab(text: "Curiosidades"),
            ],
          ),
        ),
      ),
    );
  }

  Widget vistaEdad(List<int> edad, int diasCumple) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        dato(
          "Edad exacta",
          "${edad[0]} años, ${edad[1]} meses y ${edad[2]} días",
        ),
        dato(
          "Próximo cumpleaños",
          "Faltan $diasCumple días",
        ),
      ],
    );
  }

  Widget vistaCalendario(String zeller, String dateTime) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        dato("Día según Zeller", zeller),
        dato("Día según DateTime.weekday", dateTime),
      ],
    );
  }

  Widget vistaCuriosidades(String signo, String estacion, int bisiestos) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        dato("Signo zodiacal", signo),
        dato("Estación del año", estacion),
        dato("Años bisiestos vividos", "$bisiestos"),
      ],
    );
  }

  Widget dato(String titulo, String valor) {
    return ListTile(
      title: Text(titulo),
      subtitle: Text(valor),
    );
  }

  List<int> calcularEdad(DateTime nacimiento, DateTime hoy) {
    int anios = hoy.year - nacimiento.year;

    DateTime cumpleEsteAnio = fechaEnAnio(nacimiento, hoy.year);

    if (hoy.isBefore(cumpleEsteAnio)) {
      anios--;
    }

    DateTime ultimoCumple = fechaEnAnio(
      nacimiento,
      nacimiento.year + anios,
    );

    int meses = 0;

    while (meses < 11 &&
        !sumarMeses(ultimoCumple, meses + 1).isAfter(hoy)) {
      meses++;
    }

    DateTime fechaBase = sumarMeses(ultimoCumple, meses);
    int dias = hoy.difference(fechaBase).inDays;

    return [anios, meses, dias];
  }

  int calcularDiasCumple(DateTime nacimiento, DateTime hoy) {
    DateTime proximo = fechaEnAnio(nacimiento, hoy.year);

    if (proximo.isBefore(hoy)) {
      proximo = fechaEnAnio(nacimiento, hoy.year + 1);
    }

    return proximo.difference(hoy).inDays;
  }

  DateTime fechaEnAnio(DateTime fecha, int anio) {
    int dia = fecha.day;
    int maxDias = DateTime(anio, fecha.month + 1, 0).day;

    if (dia > maxDias) dia = maxDias;

    return DateTime(anio, fecha.month, dia);
  }

  DateTime sumarMeses(DateTime fecha, int cantidad) {
    int total = fecha.year * 12 + fecha.month - 1 + cantidad;
    int anio = total ~/ 12;
    int mes = total % 12 + 1;

    int dia = fecha.day;
    int maxDias = DateTime(anio, mes + 1, 0).day;

    if (dia > maxDias) dia = maxDias;

    return DateTime(anio, mes, dia);
  }

  String calcularDiaZeller(DateTime fecha) {
    int dia = fecha.day;
    int mes = fecha.month;
    int anio = fecha.year;

    if (mes == 1 || mes == 2) {
      mes += 12;
      anio--;
    }

    int K = anio % 100;
    int J = anio ~/ 100;

    int h = (dia +
            (13 * (mes + 1)) ~/ 5 +
            K +
            K ~/ 4 +
            J ~/ 4 +
            5 * J) %
        7;

    List<String> dias = [
      "Sábado",
      "Domingo",
      "Lunes",
      "Martes",
      "Miércoles",
      "Jueves",
      "Viernes",
    ];

    return dias[h];
  }

  String calcularDiaDateTime(DateTime fecha) {
    List<String> dias = [
      "Lunes",
      "Martes",
      "Miércoles",
      "Jueves",
      "Viernes",
      "Sábado",
      "Domingo",
    ];

    return dias[fecha.weekday - 1];
  }

  String calcularSigno(DateTime fecha) {
    int dia = fecha.day;
    int mes = fecha.month;

    if ((mes == 12 && dia >= 22) || (mes == 1 && dia <= 19)) {
      return "Capricornio";
    } else if ((mes == 1 && dia >= 20) || (mes == 2 && dia <= 18)) {
      return "Acuario";
    } else if ((mes == 2 && dia >= 19) || (mes == 3 && dia <= 20)) {
      return "Piscis";
    } else if ((mes == 3 && dia >= 21) || (mes == 4 && dia <= 19)) {
      return "Aries";
    } else if ((mes == 4 && dia >= 20) || (mes == 5 && dia <= 20)) {
      return "Tauro";
    } else if ((mes == 5 && dia >= 21) || (mes == 6 && dia <= 20)) {
      return "Géminis";
    } else if ((mes == 6 && dia >= 21) || (mes == 7 && dia <= 22)) {
      return "Cáncer";
    } else if ((mes == 7 && dia >= 23) || (mes == 8 && dia <= 22)) {
      return "Leo";
    } else if ((mes == 8 && dia >= 23) || (mes == 9 && dia <= 22)) {
      return "Virgo";
    } else if ((mes == 9 && dia >= 23) || (mes == 10 && dia <= 22)) {
      return "Libra";
    } else if ((mes == 10 && dia >= 23) || (mes == 11 && dia <= 21)) {
      return "Escorpio";
    } else {
      return "Sagitario";
    }
  }

  String calcularEstacion(DateTime fecha) {
    int dia = fecha.day;
    int mes = fecha.month;

    if ((mes == 3 && dia >= 21) ||
        mes == 4 ||
        mes == 5 ||
        (mes == 6 && dia <= 20)) {
      return "Primavera";
    } else if ((mes == 6 && dia >= 21) ||
        mes == 7 ||
        mes == 8 ||
        (mes == 9 && dia <= 22)) {
      return "Verano";
    } else if ((mes == 9 && dia >= 23) ||
        mes == 10 ||
        mes == 11 ||
        (mes == 12 && dia <= 20)) {
      return "Otoño";
    }

    return "Invierno";
  }

  int contarBisiestos(DateTime nacimiento, DateTime hoy) {
    int cantidad = 0;

    for (int anio = nacimiento.year; anio <= hoy.year; anio++) {
      if (esBisiesto(anio)) {
        DateTime diaBisiesto = DateTime(anio, 2, 29);

        if (!diaBisiesto.isBefore(nacimiento) &&
            !diaBisiesto.isAfter(hoy)) {
          cantidad++;
        }
      }
    }

    return cantidad;
  }

  bool esBisiesto(int anio) {
    return anio % 4 == 0 &&
        (anio % 100 != 0 || anio % 400 == 0);
  }
}