import 'package:flutter/material.dart';
import 'package:note_pad/core/constant/app_colors.dart';
import 'package:note_pad/models/note_model.dart';
import 'package:note_pad/screens/add_edit_note_screen.dart';
import 'package:note_pad/services/hive_service.dart';
import 'package:note_pad/widgets/card_note.dart';
import 'package:note_pad/widgets/empty_note.dart';
import 'package:note_pad/widgets/search_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HiveService _hiveService = HiveService();

  final List<NoteModel> _notesList = [];
  final List<NoteModel> _filteredNotes = [];

void filterNotes(String query) {
  setState(() {
    if (query.isEmpty) {
      _filteredNotes.clear();
      _filteredNotes.addAll(_notesList);
    } else {
      _filteredNotes.clear();
      _filteredNotes.addAll(
        _notesList.where(
          (note) => note.title.contains(query),
        ),
      );
    }
  });
}
  void loadNotes() {
    _notesList.clear();
    _notesList.addAll(_hiveService.getNote());

    _filteredNotes.clear();
    _filteredNotes.addAll(_notesList);
  }

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: surface,
      appBar: AppBar(
        title: Text("My Notes", style: TextStyle(color: onPrimary)),
        backgroundColor: primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            NoteSearchBar(onChanged: filterNotes),
            const SizedBox(height: 10),
            Expanded(
              child: _notesList.isEmpty
                  ? const EmptyNote()
                  : ListView.builder(
                      itemCount: _filteredNotes.length,
                      itemBuilder: (context, index) => Dismissible(
                        key: ValueKey(index),
                        onDismissed: (_) async {
                          await _hiveService.deleteNote(index);
                          setState(() {
                            loadNotes();
                          });
                        },

                        confirmDismiss: (direction) async {
                          return await showDialog<bool>(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text("Delete Note?"),
                              content: const Text(
                                "Are you sure you want to delete this note?",
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, false),
                                  child: const Text("Cancel"),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    Navigator.pop(context, true);
                                  },
                                  child: const Text("Delete"),
                                ),
                              ],
                            ),
                          );
                        },
                        direction: DismissDirection.endToStart,

                        child: NoteCard(
                          note: _filteredNotes[index],
                          onTap: () async {
                            final NoteModel? updatedNote = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    AddEditNoteScreen(note: _notesList[index]),
                              ),
                            );
                            if (updatedNote != null) {
                              await _hiveService.updateNote(index, updatedNote);
                              setState(() {
                                _notesList[index] = updatedNote;
                              });
                            }
                          },
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: primary,
        foregroundColor: onPrimary,
        onPressed: () async {
          final NoteModel? note = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddEditNoteScreen()),
          );

          if (note != null) {
            await _hiveService.addNote(note);
            setState(() {
              _notesList.add(note);
            });
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
