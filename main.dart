import 'package:flutter/material.dart';
import 'practica3.dart';
import 'practica4.dart';
import 'formulario.dart'; // antes: Formulario.dart
import 'rps_game.dart';
import 'kit_offline_view.dart';
import 'notas_view.dart';
import 'imc_view.dart';
import 'galeria_view.dart';
import 'par_impar_view.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AppHub Portafolio + Kit Offline',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto',
        textTheme: const TextTheme(bodyMedium: TextStyle(fontSize: 16)),
      ),
      home: const HomeScreen(),
    );
  }
}

class DrawerItemData {
  final String title, screen;
  final IconData icon;
  const DrawerItemData(this.title, this.icon, this.screen);
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String currentScreen = 'home';

  final screens = {
    'practice-3': const Practica3(),
    'practice-4': const Practica4(),
    'formulario': const Formulario(),
    'rps-game': const RPSGameScreen(),
    'kit': const KitOfflineView(),
    'notas': const NotasView(),
    'imc': const IMCView(),
    'galeria': const GaleriaView(),
    'par-impar': const ParImparView(),
    'home': const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Bienvenido al AppHub',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
          SizedBox(height: 10),
          Text(
            'Selecciona una práctica o el Kit Offline.',
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    ),
  };

  final drawerItems = const [
    DrawerItemData('Inicio', Icons.home, 'home'),
    DrawerItemData('Práctica 3', Icons.assignment, 'practice-3'),
    DrawerItemData('Práctica 4', Icons.assignment, 'practice-4'),
    DrawerItemData('Formulario', Icons.description, 'formulario'),
    DrawerItemData('Piedra, Papel o Tijera', Icons.sports_esports, 'rps-game'),
    DrawerItemData('Kit Offline', Icons.build, 'kit'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AppHub Portafolio + Kit Offline'),
        backgroundColor: Colors.blue.shade700,
      ),
      drawer: Drawer(
        child: Container(
          color: Colors.white,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blue.shade700, Colors.blue.shade400],
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.menu_book, size: 40, color: Colors.white),
                    SizedBox(width: 10),
                    Text(
                      'Menú',
                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              ...drawerItems.map(
                (item) => ListTile(
                  leading: Icon(
                    item.icon,
                    color: currentScreen == item.screen
                        ? Colors.blue.shade700
                        : Colors.grey.shade600,
                  ),
                  title: Text(
                    item.title,
                    style: TextStyle(
                      color: currentScreen == item.screen
                          ? Colors.blue.shade700
                          : Colors.black87,
                      fontWeight: currentScreen == item.screen
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                  onTap: () {
                    setState(() => currentScreen = item.screen);
                    Navigator.pop(context);
                  },
                  selected: currentScreen == item.screen,
                  selectedTileColor: Colors.blue.shade50,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: screens[currentScreen] ?? screens['home']!,
    );
  }
}
