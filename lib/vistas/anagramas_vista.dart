import 'package:flutter/material.dart';     //Importa el paquete de Material Design de Flutter, que nos permite usar widgets

class AnagramaVista extends StatefulWidget {   //Creacion de la clase Anagramavista
  const AnagramaVista({super.key});


@override
State<AnagramaVista> createState() => _AnagramaVistaState();   //devuelve el estado que controlará la lógica de la vista
}

class _AnagramaVistaState extends State<AnagramaVista> {     //Capturamos lo que escribe el usuario en los dos TextField
  final _txtPalabra1 = TextEditingController();
  final _txtPalabra2 = TextEditingController();
  String _resultado = "";        //Variable tipo String donde guardamos el mensaje final

  void _verificarAnagrama() {      //función principal de la lógica - .text obtiene el valor escrito en cada TextField - .trim() elimina espacios al inicio y al final
    final palabra1 = _txtPalabra1.text.trim();
    final palabra2 = _txtPalabra2.text.trim();

    if (palabra1.isEmpty || palabra2.isEmpty) {     //Validación: Si alguno de los campos está vacío se muestra el mensaje
      setState(() {                  //actualiza la interfaz con el nuevo valor de _resultado
        _resultado = "Por favor, escribe ambas palabras o frases.";
      });
      return;
    }

    // Normalizar texto
    String normalizar(String texto) {      //Función interna para limpiar el texto
      return texto.toLowerCase()           //.toLowerCase(): pasa todo a minúsculas
          .replaceAll(RegExp(r'[^a-záéíóúüñ]'), "")        //expresión regular para eliminar todo lo que no sea letra (espacios, comas, puntos, etc.)
          .replaceAll("á", "a")
          .replaceAll("é", "e")
          .replaceAll("í", "i")
          .replaceAll("ó", "o")             //reemplaza vocales con tilde por vocales normales
          .replaceAll("ú", "u")
          .replaceAll("ü", "u");
    }

    final frase1 = normalizar(palabra1).split('')..sort();       //normalizar(...): limpiamos ambas entradas - .split(''): convierte la palabra en una lista de letras - ..sort(): ordena las letras alfabéticamente.
    final frase2 = normalizar(palabra2).split('')..sort();

    setState(() {               //setState: refresca la pantalla para mostrar el nuevo resultado
      if (frase1.join() == frase2.join()) {          //.join(): vuelve a unir la lista en un string.Se comparan las dos frases ya ordenadas
        _resultado = "Son anagramas";
      } else {
        _resultado = "No son anagramas";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(                     //Scaffold: estructura básica de la pantalla
      appBar: AppBar(                   //AppBar: barra superior de la aplicación
        title: const Text("Verificador de Anagramas"),
        centerTitle: true,
      ),
    
      body: Padding(                   //Padding: margen de 20 px en toda la pantalla.
        padding: const EdgeInsets.all(20.0),
        child: Column(                //Column: organiza los widgets en forma vertical
          mainAxisAlignment: MainAxisAlignment.center,           //mainAxisAlignment.center: centra todo en la pantalla
          children: [
            TextField(                        //TextField: caja de texto para escribir
              controller: _txtPalabra1,               //controller: conecta con _txtPalabra1 para capturar lo escrito
              decoration: const InputDecoration(              //InputDecoration: le pone un label (etiqueta) y un borde alrededor
                labelText: "Escribe la primera palabra o frase",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),        //SizedBox: deja espacio de 16 px entre widgets
            TextField(
              controller: _txtPalabra2,
              decoration: const InputDecoration(
                labelText: "Escribe la segunda palabra o frase",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),
            ElevatedButton(               //ElevatedButton: botón que, al presionar, ejecuta la función _verificarAnagrama()
              onPressed: _verificarAnagrama,
              child: const Text("Verificar"),
            ),

            const SizedBox(height: 16),
            Text(                       //Text: muestra el resultado almacenado en _resultado
              _resultado,
              textAlign: TextAlign.center,          //textAlign.center: lo centra en la pantalla.
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),          //TextStyle: lo hace más grande y en negrita.
            ),
          ],
        )
      ),
    );
  }
}