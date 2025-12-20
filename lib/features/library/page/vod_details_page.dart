import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iptv_client/core/app/service_locator.dart';
import 'package:iptv_client/core/util/custom_image_cache_manager.dart';
import 'package:iptv_client/core/util/date_formatter.dart';
import 'package:iptv_client/core/util/duration_formatter.dart';
import 'package:iptv_client/core/util/theme_ext.dart';
import 'package:iptv_client/core/widget/erro_text.dart';
import 'package:iptv_client/core/widget/go_to_ext.dart';
import 'package:iptv_client/core/widget/loader.dart';
import 'package:iptv_client/features/library/cubit/vod_details_cubit.dart';
import 'package:iptv_client/features/player/cubit/video_player_cubit.dart';
import 'package:iptv_client/features/player/page/video_player_page.dart';
import 'package:muxa_xtream/muxa_xtream.dart';
import 'package:xtream_code_client/xtream_code_client.dart' as xt;

class VodDetailsPage extends StatelessWidget {
  final XtVodItem vod;

  const VodDetailsPage({super.key, required this.vod});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: BlocBuilder<VodDetailsCubit, VodDetailsState>(
        builder: (context, state) {
          if (state is VodDetailsLoading) {
            return Loader();
          }

          if (state is VodDetailsLoaded) {
            return _buildPageBody(context, state.details);
          }

          if (state is VodDetailsError) {
            return ErrorText(
              message: state.message,
              onRetery: () {
                context.read<VodDetailsCubit>().getdetails(vod.streamId);
              },
            );
          }

          return SizedBox();
        },
      ),
      floatingActionButton: BlocBuilder<VodDetailsCubit, VodDetailsState>(
        builder: (context, state) {
          if (state is VodDetailsLoaded) {
            return FloatingActionButton(
              onPressed: () {
                final url = serviceLocator<xt.XtreamCodeClient>().movieUrl(
                  state.details.movieData.streamId ?? -1,
                  state.details.movieData.containerExtension,
                );
                context.goTo(
                  BlocProvider(
                    create: (context) => VideoPlayerCubit()..playVod(url),
                    child: VideoPlayerPage(
                      title:
                          state.details.movieData.name ??
                          state.details.movieData.title ??
                          '',
                    ),
                  ),
                );
              },
              backgroundColor: context.scheme.primary,
              child: Icon(
                FluentIcons.play_48_filled,
                color: context.scheme.onPrimary,
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }

  Widget _buildPageBody(BuildContext context, xt.XTremeCodeVodInfo details) {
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
                  tag: 'vod_${vod.streamId}',
                  child: CachedNetworkImage(
                    cacheManager: CustomImageCacheManager(),
                    imageUrl: vod.posterUrl ?? '',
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
                    vod.name,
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
            title: Text('Duration'),
            subtitle: Text(formatDuration(details.info.duration)),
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
            subtitle: Text(details.info.plot ?? 'NA', maxLines: 15),
          ),
          ListTile(
            title: Text('Year'),
            subtitle: Text(formatDate(details.info.releaseDate)),
          ),
        ],
      ),
    );
  }
}
