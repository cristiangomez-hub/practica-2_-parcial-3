//EXCEPCIONES DE EMPLEADO
class ExceptionNombreInvalido implements Exception{
String mensaje;

ExceptionNombreInvalido(this.mensaje);

String toString(){
return "ExceptionNombreInvalido $mensaje";


}
}
class ExceptionEdadInvalida implements Exception{

String mensaje;

ExceptionEdadInvalida(this.mensaje);

String toString(){
return "ExceptionEdadInvalido $mensaje";


}
}

class ExceptionSalarioInvalido implements Exception{
String mensaje;

ExceptionSalarioInvalido(this.mensaje);

String toString(){
return "ExceptionSalarioInvalido $mensaje";


}
}
//empleado Administrativo
class ExceptionBonoInvalido implements Exception{
  String mensaje;

ExceptionBonoInvalido(this.mensaje);

String toString(){
return "ExceptionBonoInvalido $mensaje";

}
}

//empleado operativo
class ExceptionHorasInvalidas implements Exception{
  String mensaje;

ExceptionHorasInvalidas(this.mensaje);

String toString(){
return "ExceptionHorasInvalidas $mensaje";

}
  
}

//empleado Gerente
class ExceptionComisionInvalida{
String mensaje;

ExceptionComisionInvalida(this.mensaje);

String toString(){
return "ExceptionComisionInvalida $mensaje";

}


}