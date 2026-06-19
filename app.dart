void main() {
  List<Vehiculo> vehiculos = [
    Carro("ferrari", "Roma Spider", 2022, "activo", 2),
    Moto("Mt09", "Hyper Naked", 2025, "activo", 890),
  ];
  for (Vehiculo vehiculo in vehiculos) {
    vehiculo.mostrarInfo();
    print('costo del servicio. ${vehiculo.calcularCostoServicio()}');

    if (vehiculo is Carro) {
      print('¿Es familiar?: ${vehiculo.esFamiliar()}');
    }

    if (vehiculo is Moto) {
      print('¿Alta cilindrda?: ${vehiculo.esAltaCilindraje()}');
    }
  }
}

class Vehiculo {
  String? marca;
  String? modelo;
  int? anio;
  String? _estado;

  String get estado => _estado!;

  set estado(String estado) {
    if (estado == 'activo' || estado == 'inactivo') {
      this._estado = estado;
    } else {
      print('Estado no valido. Debe ser "activo" o "inactivo".');
    }
  }

  Vehiculo(this.marca, this.modelo, int anio, String estado) {
    this.anio = anio;
    this.estado = estado;
  }

  void mostrarInfo() {
    print('marca: ${this.marca}');
    print('modelo: ${this.modelo}');
    print('anio: ${this.anio}');
    print('estado: ${this.estado}');
  }

  double calcularCostoServicio() {
    return 0;
  }
}

class Carro extends Vehiculo {
  int? numeroPuertas;

  Carro(String marca, String modelo, int anio, String estado, int numeroPuerta)
    : super(marca, modelo, anio, estado) {
    this.numeroPuertas = numeroPuerta;
  }

  @override
  void mostrarInfo() {
    print('marca: ${this.marca}');
    print('modelo: ${this.modelo}');
    print('anio: ${this.anio}');
    print('estado: ${this.estado}');
    print('numeroPuertas: ${this.numeroPuertas}');
  }

  @override
  double calcularCostoServicio() {
    if (this.estado == 'inactivo') {
      print('Vehiculo no disponible para servicio');
      return 0;
    }
    double costo = 50000;
    if (this.numeroPuertas! > 4) {
      costo += 20000;
    } else {
      costo += 10000;
    }
    if (this.anio! > 10) {
      costo += 15000;
    }
    return costo;
  }

  bool esFamiliar() {
    if (this.numeroPuertas! > 4) {
      return true;
    } else {
      return false;
    }
  }
}

class Moto extends Vehiculo {
  int? cilindraje;

  Moto(String marca, String modelo, int anio, String estado, int cilindraje)
    : super(marca, modelo, anio, estado) {
    this.cilindraje = cilindraje;
  }

  @override
  void mostrarInfo() {
    print('marca: ${this.marca}');
    print('modelo: ${this.modelo}');
    print('anio: ${this.anio}');
    print('estado: ${this.estado}');
    print('cilindraje: ${this.cilindraje}');
  }

  @override
  double calcularCostoServicio() {
    if (this.estado == 'inactivo') {
      print('moto no disponible para servicio');
      return 0;
    }
    double costo = 30000;
    if (this.cilindraje! > 200) {
      costo += 25000;
    } else {
      costo += 10000;
    }
    if (this.anio! > 5) {
      costo += 10000;
    }
    return costo;
  }

  bool esAltaCilindraje() {
    if (this.cilindraje! > 200) {
      return true;
    } else {
      return false;
    }
  }
}
