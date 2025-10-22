import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Калькулятор космической скорости',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Калькулятор космических скоростей',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 16),
            
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 32.0),
              child: Text(
                'Рассчитайте первую космическую скорость для любого небесного тела',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            
            const SizedBox(height: 48),
            
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FirstCosmicVelocityCalculator(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue[700],
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Перейти к калькулятору',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 32.0),
              child: Text(
                'Григорян Ани ИСТУ-22-1',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black45,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FirstCosmicVelocityCalculator extends StatefulWidget {
  const FirstCosmicVelocityCalculator({super.key});

  @override
  State<FirstCosmicVelocityCalculator> createState() => _FirstCosmicVelocityCalculatorState();
}

class _FirstCosmicVelocityCalculatorState extends State<FirstCosmicVelocityCalculator> {
  final TextEditingController _massController = TextEditingController();
  final TextEditingController _radiusController = TextEditingController();
  bool _isAgreed = false;
  final _formKey = GlobalKey<FormState>();

  static const double G = 6.67430e-11;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Первая космическая скорость'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _massController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Масса небесного тела (кг)',
                  border: OutlineInputBorder(),
                  hintText: 'Например: 5.972e24',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введите массу небесного тела';
                  }
                  final num? mass = double.tryParse(value);
                  if (mass == null || mass <= 0) {
                    return 'Масса должна быть положительным числом';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _radiusController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Радиус небесного тела (м)',
                  border: OutlineInputBorder(),
                  hintText: 'Например: 6371000',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введите радиус небесного тела';
                  }
                  final num? radius = double.tryParse(value);
                  if (radius == null || radius <= 0) {
                    return 'Радиус должен быть положительным числом';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Checkbox(
                    value: _isAgreed,
                    onChanged: (bool? value) {
                      setState(() {
                        _isAgreed = value ?? false;
                      });
                    },
                  ),
                  const Expanded(
                    child: Text(
                      'Я согласен на обработку данных',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
              if (!_isAgreed && _formKey.currentState?.validate() == true)
                const Text(
                  'Необходимо согласие на обработку данных',
                  style: TextStyle(color: Colors.red, fontSize: 12),
                ),

              const SizedBox(height: 24),

              Center(
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate() && _isAgreed) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ResultsScreen(
                            mass: double.parse(_massController.text),
                            radius: double.parse(_radiusController.text),
                          ),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Пожалуйста, заполните все поля правильно и дайте согласие'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  ),
                  child: const Text(
                    'Рассчитать',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _massController.dispose();
    _radiusController.dispose();
    super.dispose();
  }
}

class ResultsScreen extends StatelessWidget {
  final double mass;
  final double radius;

  const ResultsScreen({
    super.key,
    required this.mass,
    required this.radius,
  });

  double calculateFirstCosmicVelocity() {
    return sqrt((_FirstCosmicVelocityCalculatorState.G * mass) / radius);
  }

  double calculateSecondCosmicVelocity() {
    return calculateFirstCosmicVelocity() * sqrt(2);
  }

  @override
  Widget build(BuildContext context) {
    final double firstVelocity = calculateFirstCosmicVelocity();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Результаты расчета'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Исходные данные:',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text('Масса небесного тела: ${mass.toStringAsExponential(2)} кг'),
                    Text('Радиус небесного тела: ${radius.toStringAsExponential(2)} м'),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            Card(
              color: Colors.blue[50],
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Результаты расчетов:',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Первая космическая скорость:',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${firstVelocity.toStringAsFixed(2)} м/с',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 12),
                    
                  ],
                ),
              ),
            ),

            const Spacer(),

            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Вернуться назад'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}