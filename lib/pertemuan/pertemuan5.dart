// pertemuan5.dart
import 'package:flutter/material.dart';

class ListviewPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pertemuan 5")),
      body: ListView(
        children: [
          ListTile(title: Text("Item 1")),
          ListTile(title: Text("Item 2")),
        ],
      ),
    );
  }
}
