import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iptv_client/core/app/service_locator.dart';
import 'package:iptv_client/core/util/duration_formatter.dart';
import 'package:iptv_client/core/util/theme_ext.dart';
import 'package:iptv_client/core/widget/go_to_ext.dart';
import 'package:iptv_client/features/player/cubit/video_player_cubit.dart';
import 'package:iptv_client/features/player/page/video_player_page.dart';
import 'package:xtream_code_client/xtream_code_client.dart' as xt;

class SeasonViewPage extends StatelessWidget {
  final String num;
  final List<xt.XTremeCodeEpisode> episodes;

  const SeasonViewPage({super.key, required this.num, required this.episodes});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Season $num')),
      body: ListView.builder(
        itemCount: episodes.length,
        itemBuilder: (context, index) {
          final episode = episodes[index];

          return ListTile(
            contentPadding: EdgeInsets.only(left: 25, right: 15),
            title: Text('${episode.title}', maxLines: 2),
            subtitle: Text(formatDuration(episode.info.duration)),
            trailing: Icon(
              FluentIcons.play_48_filled,
              size: 35,
              color: context.scheme.primary,
            ),
            onTap: () => _playEpisode(context, episode, episodes),
          );
        },
      ),
    );
  }

  void _playEpisode(
    BuildContext context,
    xt.XTremeCodeEpisode episode,
    List<xt.XTremeCodeEpisode> episodes,
  ) {
    context.goTo(
      BlocProvider(
        create: (context) => VideoPlayerCubit()
          ..playEpisode(
            episodes.map((e) {
              final url = serviceLocator<xt.XtreamCodeClient>().seriesUrl(
                e.id ?? -1,
                e.containerExtension ?? 'mp4',
              );
              return url;
            }).toList(),
          ),
        child: VideoPlayerPage(title: episode.title ?? ''),
      ),
    );
  }
}
