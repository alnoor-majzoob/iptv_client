import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iptv_client/core/app/service_locator.dart';
import 'package:iptv_client/core/widget/go_to_ext.dart';
import 'package:iptv_client/features/library/cubit/series_details_cubit.dart';
import 'package:iptv_client/features/library/page/series_details_page.dart';
import 'package:iptv_client/features/library/widget/poster.dart';
import 'package:muxa_xtream/muxa_xtream.dart';

class SeriesItemTile extends StatelessWidget {
  final XtSeriesItem series;

  const SeriesItemTile({super.key, required this.series});

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'series_${series.seriesId}',
      child: Poster(
        url: series.posterUrl ?? '',
        title: series.name,
        onTap: () {
          context.goTo(
            BlocProvider(
              create: (context) =>
                  SeriesDetailsCubit(repository: getXtreamRepository())
                    ..getdetails(series.seriesId),
              child: SeriesDetailsPage(series: series),
            ),
          );
        },
      ),
    );
  }
}
