// Fichier: lib/UI/home.dart

import 'package:flutter/material.dart';
import 'card1.dart';
import 'card2.dart';
import 'card3.dart';
import 'card4.dart'; // EcranSettings
import 'add_task.dart'; // Le fichier contient maintenant la classe TaskFormScreen

class Home extends StatefulWidget {
  //  AJOUT DE const
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _selectedIndex = 0;


  static List<Widget> pages = <Widget>[
    const Ecran1(), 
    const Ecran2(), 
    const Ecran3(), 
    const EcranSettings(), 
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'TD2 App',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      body: pages[_selectedIndex],
      
      //  Le FloatingActionButton navigue vers TaskFormScreen
      floatingActionButton: _selectedIndex == 0 
          ? FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    // Utilise TaskFormScreen sans argument pour un AJOUT
                    // (TaskFormScreen est la nouvelle classe dans add_task.dart)
                    builder: (context) => const TaskFormScreen(),
                  ),
                );
              },
              child: const Icon(Icons.add),
            )
          : const SizedBox.shrink(), 
      
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Theme.of(context).textSelectionTheme.selectionColor,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.article), label: 'Card1'),
          BottomNavigationBarItem(icon: Icon(Icons.article), label: 'Card2'),
          BottomNavigationBarItem(icon: Icon(Icons.article), label: 'Card3'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}