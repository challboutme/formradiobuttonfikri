import 'package:flutter/material.dart';

class AutocompletespinPage extends StatelessWidget {
  final List<String> options = ["Apple", "Banana", "Cherry", "Durian"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pertemuan 8")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Autocomplete<String>(
          optionsBuilder: (TextEditingValue textEditingValue) {
            if (textEditingValue.text.isEmpty) {
              return const Iterable<String>.empty();
            }
            return options.where(
              (option) => option.toLowerCase().contains(
                textEditingValue.text.toLowerCase(),
              ),
            );
          },
          onSelected: (selection) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Kamu pilih: $selection")));
          },
        ),
      ),
    );
  }
}
