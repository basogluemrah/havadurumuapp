

import 'package:flutter/material.dart';
import 'package:havadurumuapp/screens/myhomepage.dart';

void main() {
  runApp(const Home());
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Home_page(),
    );
  }
}