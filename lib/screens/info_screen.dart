import 'package:flutter/material.dart';

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Informacion'),
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.blue[100],
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.person,
                  size: 60,
                  color: Colors.blue,
                ),
              ),
            ),
            
            const SizedBox(height: 30),
            
            const Text(
              'Sobre mi:',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 15),
            
            const Text(
              'Hola soy Fidel Gonzalez profe como ya lo sabra, esta es mi primera vez. '
              'haciendo una app asi y bueno espero que tenga un 21/20 minimo '
              'abrazos y besos.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.justify,
            ),
            
            const SizedBox(height: 25),
            
            const Text(
              'Contacto:',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 10),
            
            const Row(
              children: [
                Icon(Icons.email, color: Colors.grey),
                SizedBox(width: 10),
                Text('fgonzalez.9232@unimar.edu.ve'),
              ],
            ),
            
            const SizedBox(height: 8),
            
            const Row(
              children: [
                Icon(Icons.school, color: Colors.grey),
                SizedBox(width: 10),
                Text('Universidad de Margarita'),
              ],
            ),
            
            const SizedBox(height: 25),
            
            const Text(
              'Tecnologias que estoy aprendiendo:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                Chip(
                  label: const Text('flutter'),
                  backgroundColor: Colors.blue[100],
                ),
                Chip(
                  label: const Text('dart'),
                  backgroundColor: Colors.green[100],
                ),
                Chip(
                  label: const Text('android'),
                  backgroundColor: Colors.orange[100],
                ),
                Chip(
                  label: const Text('python'),
                  backgroundColor: Colors.purple[100],
                ),
              ],
            ),
            
            const SizedBox(height: 40),
            
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.arrow_back),
                    SizedBox(width: 8),
                    Text('Volver al Contador'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}