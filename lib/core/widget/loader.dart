import 'package:flutter/material.dart';
import 'package:iptv_client/core/util/theme_ext.dart';

class Loader extends StatelessWidget {
  final double? size;
  final bool useBackground;

  const Loader({super.key, this.useBackground = false, this.size});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: size,
        height: size,
        padding: useBackground ? EdgeInsets.all(5) : EdgeInsets.zero,
        decoration: BoxDecoration(
          color: useBackground
              ? context.scheme.primaryContainer.withAlpha(200)
              : null,
          shape: BoxShape.circle,
        ),
        child: CircularProgressIndicator(strokeWidth: 2),
      ),
    );
  }
}
