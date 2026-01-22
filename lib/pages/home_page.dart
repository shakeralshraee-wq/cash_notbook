import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../drawer_widget.dart';
import '../l10n/app_localizations.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(loc.appTitle)),
      drawer: const AppDrawer(),
      body: Center(
        child: Text(
          'Welcome to Cash Notebook',
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
