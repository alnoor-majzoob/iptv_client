import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iptv_client/core/app/service_locator.dart';
import 'package:iptv_client/core/util/theme_ext.dart';
import 'package:iptv_client/core/widget/erro_text.dart';
import 'package:iptv_client/core/widget/go_to_ext.dart';

import 'package:iptv_client/core/widget/loader.dart';
import 'package:iptv_client/features/library/cubit/category_cubit.dart';
import 'package:iptv_client/features/library/cubit/category_items_cubit.dart';
import 'package:iptv_client/features/library/page/category_items_page.dart';
import 'package:iptv_client/features/library/widget/category_tile.dart';
import 'package:muxa_xtream/muxa_xtream.dart' show XtCategory;

class CategoryPage extends StatelessWidget {
  final String type;

  const CategoryPage({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(15).copyWith(bottom: 0),
          child: Text(
            type,
            style: context.textTheme.titleLarge?.copyWith(
              color: context.scheme.onSurface.withAlpha(200),
            ),
          ),
        ),
        Expanded(
          child: BlocBuilder<CategoryCubit, CategoryState>(
            builder: (context, state) {
              if (state is CategoryLoading) {
                return Loader(useBackground: true);
              }

              if (state is CategoryError) {
                return ErrorText(
                  message: state.message,
                  onRetery: () {
                    context.read<CategoryCubit>().getCategories();
                  },
                );
              }

              if (state is CategoryLoaded) {
                final categories = state.categories;
                return ListView.builder(
                  padding: EdgeInsets.all(15).copyWith(bottom: 0),
                  itemCount: categories.length,

                  itemBuilder: (context, index) {
                    final category = categories[index];

                    return CategoryTile(
                      category: category,
                      onTap: () => _onOpenCategory(context, category),
                    );
                  },
                );
              }

              return Container();
            },
          ),
        ),
      ],
    );
  }

  void _onOpenCategory(BuildContext context, XtCategory category) {
    context.goTo(
      BlocProvider(
        create: (context) => CategoryItemsCubit(
          repository: getXtreamRepository(),
          type: category.kind,
        )..loadItems(category.id),
        child: CategoryItemsPage(category: category),
      ),
    );
  }
}
