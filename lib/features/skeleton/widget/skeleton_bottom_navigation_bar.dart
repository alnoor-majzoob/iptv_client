import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iptv_client/features/skeleton/cubit/skeleton_cubit.dart';

class SkeletonBottomNavigationBar extends StatelessWidget {
  const SkeletonBottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    final skeletonCubit = context.watch<SkeletonCubit>();

    return BottomNavigationBar(
      currentIndex: skeletonCubit.state,
      onTap: (value) => skeletonCubit.selectPage(value),
      iconSize: 20.5,
      selectedItemColor: Theme.of(context).colorScheme.onSurface,
      unselectedItemColor: Theme.of(
        context,
      ).colorScheme.onSurface.withValues(alpha: 0.25),
      elevation: 0,
      showUnselectedLabels: true,
      items: items(context),
    );
  }

  static List<BottomNavigationBarItem> items(context) => [
    BottomNavigationBarItem(
      icon: Icon(FluentIcons.home_48_filled),
      label: "Home",
      backgroundColor: Theme.of(context).colorScheme.surfaceContainerLowest,
    ),
    BottomNavigationBarItem(
      icon: Icon(FluentIcons.tv_48_filled),
      label: "Series",
    ),
    BottomNavigationBarItem(
      icon: Icon(FluentIcons.filmstrip_32_filled),

      label: "Movie",
    ),
    BottomNavigationBarItem(
      icon: Icon(FluentIcons.stream_48_filled),
      label: "Live",
    ),
  ];
}
