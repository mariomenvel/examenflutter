//Creo la clase Persona
class Persona {
  //Atributos
  String nombre = "Desconocido";
  int edad = 0;

  //Constructor parametrizado
  Persona({required this.nombre, required this.edad});

  //Constuctor por defecto
  Persona.defecto() : nombre = 'Desconocido', edad = 0;

  //Constructor fábrica
  factory Persona.fabrica(int edad) {
    if (edad <= 0) {
      throw ArgumentError("La edad debe ser mayor que cero.");
    }
    return Persona(nombre: "Desconocido", edad: edad);
  }

  //Método para mostrar la información de la persona
  void mostrarInfo() {
    print("Nombre: $nombre, Edad: $edad");
  }
}

//Creo la clase Empleado que hereda de Persona
class Empleado extends Persona {
  //Atributos
  String puesto;
  double salario;

  //Constructor parametrizado
  Empleado({
    required super.nombre,
    required super.edad,
    required this.puesto,
    required this.salario,
  });

  //Método propio para mostrar los detalles del empleado
  void mostrarDetalles() {
    print(
      "Nombre: $nombre, Edad: $edad, Puesto: $puesto, Salario: ${salario.toStringAsFixed(2)}€",
    );
  }

  //Método para determinar el tipo de salario
  String tipoSalario() {
    if (salario < 1200) {
      return ("bajo");
    } else if (salario >= 1200 && salario <= 1700) {
      return ("medio");
    } else {
      return ("alto");
    }
  }

  //Sobrescribo el método mostrarInfo() de la clase Persona
  @override
  void mostrarInfo() {
    super.mostrarInfo();
    print("Puesto: $puesto, Salario: ${salario.toStringAsFixed(2)}€");
    print("Tipo de Salario: ${tipoSalario()}");
  }
}

void main() {
  //Pruebas de la clase Persona
  Persona p1 = Persona(nombre: "Juan", edad: 25);
  p1.mostrarInfo();

  Persona p2 = Persona.defecto();
  p2.mostrarInfo();

  try {
    Persona p3 = Persona.fabrica(30);
    p3.mostrarInfo();

    Persona p4 = Persona.fabrica(-10);
    p4.mostrarInfo();
  } catch (e) {
    print(e);
  }

  //Pruebas de la clase Empleado
  Empleado e1 = Empleado(
    nombre: "Paco",
    edad: 28,
    puesto: "Desarrollador",
    salario: 1500.50,
  );

  e1.mostrarDetalles();
  print(e1.tipoSalario());

  //Creo y cargo una lista de empleados con diferentes datos
  List<Empleado> empleados = [
    Empleado(
      nombre: "Alvaro",
      edad: 18,
      puesto: "Programador",
      salario: 1100.50,
    ),
    Empleado(nombre: "María", edad: 26, puesto: "Diseñadora", salario: 1250.99),
    Empleado(nombre: "Andy", edad: 25, puesto: "Programador", salario: 2000),
    Empleado(nombre: "Alfonso", edad: 25, puesto: "Porgramador", salario: 1600),
    Empleado(
      nombre: "Juan Luis",
      edad: 19,
      puesto: "Programador",
      salario: 1400.30,
    ),
  ];

  //Recorro la lista de empleados y muestro sus detalles y tipo de salario con los métodos mostrarDetalles() y tipoSalario()
  for (Empleado emp in empleados) {
    emp.mostrarDetalles();
    print(emp.tipoSalario());
  }

  //Recorro la lista de empleados y muestro su información  usando el método sobreescrito mostrarInfo()
  for (Empleado emp in empleados) {
    emp.mostrarInfo();
  }
}
