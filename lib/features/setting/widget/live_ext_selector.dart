import 'package:flutter/material.dart';

typedef OnSelectExt = void Function(String ext);

class LiveExtSelector extends StatelessWidget {
  final List<String> options;
  final String initialValue;
  final OnSelectExt onSelectExt;
  final double width;

  const LiveExtSelector({
    super.key,
    this.options = const ['ts', 'm3u8'],
    required this.initialValue,
    required this.onSelectExt,
    this.width = 250,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: DropdownButtonFormField<String>(
        initialValue: initialValue,
        decoration: InputDecoration(
          labelText: 'Select Live Extentions',
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 14,
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
        icon: const Icon(Icons.keyboard_arrow_down_rounded),
        items: options
            .map(
              (e) => DropdownMenuItem(value: e, child: Text(e.toUpperCase())),
            )
            .toList(),
        onChanged: (value) => value != null ? onSelectExt(value) : 0,
      ),
    );
  }
}
