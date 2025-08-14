import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import '../models/note.dart';

class NotesService {
  static const String _notesKey = 'notes';

  // Get all notes
  Future<List<Note>> getNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final notesString = prefs.getStringList(_notesKey) ?? [];
    return notesString
        .map(
          (noteStr) =>
              Note.fromMap(Map<String, dynamic>.from(json.decode(noteStr))),
        )
        .toList();
  }

  // Save a note (create or update)
  Future<void> saveNote(Note note) async {
    final prefs = await SharedPreferences.getInstance();
    final notes = await getNotes();

    final existingNoteIndex = notes.indexWhere((n) => n.id == note.id);
    if (existingNoteIndex >= 0) {
      notes[existingNoteIndex] = note;
    } else {
      notes.add(note);
    }

    await prefs.setStringList(
      _notesKey,
      notes.map((note) => json.encode(note.toMap())).toList(),
    );
  }

  // Delete a note
  Future<void> deleteNote(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final notes = await getNotes();
    notes.removeWhere((note) => note.id == id);

    await prefs.setStringList(
      _notesKey,
      notes.map((note) => json.encode(note.toMap())).toList(),
    );
  }
}
