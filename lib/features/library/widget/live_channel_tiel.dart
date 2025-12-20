import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iptv_client/core/app/service_locator.dart';
import 'package:iptv_client/core/util/custom_image_cache_manager.dart';
import 'package:iptv_client/core/util/theme_ext.dart';
import 'package:iptv_client/core/widget/go_to_ext.dart';
import 'package:iptv_client/features/player/cubit/video_player_cubit.dart';
import 'package:iptv_client/features/player/page/video_player_page.dart';
import 'package:iptv_client/features/setting/cubit/setting_cubit.dart';
import 'package:muxa_xtream/muxa_xtream.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:xtream_code_client/xtream_code_client.dart' as xt;

class LiveChannelItemTile extends StatelessWidget {
  final XtLiveChannel channel;

  const LiveChannelItemTile({super.key, required this.channel});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _playLiveChannel(context),
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: context.scheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
            colors: [Colors.transparent, Colors.black12, Colors.black38],
            begin: AlignmentGeometry.topCenter,
            end: AlignmentGeometry.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(15),
                child: CachedNetworkImage(
                  cacheManager: CustomImageCacheManager(),
                  width: double.infinity,
                  height: double.infinity,
                  imageUrl: channel.logoUrl ?? '',
                  errorWidget: (context, url, error) => Icon(
                    FluentIcons.image_48_filled,
                    size: 75,
                    color: context.scheme.onSurface,
                  ),
                  fit: BoxFit.fill,
                ),
              ),
            ),
            Expanded(
              child: Align(
                alignment: AlignmentGeometry.bottomCenter,
                child: ListTile(
                  title: Text(
                    channel.name,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: context.scheme.onSurface.withAlpha(220),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _playLiveChannel(BuildContext context) {
    final url = serviceLocator<xt.XtreamCodeClient>().streamUrl(
      channel.streamId,
      [context.read<SettingCubit>().state.liveExt],
    );

    context.goTo(
      BlocProvider(
        create: (context) => VideoPlayerCubit()..playLiveChannel(url),
        child: VideoPlayerPage(title: channel.name),
      ),
    );
  }
}
