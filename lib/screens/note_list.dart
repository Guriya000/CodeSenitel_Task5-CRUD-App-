import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_notes/screens/note_edit_screen.dart';
import 'package:my_notes/services/note_services.dart';
import '../models/note.dart';

class NoteListScreen extends StatefulWidget {
  const NoteListScreen({Key? key}) : super(key: key);

  @override
  _NoteListScreenState createState() => _NoteListScreenState();
}

class _NoteListScreenState extends State<NoteListScreen> {
  final NotesService _notesService = NotesService();
  late Future<List<Note>> _notesFuture;

  @override
  void initState() {
    super.initState();
    _notesFuture = _notesService.getNotes();
  }

  void _refreshNotes() {
    setState(() {
      _notesFuture = _notesService.getNotes();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: Text(
          'My Notes App',
          style: GoogleFonts.abyssinicaSil(
            color: Theme.of(context).colorScheme.primary,
            letterSpacing: 1.5,
            fontWeight: FontWeight.w700,
            fontSize: 30,
          ),
        ),
      ),
      body: FutureBuilder<List<Note>>(
        future: _notesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
                style: GoogleFonts.abyssinicaSil(
                  color: Theme.of(context).colorScheme.primary,
                  letterSpacing: 2,
                  fontWeight: FontWeight.w500,
                  fontSize: 22,
                ),
              ),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Text(
                'No notes yet. Add one!',
                style: GoogleFonts.abyssinicaSil(
                  color: Theme.of(context).colorScheme.primary,
                  letterSpacing: 2,
                  fontWeight: FontWeight.w500,
                  fontSize: 20,
                ),
              ),
            );
          } else {
            final notes = snapshot.data!;
            return ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];
                return Card(
                  elevation: 4,
                  color: Theme.of(context).colorScheme.primary,
                  margin: const EdgeInsets.all(8.0),
                  child: ListTile(
                    title: Text(
                      note.title,
                      style: GoogleFonts.abyssinicaSil(
                        color: Colors.white,
                        letterSpacing: 2,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Text(
                      note.content.length > 50
                          ? '${note.content.substring(0, 50)}...'
                          : note.content,

                      style: GoogleFonts.abyssinicaSil(
                        color: Colors.white,
                        letterSpacing: 2,
                        fontWeight: FontWeight.w300,
                        fontSize: 12,
                      ),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.white),

                      onPressed: () async {
                        await _notesService.deleteNote(note.id);
                        _refreshNotes();
                      },
                    ),
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => NoteEditScreen(note: note),
                        ),
                      );
                      _refreshNotes();
                    },
                  ),
                );
              },
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Theme.of(context).colorScheme.primary,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const NoteEditScreen()),
          );
          _refreshNotes();
        },
      ),
    );
  }
}
