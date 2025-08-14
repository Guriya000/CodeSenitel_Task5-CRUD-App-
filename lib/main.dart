import 'package:flutter/material.dart';
import 'package:my_notes/screens/note_list.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Notes App',
      debugShowCheckedModeBanner:
          false, // TRY THIS: Remove this line to see the
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          primary: Colors.pink.shade800,
          secondary: const Color.fromARGB(255, 210, 119, 155),
          tertiary: Colors.grey.shade300,
        ),
      ),
      home: NoteListScreen(),
    );
  }
}
