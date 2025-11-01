import 'package:flutter/material.dart';
import 'info_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int miContador = 0;

  void sumarUno() {
    setState(() {
      miContador = miContador + 1;
    });
  }

  void restarUno() {
    setState(() {
      miContador = miContador - 1;
    });
  }

  void resetearContador() {
    setState(() {
      miContador = 0;
    });
  }

  void multiplicarContador() {
    setState(() {
      miContador = miContador * 2;
    });
  }

  void dividirContador() {
    setState(() {
      if (miContador != 0) {
        miContador = miContador ~/ 2;
      }
    });
  }

  void irAPantallaInfo() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const InfoScreen()),
    );
  }

  Color _obtenerColorContador() {
    if (miContador > 0) {
      return Colors.green;
    } else if (miContador < 0) {
      return Colors.red;
    } else {
      return Colors.blue;
    }
  }

  String _obtenerMensajeContador() {
    if (miContador == 0) {
      return 'el contador esta en cero';
    } else if (miContador > 0) {
      return '¡Vamos mal! digo digo ¡Vamos bien! Numero positivo';
    } else {
      return 'cuidado, numero negativo';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('El Contador de Fidel Gonzalez'),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: const Icon(Icons.info),
            onPressed: irAPantallaInfo,
          ),
        ],
      ),
      
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Numero actual:',
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 20),
            
            Text(
              '$miContador',
              style: TextStyle(
                fontSize: 80,
                fontWeight: FontWeight.bold,
                color: _obtenerColorContador(),
              ),
            ),
            const SizedBox(height: 30),
            
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                _obtenerMensajeContador(),
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: multiplicarContador,
            tooltip: 'Multiplicar x2',
            backgroundColor: Colors.orange,
            child: const Icon(Icons.close),
          ),
          const SizedBox(height: 10),
          
          FloatingActionButton(
            onPressed: dividirContador,
            tooltip: 'Dividir entre 2',
            backgroundColor: Colors.purple,
            child: const Icon(Icons.exposure_neg_1),
          ),
          const SizedBox(height: 10),
          
          FloatingActionButton(
            onPressed: sumarUno,
            tooltip: 'Sumar 1',
            backgroundColor: Colors.green,
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 10),
          
          FloatingActionButton(
            onPressed: restarUno,
            tooltip: 'Restar 1',
            backgroundColor: Colors.red,
            child: const Icon(Icons.remove),
          ),
          const SizedBox(height: 10),
          
          FloatingActionButton(
            onPressed: resetearContador,
            tooltip: 'Resetear a 0',
            backgroundColor: Colors.blue,
            child: const Icon(Icons.refresh),
          ),
          const SizedBox(height: 10),
          
          FloatingActionButton(
            onPressed: irAPantallaInfo,
            tooltip: 'Informacion',
            backgroundColor: Colors.grey,
            child: const Icon(Icons.info),
          ),
        ],
      ),
    );
  }
}