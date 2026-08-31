import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Corrida(),
    );
  }
}

class Corrida extends StatefulWidget {
  const Corrida({super.key});
  @override
  State<Corrida> createState() => _CorridaState();
}

class _CorridaState extends State<Corrida> {
  final TextEditingController distanciaController = TextEditingController();
  final TextEditingController velocidadeMediaController =
      TextEditingController();
  final TextEditingController combustivelLitrosController =
      TextEditingController();
  final TextEditingController combustivelInicialController =
      TextEditingController();

  double tempoTotal = 0;
  double combustivelNecessario = 0;
  double combustivelRestante = 0;
  double velocidadeMedia = 0;
  double energiaCarro = 0;

  void resultados() {
    double distancia = double.tryParse(distanciaController.text) ?? 0;
    double velocidadeMedia =
        double.tryParse(velocidadeMediaController.text) ?? 0;
    double combustivelLitros =
        double.tryParse(combustivelLitrosController.text) ?? 0;
    double combustivelInicial =
        double.tryParse(combustivelInicialController.text) ?? 0;

    setState(() {});
    tempoTotal = distancia / velocidadeMedia;
    combustivelNecessario = tempoTotal * combustivelLitros;
    combustivelRestante = combustivelInicial - combustivelNecessario;
    energiaCarro = 1200 * pow(velocidadeMedia, 2) / 2;
  }

  @override
  Widget build(BuildContext context) {
    //Scaffold fornece estrutura visual básica (AppBar, body, etc...)
    return Scaffold(
      appBar: AppBar(
        title: const Text('Corrida de Carro'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        //Column organiza os widgets verticalmente
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //Primeiro campo de texto para o numero 1
            TextField(
              controller: distanciaController,
              decoration: const InputDecoration(
                labelText: 'Distancia da Corrida (km)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            //Segundo campo de texto para o número 2
            TextField(
              controller: velocidadeMediaController,
              decoration: const InputDecoration(
                labelText: 'Velocidade Média',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: combustivelLitrosController,
              decoration: const InputDecoration(
                labelText: 'Combustivel Litros p/ Hora',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: combustivelInicialController,
              decoration: const InputDecoration(
                labelText: 'Combustivel Inicial',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //Botão que dispara a função somar
                ElevatedButton(
                  onPressed: resultados,
                  child: const Text('Resultados'),
                ),
              ],
            ),
            const SizedBox(width: 20),
            const SizedBox(height: 20),
            Column(
              children: [
                Text(
                  'Tempo Total: $tempoTotal',
                  style: const TextStyle(
                    // fontSize: 22,
                    // fontWeight: FontWeight.bold,
                    // color: Colors.black,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Combustivel Necessario: $combustivelNecessario',
                  style: const TextStyle(
                    // fontSize: 22,
                    // fontWeight: FontWeight.bold,
                    // color: Colors.black,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Combustivel Restante: $combustivelRestante',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Energia: $energiaCarro',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ], //Children
        ),
      ),
    );
  }
}
