import 'dart:io';
import '../lib/clases/clase_padre.dart';
import '../lib/clases/clases_hijas.dart';


void main() {

  List<Empleado> empleados = [];

  bool salir = false;

  while (!salir) {
    try {
      print("\n===REGISTRO DE EMPLEADOS===\n");

      print("1: Administrativo | 2: Operativo | 3: Gerente | 4: Generar reporte | 5: salir");

      stdout.write("\n ingrese una opcion: ");
      String opcion = stdin.readLineSync()!;

      switch (opcion) {
        case "1":

           stdout.write("\n Nombre: ");
          String nombre = Empleado.validarNombre(stdin.readLineSync()!);
          
          stdout.write(" Edad: ");
        
          int edad = Empleado.validarEdad(int.tryParse(stdin.readLineSync()!));

          stdout.write(" Salario Base: ");
          double salarioBase = Empleado.validarSalario(double.tryParse(stdin.readLineSync()!) );

          stdout.write(" Ingrese el bono del empleado $nombre: ");
          double bono =EmpleadoAdministrativo.validarBono(double.tryParse(stdin.readLineSync()!));

          empleados.add(EmpleadoAdministrativo(nombre: nombre,edad: edad,salarioBase: salarioBase,bono: bono));
          print("\n Empleado administrativo registrado...");
          break;

        case "2":
              stdout.write("\n Nombre: ");
          String nombre = Empleado.validarNombre(stdin.readLineSync()!);
          
          stdout.write(" Edad: ");
          int edad = Empleado.validarEdad(int.tryParse(stdin.readLineSync()!));

          stdout.write(" Salario Base: ");
          double salarioBase = Empleado.validarSalario(double.tryParse(stdin.readLineSync()!));

          stdout.write(" Ingrese cuantas horas extra trabajo el empleado $nombre (pago por hora + \$100): ");
          int horasExtras = EmpleadoOperativo.validarHoras(int.tryParse(stdin.readLineSync()!));

          empleados.add(EmpleadoOperativo(nombre: nombre,edad: edad,salarioBase: salarioBase,horasExtras: horasExtras));
          print("\n Empleado operativo registrado...");
          break;

        case "3":

           stdout.write("\n Nombre: ");
          String nombre = Empleado.validarNombre(stdin.readLineSync()!);
          
          stdout.write(" Edad: ");
          int edad = Empleado.validarEdad(int.tryParse(stdin.readLineSync()!));

          stdout.write(" Salario Base: ");
          double salarioBase = Empleado.validarSalario(double.tryParse(stdin.readLineSync()!));

          stdout.write(" Ingrese el porcentaje de comision del empleado $nombre (ej: 10 = 10%): ");
          double porcentajeComision = EmpleadoGerente.evaluarComision(double.tryParse(stdin.readLineSync()!));
          
          empleados.add(EmpleadoGerente(nombre: nombre,edad: edad,salarioBase: salarioBase,porcentajeComision: porcentajeComision));
          print("\n Empleado gerente registrado...");
          break;

        case "4":

          if (empleados.isEmpty) {
            print("\n\n\n\n\n\n\nNo hay reportes todavia...");
          } else {
            print("\n Empleados:");
            print("________________________________________________________________________________");

            double salarioMasAlto = 0;
            double nomina = 0;
            
            Empleado? mejorPagado;

            for (var emp in empleados) {
              emp.mostrarInfo();

              double salarioActual = emp.calcularSalario();
              nomina += salarioActual;

              if (salarioActual > salarioMasAlto) {
                salarioMasAlto = salarioActual;
                mejorPagado = emp;
              }
            }
            print("\n        ^\n        |\n\n     Empleados");
            print("\n\n REPORTE DEL DIA");
            print("\n -La nomina es de: \$$nomina, con un salario promedio de: \$${(nomina / empleados.length).toStringAsFixed(2)}");

            if (mejorPagado != null) {
              print(" -Empleado con mayor salario: ${mejorPagado.nombre} con \$$salarioMasAlto");
              print("________________________________________________________________________________");
            }
          }
          break;

        case "5":

          print(" Saliendo...");
          salir = true;
          break;
          
        default:
          print("\n opcion invalida");
          break;
      }
    } catch (e) {
      print(e);
    }
  }
}
