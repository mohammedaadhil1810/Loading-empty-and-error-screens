import 'package:flutter/material.dart';
import '../data/fake_repository.dart';
import '../widgets/async_body.dart';

class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key, required this.repository});
  final FakeRepository repository;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contacts')),
      body: AsyncBody<List<String>>(
        load: repository.fetchContacts,
        isEmpty: (items) => items.isEmpty,
        emptyTitle: 'No contacts found',
        emptyMessage: 'Your saved contacts will appear here.',
        emptyIcon: Icons.people_outline,
        builder: (context, items) => ListView(
          children: items.map((c) => ListTile(title: Text(c))).toList(),
        ),
      ),
    );
  }
}
