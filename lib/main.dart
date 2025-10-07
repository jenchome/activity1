import 'package:flutter/material.dart';

import 'views/home/home_page.dart';

void main() => runApp(const WeddingOrganizerApp());

class WeddingOrganizerApp extends StatelessWidget {
  const WeddingOrganizerApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wedding Organizer',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        scaffoldBackgroundColor: Colors.pink[50],
      ),
      home: const HomePage(),
    );
  }
}
