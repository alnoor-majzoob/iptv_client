import 'package:flutter/material.dart';
import 'package:iptv_client/core/util/theme_ext.dart';
import 'package:iptv_client/core/widget/loader.dart';

class AuthButton extends StatelessWidget {
  final String text;
  final bool isLoading;
  final VoidCallback onClick;

  const AuthButton({
    super.key,
    required this.text,
    required this.isLoading,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isLoading ? null : onClick,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 20),
        backgroundColor: context.scheme.primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(15),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
            style: context.textTheme.titleMedium?.copyWith(
              color: context.scheme.onPrimary,
              fontWeight: FontWeight.w100,
              letterSpacing: 0.25,
            ),
          ),
          if (isLoading)
            Padding(
              padding: const EdgeInsets.only(left: 15.0),
              child: Loader(size: 25),
            ),
        ],
      ),
    );
  }
}
