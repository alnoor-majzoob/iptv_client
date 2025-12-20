import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iptv_client/core/util/custom_image_cache_manager.dart';
import 'package:iptv_client/core/util/date_formatter.dart';
import 'package:iptv_client/core/util/theme_ext.dart';
import 'package:iptv_client/core/widget/erro_text.dart';
import 'package:iptv_client/core/widget/go_to_ext.dart';
import 'package:iptv_client/core/widget/loader.dart';
import 'package:iptv_client/features/library/cubit/series_details_cubit.dart';
import 'package:iptv_client/features/library/page/season_view_page.dart';
import 'package:muxa_xtream/muxa_xtream.dart';
import 'package:xtream_code_client/xtream_code_client.dart' as xt;

class SeriesDetailsPage extends StatelessWidget {
  final XtSeriesItem series;

  const SeriesDetailsPage({super.key, required this.series});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: BlocBuilder<SeriesDetailsCubit, SeriesDetailsState>(
        builder: (context, state) {
          if (state is SeriesDetailsLoading) {
            return Loader();
          }

          if (state is SeriesDetailsLoaded) {
            return _buildPageBody(context, state.details);
          }

          if (state is SeriesDetailsError) {
            return ErrorText(
              message: state.message,
              onRetery: () {
                context.read<SeriesDetailsCubit>().getdetails(series.seriesId);
              },
            );
          }

          return SizedBox();
        },
      ),
    );
  }

  Widget _buildPageBody(BuildContext context, xt.XTremeCodeSeriesInfo details) {
    final size = MediaQuery.sizeOf(context);

    final posterHeight = min(size.width, size.height);

    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: posterHeight,
            width: double.infinity,
            child: Stack(
              fit: StackFit.loose,
              children: [
                Hero(
                  tag: 'series_${series.seriesId}',
                  child: CachedNetworkImage(
                    cacheManager: CustomImageCacheManager(),
                    imageUrl: series.posterUrl ?? '',
                    placeholder: (context, url) => Loader(),
                    errorWidget: (context, url, error) =>
                        Icon(FluentIcons.image_48_filled, size: 150),
                    width: double.infinity,
                    height: posterHeight,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: AlignmentGeometry.topCenter,
                        end: AlignmentGeometry.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.transparent,
                          Colors.transparent,
                          Colors.black54,
                          Colors.black87,
                          Colors.black,
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 17.5,
                  left: 17.5,
                  right: 17.5,
                  child: Text(
                    series.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.titleMedium?.copyWith(
                      color: context.scheme.surface.withAlpha(150),
                      letterSpacing: 0.75,
                    ),
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            title: Text('Year'),
            subtitle: Text(formatDate(details.info.releaseDate)),
            trailing: Container(
              padding: EdgeInsets.symmetric(vertical: 6, horizontal: 18),
              decoration: BoxDecoration(
                color: context.scheme.primaryContainer,
                borderRadius: BorderRadius.circular(26),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    FluentIcons.star_48_filled,
                    color: context.scheme.primary,
                    size: 25,
                  ),
                  const SizedBox(width: 12.5),
                  Text(
                    details.info.rating?.toString() ?? 'NA',
                    style: context.textTheme.titleMedium?.copyWith(
                      color: context.scheme.onSurface.withAlpha(200),
                    ),
                  ),
                ],
              ),
            ),
          ),
          ListTile(
            title: Text('Polt'),
            subtitle: Text(
              details.info.plot ?? 'NA',
              maxLines: 15,
              textAlign: TextAlign.justify,
            ),
          ),
          ListTile(
            title: Text('Director'),
            subtitle: Text(details.info.director?.toString() ?? 'NA'),
          ),
          ...(details.episodes ?? {})
              .map(
                (k, v) => MapEntry(
                  k,
                  ListTile(
                    title: Text(
                      'Season $k',
                      style: TextStyle(color: context.scheme.primary),
                    ),
                    subtitle: Text(
                      '${v.length} Episodes',
                      style: TextStyle(
                        color: context.scheme.primary.withAlpha(180),
                      ),
                    ),
                    onTap: () {
                      context.goTo(SeasonViewPage(num: k, episodes: v));
                    },
                  ),
                ),
              )
              .values,
        ],
      ),
    );
  }
}
