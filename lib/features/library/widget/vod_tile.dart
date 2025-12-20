import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iptv_client/core/app/service_locator.dart';
import 'package:iptv_client/core/widget/go_to_ext.dart';
import 'package:iptv_client/features/library/cubit/vod_details_cubit.dart';
import 'package:iptv_client/features/library/widget/poster.dart';
import 'package:iptv_client/features/library/page/vod_details_page.dart';
import 'package:muxa_xtream/muxa_xtream.dart';

class VodItemTile extends StatelessWidget {
  final XtVodItem vod;

  const VodItemTile({super.key, required this.vod});

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'vod_${vod.streamId}',
      child: Poster(
        url: vod.posterUrl ?? '',
        title: vod.name,
        onTap: () {
          context.goTo(
            BlocProvider(
              create: (context) =>
                  VodDetailsCubit(repository: getXtreamRepository())
                    ..getdetails(vod.streamId),
              child: VodDetailsPage(vod: vod),
            ),
          );
        },
      ),
    );
  }
}
