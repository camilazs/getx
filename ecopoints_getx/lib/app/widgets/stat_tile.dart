import 'package:flutter/material.dart';

class StatTile extends StatelessWidget {
  final String title;
  final String value;
  const StatTile({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: Theme.of(context).colorScheme.surfaceVariant,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      title: Text(title),
      trailing: Text(value, style: Theme.of(context).textTheme.titleLarge),
    );
  }
}
