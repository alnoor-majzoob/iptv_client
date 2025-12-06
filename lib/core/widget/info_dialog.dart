import 'package:flutter/material.dart';

class InfoDialog extends StatelessWidget {
  final String title;
  final String body;

  const InfoDialog({super.key, required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: Text(body),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  static void show({
    required BuildContext context,
    required String title,
    required String body,
  }) => showDialog(
    context: context,
    builder: (context) => InfoDialog(title: title, body: body),
  );
}
