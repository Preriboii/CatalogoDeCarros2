import 'package:flutter/material.dart';
import 'models/carro.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';

void main() {
  runApp(const CatalogoCarrosApp());
}

class CatalogoCarrosApp extends StatelessWidget {
  const CatalogoCarrosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Catálogo de Carros',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/catalogo': (context) => const CatalogoHomePage(),
      },
    );
  }
}

class CatalogoHomePage extends StatelessWidget {
  const CatalogoHomePage({super.key});

  final List<Carro> _carros = const [
    Carro(
      id: '1',
      marca: 'Honda',
      modelo: 'Civic EX',
      anio: 2022,
      precio: 345000,
      transmision: 'Manual',
    ),
    Carro(
      id: '2',
      marca: 'Toyota',
      modelo: 'Corolla LE',
      anio: 2023,
      precio: 389000,
      transmision: 'CVT',
    ),
    Carro(
      id: '3',
      marca: 'Mazda',
      modelo: 'Mazda3 i Sport',
      anio: 2021,
      precio: 318000,
      transmision: 'Automática',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo de Carros'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: _carros.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final carro = _carros[index];
          return Card(
            child: ListTile(
              leading: const Icon(Icons.directions_car),
              title: Text('${carro.marca} ${carro.modelo} (${carro.anio})'),
              subtitle: Text('Transmisión: ${carro.transmision}'),
              trailing: Text(
                '\$${carro.precio.toStringAsFixed(0)}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          );
        },
      ),
    );
  }
}