import 'package:flutter/material.dart';
import 'data/fake_repository.dart';
import 'screens/contacts_screen.dart';
import 'screens/notes_screen.dart';

void main() => runApp(const Lesson19App());

class Lesson19App extends StatefulWidget {
  const Lesson19App({super.key});
  @override
  State<Lesson19App> createState() => _Lesson19AppState();
}

class _Lesson19AppState extends State<Lesson19App> {
  final _repo = FakeRepository();
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      NotesScreen(repository: _repo),
      ContactsScreen(repository: _repo),
    ];
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: Scaffold(
        body: IndexedStack(index: _index, children: screens),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.note_outlined), label: 'Notes'),
            NavigationDestination(icon: Icon(Icons.people_outline), label: 'Contacts'),
          ],
        ),
      ),
    );
  }
}
