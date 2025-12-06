import 'package:easy_animated_indexed_stack/easy_animated_indexed_stack.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iptv_client/core/app/service_locator.dart';
import 'package:iptv_client/features/library/cubit/category_cubit.dart';
import 'package:iptv_client/features/library/page/category_page.dart';
import 'package:iptv_client/features/skeleton/cubit/skeleton_cubit.dart';
import 'package:iptv_client/features/skeleton/widget/skeleton_bottom_navigation_bar.dart';
import 'package:iptv_client/repository/auth_repository.dart';

class SkeletonPage extends StatelessWidget {
  const SkeletonPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bottomBarCubit = context.watch<SkeletonCubit>();

    return Scaffold(
      body: SafeArea(
        child: EasyAnimatedIndexedStack(
          index: bottomBarCubit.state,
          children: screens,
        ),
      ),
      bottomNavigationBar: SkeletonBottomNavigationBar(),
    );
  }

  List<Widget> get screens => [
    Center(
      child: IconButton(
        onPressed: () {
          serviceLocator<AuthRepository>().logout();
          getXtreamRepository().clearCache();
        },
        icon: Icon(FluentIcons.desktop_flow_24_regular),
      ),
    ),
    BlocProvider(
      create: (context) =>
          CategoryCubit(repository: getXtreamRepository(), type: 'series')
            ..getCategories(),
      child: CategoryPage(type: 'Series Categories'),
    ),
    BlocProvider(
      create: (context) =>
          CategoryCubit(repository: getXtreamRepository(), type: 'vod')
            ..getCategories(),
      child: CategoryPage(type: 'Vod Categories'),
    ),
    BlocProvider(
      create: (context) =>
          CategoryCubit(repository: getXtreamRepository(), type: 'live')
            ..getCategories(),
      child: CategoryPage(type: 'Live Categories'),
    ),
  ];
}
