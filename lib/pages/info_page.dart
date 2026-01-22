import 'package:flutter/material.dart';
import '../drawer_widget.dart';

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      drawer: const AppDrawer(),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text(
          'Cash Notebook App\nVersion 1.0.0\nDeveloped by Your Name\nTrack your income and expenses easily!',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
