import 'dart:async';

import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:media_kit_video/media_kit_video.dart';

import 'package:iptv_client/features/player/cubit/video_player_cubit.dart';
import 'package:iptv_client/features/player/widget/video_setting_modal.dart';

class VideoPlayerPage extends StatefulWidget {
  final String title;
  const VideoPlayerPage({super.key, required this.title});

  @override
  State<VideoPlayerPage> createState() => _VideoPlayerPageState();
}

class _VideoPlayerPageState extends State<VideoPlayerPage> {
  String aspectRatio = 'Default';
  Timer? showTitleTimer;

  @override
  void initState() {
    sheduleTitleToggle();
    super.initState();
  }

  void sheduleTitleToggle() {
    showTitleTimer = Timer(Duration(seconds: 3), () {
      if (context.read<VideoPlayerCubit>().state.showTitle) {
        context.read<VideoPlayerCubit>().toggleTitle();
      }
    });
  }

  void onShowTitle() {
    showTitleTimer?.cancel();

    if (context.read<VideoPlayerCubit>().state.showTitle) {
      context.read<VideoPlayerCubit>().toggleTitle();
      return;
    }

    context.read<VideoPlayerCubit>().toggleTitle();
    sheduleTitleToggle();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: GestureDetector(
          onTap: onShowTitle,
          child: BlocBuilder<VideoPlayerCubit, VideoPlayerState>(
            buildWhen: (previous, current) =>
                previous.showTitle != current.showTitle,
            builder: (context, state) {
              return AnimatedOpacity(
                opacity: state.showTitle ? 1 : 0,
                duration: Duration(),
                child: Text(widget.title),
              );
            },
          ),
        ),
      ),
      body: BlocBuilder<VideoPlayerCubit, VideoPlayerState>(
        buildWhen: (previous, current) =>
            previous.showTitle == current.showTitle,
        builder: (context, state) {
          return Stack(
            children: [
              Positioned.fill(
                child: Video(
                  width: double.infinity,
                  height: double.infinity,
                  fit: aspectRatio.toLowerCase() == 'fill'
                      ? BoxFit.fill
                      : BoxFit.contain,
                  aspectRatio:
                      aspectRatio.toLowerCase() == 'default' ||
                          aspectRatio.toLowerCase() == 'fill'
                      ? 16 / 9
                      : () {
                          final values = aspectRatio
                              .split(':')
                              .map((e) => double.parse(e))
                              .toList();
                          return values[0] / values[1];
                        }(),
                  controller: VideoController(
                    context.read<VideoPlayerCubit>().player,
                  ),
                  controls: (state) => MaterialVideoControlsTheme(
                    normal: themeData(context),
                    fullscreen: themeData(context),
                    child: MaterialVideoControls(state),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  MaterialVideoControlsThemeData themeData(BuildContext context) {
    return MaterialVideoControlsThemeData(
      seekBarBufferColor: ColorScheme.of(
        context,
      ).primary.withValues(alpha: 0.25),
      seekBarColor: ColorScheme.of(context).primary.withValues(alpha: 0.10),
      seekBarThumbColor: ColorScheme.of(context).primary,
      seekBarPositionColor: ColorScheme.of(context).primary,
      primaryButtonBar: [MaterialDesktopPositionIndicator()],
      bottomButtonBar: [
        MaterialDesktopSkipPreviousButton(),
        MaterialDesktopPlayOrPauseButton(),
        MaterialDesktopSkipNextButton(),
        Spacer(),
        MaterialCustomButton(
          onPressed: () {
            VideoSettingsModal.show(context, aspectRatio, (value) {
              setState(() {
                aspectRatio = value;
              });
            });
          },
          icon: Icon(FluentIcons.settings_48_filled),
        ),
        MaterialDesktopFullscreenButton(),
      ],
    );
  }
}
