import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iptv_client/core/util/theme_ext.dart';
import 'package:iptv_client/core/widget/loader.dart';
import 'package:iptv_client/features/library/cubit/category_items_cubit.dart';
import 'package:iptv_client/features/library/widget/live_channel_tiel.dart';
import 'package:iptv_client/features/library/widget/series_tile.dart';
import 'package:iptv_client/features/library/widget/vod_tile.dart';
import 'package:muxa_xtream/muxa_xtream.dart';

class CategoryItemsPage extends StatelessWidget {
  final String categoryName;

  const CategoryItemsPage({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(categoryName)),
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
            return Text(state.message);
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
}
