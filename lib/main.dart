import 'package:flutter/material.dart';

import 'file1_stateless.dart';
import 'file2_stateful.dart';

void main() => runApp(const TugasWeek2App());

class TugasWeek2App extends StatelessWidget {
  const TugasWeek2App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tugas Latihan 1 Pertemuan 2',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const BerandaTugas(),
    );
  }
}

class BerandaTugas extends StatefulWidget {
  const BerandaTugas({super.key});

  @override
  State<BerandaTugas> createState() => _BerandaTugasState();
}

class _BerandaTugasState extends State<BerandaTugas> {
  int _selectedIndex = 0;

  static const List<Widget> _halaman = [
    HalamanProfilStateless(),
    HalamanCounterStateful(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _halaman[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'File 1 · Stateless',
          ),
          NavigationDestination(
            icon: Icon(Icons.exposure_plus_1_outlined),
            selectedIcon: Icon(Icons.exposure_plus_1),
            label: 'File 2 · Stateful',
          ),
        ],
      ),
    );
  }
}
