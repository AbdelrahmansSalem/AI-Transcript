import 'package:flutter/material.dart';

import 'Speech/speech_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(),
      title: 'AI Transcript',
      home: SpeechScreen(),
    );
  }
}
