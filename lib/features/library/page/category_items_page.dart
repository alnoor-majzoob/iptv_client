import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iptv_client/core/util/theme_ext.dart';
import 'package:iptv_client/core/widget/erro_text.dart';
import 'package:iptv_client/core/widget/go_to_ext.dart';
import 'package:iptv_client/core/widget/loader.dart';
import 'package:iptv_client/features/library/cubit/category_items_cubit.dart';
import 'package:iptv_client/features/library/widget/live_channel_tiel.dart';
import 'package:iptv_client/features/library/widget/series_tile.dart';
import 'package:iptv_client/features/library/widget/vod_tile.dart';
import 'package:iptv_client/features/search/cubit/search_cubit.dart';
import 'package:iptv_client/features/search/page/search_page.dart';
import 'package:muxa_xtream/muxa_xtream.dart';

class CategoryItemsPage extends StatelessWidget {
  final XtCategory category;

  const CategoryItemsPage({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(category.name),
        centerTitle: true,
        actions: [
          BlocBuilder<CategoryItemsCubit, CategoryItemsState>(
            builder: (context, state) {
              return IconButton(
                onPressed:
                    state is CategoryItemsLoaded && state.items.isNotEmpty
                    ? () => onSearch(context, state.items)
                    : null,
                icon: Icon(FluentIcons.search_48_filled),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: BlocBuilder<CategoryItemsCubit, CategoryItemsState>(
        builder: (context, state) {
          if (state is CategoryItemsLoading) {
            return Loader();
          }

          if (state is CategoryItemsLoaded) {
            final items = state.items;
            if (items.isEmpty) {
              return Center(
                child: Text(
                  'There is not item in this category',
                  style: context.textTheme.bodyLarge?.copyWith(
                    letterSpacing: 0.5,
                    color: context.scheme.onSurface.withAlpha(200),
                  ),
                ),
              );
            }

            return GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.5 / 2,
              ),
              padding: EdgeInsets.all(12),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                final itemTile = _getItemTile(item);

                return itemTile;
              },
            );
          }

          if (state is CategoryItemsError) {
            return ErrorText(
              message: state.message,
              onRetery: () {
                context.read<CategoryItemsCubit>().loadItems(category.id);
              },
            );
          }

          return const SizedBox();
        },
      ),
    );
  }

  _getItemTile(item) {
    if (item is XtVodItem) {
      return VodItemTile(vod: item);
    } else if (item is XtSeriesItem) {
      return SeriesItemTile(series: item);
    } else {
      item is XtLiveChannel;
      return LiveChannelItemTile(channel: item);
    }
  }

  void onSearch(BuildContext context, List items) {
    context.goTo(
      BlocProvider(
        create: (context) => SearchCubit(items),
        child: SearchPage(
          itemBuilder: (context, index) {
            final item = items[index];
            final itemTile = _getItemTile(item);

            return itemTile;
          },
        ),
      ),
    );
  }
}
