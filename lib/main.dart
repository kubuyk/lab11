import 'package:flutter/material.dart';
import 'package:lab11/slider.dart';
import 'package:lab11/widget.dart';
import 'package:provider/provider.dart';

import 'ContainerConfigProvider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ChangeNotifierProvider(
        create: (_) => ContainerConfigProvider(),
        child: const HomePage(),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter Demo Home Page"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: const Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(16.0),
            child: SlidersSection(),
          ),
          Divider(thickness: 2),
          Expanded(
            child: Center(
              child: RedBoxWidget(),
            ),
          ),
        ],
      ),
    );
  }
}