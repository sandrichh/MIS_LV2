import 'package:flutter/material.dart';

class IngredientList extends StatelessWidget {
  final List<Map<String, String>> items;
  const IngredientList({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: items.map((e) {
        final ing = e['ingredient'] ?? '';
        final mea = e['measure'] ?? '';
        return ListTile(
          dense: true,
          visualDensity: VisualDensity.compact,
          title: Text(ing),
          trailing: Text(mea),
        );
      }).toList(),
    );
  }
}