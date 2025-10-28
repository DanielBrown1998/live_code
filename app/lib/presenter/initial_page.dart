import 'package:flutter/material.dart';
import 'package:app/presenter/screens/activities_page.dart';
import 'package:app/presenter/screens/historic_page.dart';
import 'package:app/presenter/screens/home_page.dart';

class InitialPage extends StatefulWidget {
  const InitialPage({super.key});

  @override
  State<InitialPage> createState() => _InitialPageState();
}

class _InitialPageState extends State<InitialPage> {
  int _currentIndex = 0;

  List<Widget> page = [HomePage(), ActivitiesPage(), HistoricPage()];

  _selectPageByIndex(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: page[_currentIndex]),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          debugPrint('Clicou no item $value');
          _selectPageByIndex(value);
        },
        currentIndex: _currentIndex,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.plus_one),
            label: 'Registrar',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Historico'),
        ],
      ),
    );
  }
}
