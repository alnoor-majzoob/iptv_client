import 'package:flutter/material.dart';
import 'package:iptv_client/core/util/theme_ext.dart';

class ErrorText extends StatelessWidget {
  final String message;
  final int? maxLines;
  final VoidCallback? onRetery;

  const ErrorText({
    super.key,
    required this.message,
    this.onRetery,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          message,
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.scheme.error,
            letterSpacing: 0.25,
          ),
          maxLines: maxLines,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
        ),
        if (onRetery != null)
          Align(
            alignment: Alignment.center,
            child: Padding(
              padding: const EdgeInsets.only(top: 15),
              child: TextButton(onPressed: onRetery, child: Text('Retery')),
            ),
          ),
      ],
    );
  }
}
