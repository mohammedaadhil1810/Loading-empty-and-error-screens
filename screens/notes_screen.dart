import 'package:flutter/material.dart';
import '../data/fake_repository.dart';
import '../widgets/async_body.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key, required this.repository});
  final FakeRepository repository;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notes')),
      body: AsyncBody<List<String>>(
        load: repository.fetchNotes,
        isEmpty: (items) => items.isEmpty,
        emptyTitle: 'No notes yet',
        emptyMessage: 'Tap + to write your first note.',
        emptyIcon: Icons.note_outlined,
        builder: (context, items) => ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: items.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, i) => Card(
            child: ListTile(
              title: Text(items[i]),
              leading: const Icon(Icons.description_outlined),
            ),
          ),
        ),
      ),
    );
  }
}
