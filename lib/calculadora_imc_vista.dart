import 'package:flutter/material.dart';

class CalculadoraImcVista extends StatefulWidget {
  //Creamos la clase CalculadoraImcVista la cual hereda de StatefulWidget para poder crear widgets
  const CalculadoraImcVista({super.key}); //Definimos el constructor de la clase

  @override
  State<StatefulWidget> createState() => _CalculadoraState(); //Definimos la variable la cual nos va ah guardar loes estados (_CalculadoraState)
}

class _CalculadoraState extends State<CalculadoraImcVista> {
  //Por medio de esta clase vamos ah almacenar todos los datos que vamos ah construir
  //Controladores
  final _pesoControlador = TextEditingController(); //Controladores para el peso
  final _alturaControlador =
      TextEditingController(); //Controladores para la altura

  //Variables para los resultados
  String _resultadoIMC = "";
  String _categoria = "";

  void _CalcularIMC() {
    //Hacemos las respectivas validaciones antes de entrar ah calcular//
    //Validacion si los campos estan vacios:

    if (_pesoControlador.text.isEmpty && _alturaControlador.text.isEmpty) {
      //Si los dos estan vacios se registrara un error pidiendo el peso y la altura
      setState(() {
        _resultadoIMC = "Error: Ingresa el peso y la altura";
        _categoria = "";
      });
      return;
    }

    if (_pesoControlador.text.isEmpty) {
      setState(() {
        _resultadoIMC = "Error: Ingresa el peso";
        _categoria = "";
      });
      return;
    }

    if (_alturaControlador.text.isEmpty) {
      setState(() {
        _resultadoIMC = "Error: ingresa la altura";
        _categoria = "";
      });
      return;
    }

    //Validacion de SOLO numeros
    double? peso = double.tryParse(
      _pesoControlador.text,
    ); //Asignamos esta variable para poder convertir el texto que se ingrese ah un numero (asignara null si no se puede convertir)
    double? altura = double.tryParse(
      _alturaControlador.text,
    ); //Asignamos esta variable para poder convertir el texto que se ingrese ah un numero (asignara null si no se puede convertir)

    if (peso == null && altura == null) {
      setState(() {
        _resultadoIMC = "Error: Ingresa un peso y una altura valida";
        _categoria = "";
      });
      return; //Retornamos para que el sistema verifique que no es un dato nulo (asi se evita que el sistema NO calcule valores nulos)
    }

    if (peso == null) {
      setState(() {
        _resultadoIMC = "Error: Ingresa un peso valido";
        _categoria = "";
      });
      return; //Retornamos para que el sistema verifique que no es un dato nulo (asi se evita que el sistema NO calcule valores nulos)
    }

    if (altura == null) {
      setState(() {
        _resultadoIMC = "Error: Ingresa una altura valida";
        _categoria = "";
      });
      return; //Retornamos para que el sistema verifique que no es un dato nulo (asi se evita que el sistema NO calcule valores nulos)
    }

    //Validacion de los valores positivos
    if (peso <= 0 && altura <= 0) {
      setState(() {
        _resultadoIMC =
            "Error: ingresa una altura y un peso con valores positivos";
        _categoria = "";
      });
      return; //Retornamos para que el sistema verifique que no es un dato nulo (asi se evita que el sistema NO calcule valores nulos)
    }

    if (peso <= 0) {
      setState(() {
        _resultadoIMC = "Error: El peso debe ser mayor a 0";
        _categoria = "";
      });
      return; //Retornamos para que el sistema verifique que no es un dato nulo (asi se evita que el sistema NO calcule valores nulos)
    }

    if (altura <= 0) {
      setState(() {
        _resultadoIMC = "Error: La altura debe ser mayor a 0 ";
        _categoria = "";
      });
      return; //Retornamos para que el sistema verifique que no es un dato nulo (asi se evita que el sistema NO calcule valores nulos)
    }

    //Hacemos el calculo con la respectiva formula
    double imc = peso / (altura * altura);

    //Variable para revisar la categoria//
    String categoria;

    //Logica para determinar la categoria
    if (imc < 18.5) {
      categoria = "Bajo peso";
    } else if (imc >= 18.5 && imc < 25) {
      categoria = "Peso normal";
    } else if (imc >= 25 && imc < 30) {
      categoria = "Sobrepeso";
    } else {
      categoria = "Obesidad";
    }

    //Actualizamos la UI (indicando el IMC)
    setState(() {
      _resultadoIMC =
          "Tu IMC es: ${imc.toStringAsFixed(2)}"; //Ponemos en pantalla el valor del IMC con los primeros dos valores despues del decimal
      _categoria = "Categoria: ${categoria}"; //Ponemos en pantalla la categoria
    });
  }

  //Creacion de la interfaz
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        //Construimos el AppBar requerido
        title: const Text(
          "Calculadora de IMC",
        ), //Definimos el titulo de nuestro AppBar
        centerTitle: true, //Centramos el titulo
      ),
      body: SingleChildScrollView(
        //Definimos el body como SingleChildScrollView
        child: Form(
          //Definimos el Form como un child
          child: Column(
            children: [
              //Instrucciones para el usuario
              const Text(
                "Ingresa tu peso y altura para calcular tu IMC.", //Texto que vera el usuario en el appbar
                style: TextStyle(fontSize: 20), //Estilo del texto (tamaño20)
                textAlign: TextAlign.justify, //Aliniacion del texto (centrado)
              ),

              const SizedBox(
                //Creamos el SizedBox solicitado
                height: 20,
              ),

              TextFormField(
                controller:
                    _pesoControlador, //Asignamos el controlador para guardar la informacion que administrara el usuario
                keyboardType: TextInputType
                    .number, //Asignamos esta variable para que solo podamos poner numeros en los datos
                decoration: const InputDecoration(
                  //Decoracion del boton
                  labelText:
                      "Ingrese el peso (kg)", //Texto del boton ("Ingrese el peso (kg)")
                  border: OutlineInputBorder(), //Boton en border
                  prefixIcon: Icon(Icons.fitness_center), //Icono de la pesa
                ),
                //Validaciones para el boton peso
              ),

              const SizedBox(
                //Creamos el SizedBox solicitado
                height: 20,
              ),

              TextFormField(
                controller:
                    _alturaControlador, //Asignamos el controlador para guardar la informacion que administrara el usuario
                keyboardType: TextInputType
                    .number, //Asignamos esta variable para que solo podamos poner numeros en los datos
                decoration: const InputDecoration(
                  //Decoracion del boton
                  labelText:
                      "Ingrese la altura (m)", //Texto del boton ("Ingrese la altura (m)")
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.height), //Icono de la flecha
                ),
              ),

              const SizedBox(
                //Creamos el SizedBox solicitado
                height: 20,
              ),

              ElevatedButton(
                onPressed:
                    _CalcularIMC, //Llamamos al metodo que vamos ah ejecutar
                child: const Text(
                  "Calcular IMC",
                ), //Ponemos el texto que queremos mostrar
              ),

              const SizedBox(
                //Creamos el SizedBox solicitado
                height: 20,
              ),

              Text(_resultadoIMC, style: TextStyle(fontSize: 30)),

              const SizedBox(height: 20),

              Text(_categoria, style: TextStyle(fontSize: 30)),
            ],
          ),
        ),
      ),
    );
  }
}
