void main() {}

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

  void mostrarInfo() {}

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
    print('estado: ${this._estado}');
    print('numeroPuertas: ${this.numeroPuertas}');
  }

  @override
  double calcularCostoServicio() {
    if (this._estado == 'inactivo') {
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
