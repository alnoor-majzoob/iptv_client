import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iptv_client/features/player/cubit/video_player_cubit.dart';
import 'package:iptv_client/features/player/widget/video_setting_modal.dart';
import 'package:media_kit_video/media_kit_video.dart';

class VideoPlayerPage extends StatefulWidget {
  const VideoPlayerPage({super.key});

  @override
  State<VideoPlayerPage> createState() => _VideoPlayerPageState();
}

class _VideoPlayerPageState extends State<VideoPlayerPage> {
  String aspectRatio = 'Default';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: BlocBuilder<VideoPlayerCubit, VideoPlayerState>(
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
                  controls: (state) => MaterialDesktopVideoControlsTheme(
                    normal: themeData(context),
                    fullscreen: themeData(context),
                    child: MaterialDesktopVideoControls(state),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  MaterialDesktopVideoControlsThemeData themeData(BuildContext context) {
    return MaterialDesktopVideoControlsThemeData(
      seekBarBufferColor: ColorScheme.of(
        context,
      ).primaryContainer.withValues(alpha: 0.25),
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
