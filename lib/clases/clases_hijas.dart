import '../excepciones/excepciones.dart';
import 'clase_padre.dart';

class EmpleadoAdministrativo extends Empleado {

final double _bonoAdministrativo;

  EmpleadoAdministrativo({required super.nombre,required super.edad,required super.salarioBase,required double bono,}) :
   _bonoAdministrativo = validarBono(bono);

  static double validarBono(double? bono) {
    if(bono == null){
      throw ExceptionBonoInvalido("Solo se permite digitos numericos");
    }
    if (bono < 0) {
      throw ExceptionBonoInvalido("El bono no puede ser una cantidad negativa ");
    }
    return bono;
  }

  double get bonoAdministrativo => _bonoAdministrativo;

  @override
  String tipoEmpleado() => "administrativo";

  @override
  double calcularSalario() => salarioBase + bonoAdministrativo;

  @override
  void mostrarInfo() {
    double total = calcularSalario();

    print("\n -Nombre: $nombre | Edad: $edad | Empleado: ${tipoEmpleado()} ");
    if (bonoAdministrativo == 0) {
      print("\n -Tu salario es de \$$total");
      print("________________________________________________________________________________");
    } else {
      print("\n  -Tu salario es \$$salarioBase, con el bono es: \$$total");
      print("________________________________________________________________________________");
    }
  }
}

class EmpleadoOperativo extends Empleado {

  final int _horasExtras;

  static const double cantidadPorHora = 100;

  EmpleadoOperativo({required super.nombre,required super.edad,required super.salarioBase,required int horasExtras,}) :
   _horasExtras = validarHoras(horasExtras);

  static int validarHoras(int? horasExtras) {
    if(horasExtras == null){
      throw ExceptionHorasInvalidas("Solo se permite digitos numericos");
    }
    if (horasExtras < 0) {
      throw ExceptionHorasInvalidas("Las horas extras no pueden ser negativas");
    }
    if(horasExtras >12){
      throw ExceptionHorasInvalidas("Máximo de horas extras permitido es 12 por jornada");
    }
    return horasExtras;
  }

  int get horasExtras => _horasExtras;

  @override
  String tipoEmpleado() => "operativo";

  @override
  double calcularSalario() => salarioBase + (horasExtras * cantidadPorHora);

  @override
  void mostrarInfo() {
    double total = calcularSalario();

    print("\n -Nombre: $nombre | Edad: $edad | Empleado: ${tipoEmpleado()} ");
    if (horasExtras == 0) {
      print("\n -Tu salario es de \$$salarioBase");
      print("________________________________________________________________________________");
    } else {
      print("\n -Tu salario base es \$$salarioBase, con el pago extra por hora es \$$total",);
      print("________________________________________________________________________________");
    }
  }
}

class EmpleadoGerente extends Empleado {

  final double _porcentajeComision;

  EmpleadoGerente({required super.nombre,required super.edad,required super.salarioBase,required double porcentajeComision,}) :
   _porcentajeComision = evaluarComision(porcentajeComision);

  static double evaluarComision(double? comision) {
    if(comision == null){
      throw ExceptionComisionInvalida("Solo se permite digitos numericos");
    }
    if (comision < 0 ) {
      throw ExceptionComisionInvalida("El porcentaje de comisión no puede ser menor a 0%");
      
    }if(comision > 100){
      throw ExceptionComisionInvalida("La comisión no puede ser mayor al 100%");
    }
    return comision;
  }

  double get porcentajeComision => _porcentajeComision;

  @override
  String tipoEmpleado() => "Gerente";

  @override
  double calcularSalario() => salarioBase + (salarioBase * (porcentajeComision / 100));

  @override
  void mostrarInfo() {
    double total = calcularSalario();
      print("\n -Nombre: $nombre | Edad: $edad | Empleado: ${tipoEmpleado()} ");
    if (porcentajeComision == 0) {
      print("\n -Tu salario es \$$total");
    }
      print("\n -Tu salario base es \$$salarioBase, con el extra de la comision es \$$total");
      print("________________________________________________________________________________");
  }
}
