
import '../excepciones/excepciones.dart';

abstract class Empleado {

  final String _nombre;
  final int _edad;
  final double _salarioBase;

  Empleado({required String nombre,required int edad,required double salarioBase,}) :
   _edad = validarEdad(edad),
   _salarioBase = validarSalario(salarioBase),
   _nombre = validarNombre(nombre);

  static String validarNombre(String nombre) {
    if (nombre.trim().isEmpty ) {
      throw ExceptionNombreInvalido("Nombre vacio");
    }
    if(nombre.contains(RegExp(r'\d'))){
      throw ExceptionNombreInvalido("No se permite digitos numericos");
    }
    if(nombre.length <2){
      throw ExceptionNombreInvalido("Nombre demasiado corto");
    }
    return nombre;
  }

  static double validarSalario(double? salario) {
    if(salario == null){
      throw ExceptionSalarioInvalido("Solo se permite digitos numericos");
    }
    if (salario <= 0) {
      throw ExceptionSalarioInvalido("Salario invalido\n");
    }
    if(salario<100){
      throw ExceptionSalarioInvalido("El salario minimo es de \$100");
    }
    return salario;
  }

  static int validarEdad(int? edad) {
   if(edad == null){
    throw ExceptionEdadInvalida("Solo se permite digitos numericos");
   }
     if(edad<=0){
      throw ExceptionEdadInvalida("Edad invalida");
    }
    if (edad >0 && edad <=17) {
      throw ExceptionEdadInvalida("Se necesita tener minimo 18 años\n");
    }
    if(edad >100){
      throw ExceptionEdadInvalida("La edad no puede ser mayor de 100 años");
    }
   
    return edad;
  }

  String get nombre => _nombre;
  int get edad => _edad;
  double get salarioBase => _salarioBase;

  double calcularSalario();

  void mostrarInfo();

  String tipoEmpleado();
}