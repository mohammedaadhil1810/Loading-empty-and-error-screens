/// Fake data source with made-up data. The first notes request always fails
/// so the error and retry flow can be tested.
class FakeRepository {
  int _notesAttempts = 0;

  Future<List<String>> fetchNotes() async {
    await Future.delayed(const Duration(seconds: 2));
    _notesAttempts++;
    if (_notesAttempts == 1) {
      throw Exception('Simulated network timeout');
    }
    return [
      'Shopping list',
      'வணக்கம்! Meeting notes',
      'A very long note title that must wrap nicely on a small phone without cutting off or overlapping the other text on the screen',
    ];
  }

  Future<List<String>> fetchContacts() async {
    await Future.delayed(const Duration(seconds: 1));
    return <String>[];
  }
}
