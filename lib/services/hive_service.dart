import 'package:hive/hive.dart';
import 'package:note_pad/models/note_model.dart';

class HiveService {
  final Box<NoteModel> _box = Hive.box<NoteModel>('notes');

  Future<void> addNote(NoteModel note) async {
    await _box.add(note);
  }

  List<NoteModel> getNote() {
    return _box.values.toList();
  }

  Future<void> updateNote(int index, NoteModel note) async {
    await _box.putAt(index, note);
  }

  Future<void> deleteNote(int index) async {
    await _box.deleteAt(index);
  }
}
