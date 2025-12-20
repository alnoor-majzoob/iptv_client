import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:iptv_client/core/util/theme_ext.dart';
import 'package:muxa_xtream/muxa_xtream.dart';

class CategoryTile extends StatelessWidget {
  final XtCategory category;
  final VoidCallback? onTap;

  const CategoryTile({super.key, required this.category, this.onTap});

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(18);

    return Container(
      margin: EdgeInsets.symmetric(vertical: 7.5, horizontal: 5),
      decoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(color: context.scheme.primaryContainer, width: 0.8),
        color: context.scheme.primaryContainer.withAlpha(100),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(vertical: 2.5, horizontal: 25),
        title: Text(
          category.name,
          style: TextStyle(color: context.scheme.onSurface.withAlpha(180)),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Icon(
          FluentIcons.arrow_right_48_filled,
          color: context.scheme.onSurface.withAlpha(180),
        ),
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: radius),
      ),
    );
  }
}
