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
    this.maxLines = 5,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              message,
              style: context.textTheme.bodyLarge?.copyWith(
                color: context.scheme.error,
                letterSpacing: 1.5,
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
                  child: TextButton(
                    onPressed: onRetery,
                    style: TextButton.styleFrom(
                      backgroundColor: context.scheme.primaryContainer,
                      padding: EdgeInsets.symmetric(horizontal: 25),
                    ),
                    child: Text(
                      'Retery',
                      style: context.textTheme.bodyLarge?.copyWith(
                        color: context.scheme.primary,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
