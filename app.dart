void main() {}

class Vehiculo {
  String? marca;
  String? modelo;
  int? anio;
  String? _estado;

  Vehiculo(this.marca, this.modelo, int anio, String estado) {
    this.anio = anio;
    this._estado = estado;
  }

  void mostrarInfo() {}

  double calcularCostoServicio() {}
}
