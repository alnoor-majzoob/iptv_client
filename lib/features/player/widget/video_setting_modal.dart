import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:media_kit/media_kit.dart';

import 'package:iptv_client/core/util/theme_ext.dart';
import 'package:iptv_client/features/player/cubit/video_player_cubit.dart';
// / Import your cubit file here

class VideoSettingsModal extends StatelessWidget {
  final String selectedAspectRatio;
  final Function(String) onAspectRatioChanged;

  const VideoSettingsModal({
    super.key,
    required this.selectedAspectRatio,
    required this.onAspectRatioChanged,
  });

  /// Static method to easily show the modal from anywhere
  static void show(
    BuildContext context,
    String aspecRatio,
    Function(String) onAspectRatioChanged,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent, // Important for the rounded look
      isScrollControlled: true, // Allows height flexibility
      builder: (_) => BlocProvider.value(
        value: context.read<VideoPlayerCubit>(), // Pass existing Cubit
        child: VideoSettingsModal(
          onAspectRatioChanged: onAspectRatioChanged,
          selectedAspectRatio: aspecRatio,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.5, // Half screen height
      decoration: const BoxDecoration(
        color: Color(0xFF1E1E1E), // Deep dark grey
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: DefaultTabController(
        length: 4,
        child: Column(
          children: [
            // --- Handle Bar ---
            Center(
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: context.scheme.surface.withAlpha(120),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),

            // --- Tabs ---
            TabBar(
              indicatorColor: context.scheme.primary, // Your brand color
              labelColor: Colors.white,
              unselectedLabelColor: context.scheme.surface.withAlpha(120),
              dividerColor: Colors.transparent,
              tabs: [
                Tab(icon: Icon(Icons.high_quality), text: "Quality"),
                Tab(icon: Icon(Icons.audiotrack), text: "Audio"),
                Tab(icon: Icon(Icons.subtitles), text: "Subtitles"),
                Tab(
                  icon: Icon(FluentIcons.ratio_one_to_one_24_filled),
                  text: "AspectRatio",
                ),
              ],
            ),

            const Divider(height: 1, color: Colors.white10),

            // --- Tab Views ---
            Expanded(
              child: BlocBuilder<VideoPlayerCubit, VideoPlayerState>(
                builder: (context, state) {
                  return TabBarView(
                    children: [
                      // 1. Video Quality Tab
                      _buildList<VideoTrack>(
                        context: context,
                        items: state.videoTracks,
                        selectedItem: state.currentVideoTrack,
                        labelBuilder: TrackFormatter.formatVideo,
                        onTap: (track) {
                          context.read<VideoPlayerCubit>().setVideoQuality(
                            track,
                          );
                          Navigator.pop(context); // Optional: close on select
                        },
                      ),

                      // 2. Audio Tab
                      _buildList<AudioTrack>(
                        context: context,
                        items: state.audioTracks,
                        selectedItem: state.currentAudioTrack,
                        labelBuilder: TrackFormatter.formatAudio,
                        onTap: (track) {
                          context.read<VideoPlayerCubit>().setAudioTrack(track);
                          Navigator.pop(context);
                        },
                      ),

                      // 3. Subtitles Tab
                      _buildList<SubtitleTrack>(
                        context: context,
                        items: state.subtitleTracks,
                        selectedItem: state.currentSubtitleTrack,
                        labelBuilder: TrackFormatter.formatSubtitle,
                        onTap: (track) {
                          context.read<VideoPlayerCubit>().setSubtitleTrack(
                            track,
                          );
                          Navigator.pop(context);
                        },
                      ),

                      // 4. AspectRatio Tab
                      _buildList<String>(
                        context: context,
                        items: ['Default', 'Fill', '1:1', '4:3', '16:9'],
                        selectedItem: selectedAspectRatio,
                        labelBuilder: (e) => e,
                        onTap: (e) {
                          onAspectRatioChanged(e);
                          Navigator.pop(context);
                        },
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Generic List Builder ---
  Widget _buildList<T>({
    required BuildContext context,
    required List<T> items,
    required T? selectedItem,
    required String Function(T) labelBuilder,
    required Function(T) onTap,
  }) {
    if (items.isEmpty) {
      return Center(
        child: Text(
          "No tracks available",
          style: TextStyle(color: context.scheme.surface.withAlpha(120)),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 10),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final isSelected = item == selectedItem;
        final label = labelBuilder(item);

        return ListTile(
          onTap: () => onTap(item),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 4,
          ),

          // Leading Icon (Optional: adds visual weight)
          leading: isSelected
              ? Icon(Icons.check_circle, color: context.scheme.primary)
              : Icon(
                  Icons.circle_outlined,
                  color: context.scheme.surface.withAlpha(120),
                ),

          title: Text(
            label,
            style: TextStyle(
              color: isSelected
                  ? Colors.white
                  : context.scheme.surface.withAlpha(120),
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              fontSize: 16,
            ),
          ),

          // Selection Highlight Background (Optional)
          tileColor: isSelected ? Colors.white.withOpacity(0.05) : null,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        );
      },
    );
  }
}

class TrackFormatter {
  static String formatVideo(VideoTrack track) {
    if (track.id == 'no') {
      return 'None';
    }

    if (track.id == 'auto') {
      return 'Auto';
    }
    // If it's an auto track or undefined
    if (track.w == null || track.h == null) return "Auto / Default";

    // Convert 1920x1080 to "1080p"
    String resolution = "${track.h}p";

    // detailed info for tech-savvy users (optional)
    String bitrate = track.bitrate != null
        ? " • ${(track.bitrate! / 1000000).toStringAsFixed(1)} Mbps"
        : "";

    return "$resolution$bitrate";
  }

  static String formatAudio(AudioTrack track) {
    if (track.id == 'no') {
      return 'None';
    }

    if (track.id == 'auto') {
      return 'Auto';
    }

    String lang = track.language?.toUpperCase() ?? "UND";
    String title = track.title ?? "";
    return title.isNotEmpty ? "$lang - $title" : lang;
  }

  static String formatSubtitle(SubtitleTrack track) {
    if (track.id == 'no') {
      return 'None';
    }

    if (track.id == 'auto') {
      return 'Auto';
    }

    String lang = track.language?.toUpperCase() ?? "UND";
    String title = track.title ?? "";
    return title.isNotEmpty ? "$lang - $title" : lang;
  }
}
