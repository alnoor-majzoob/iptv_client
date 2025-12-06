import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:media_kit/media_kit.dart';

enum PlayerStatus { initial, loading, playing, paused, error }

class VideoPlayerState extends Equatable {
  final PlayerStatus status;
  final String? errorMessage;

  // Track Lists (Available options)
  final List<VideoTrack> videoTracks;
  final List<AudioTrack> audioTracks;
  final List<SubtitleTrack> subtitleTracks;

  // Currently Selected Tracks
  final VideoTrack? currentVideoTrack;
  final AudioTrack? currentAudioTrack;
  final SubtitleTrack? currentSubtitleTrack;

  const VideoPlayerState({
    this.status = PlayerStatus.initial,
    this.errorMessage,
    this.videoTracks = const [],
    this.audioTracks = const [],
    this.subtitleTracks = const [],
    this.currentVideoTrack,
    this.currentAudioTrack,
    this.currentSubtitleTrack,
  });

  VideoPlayerState copyWith({
    PlayerStatus? status,
    String? errorMessage,
    List<VideoTrack>? videoTracks,
    List<AudioTrack>? audioTracks,
    List<SubtitleTrack>? subtitleTracks,
    VideoTrack? currentVideoTrack,
    AudioTrack? currentAudioTrack,
    SubtitleTrack? currentSubtitleTrack,
  }) {
    return VideoPlayerState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      videoTracks: videoTracks ?? this.videoTracks,
      audioTracks: audioTracks ?? this.audioTracks,
      subtitleTracks: subtitleTracks ?? this.subtitleTracks,
      currentVideoTrack: currentVideoTrack ?? this.currentVideoTrack,
      currentAudioTrack: currentAudioTrack ?? this.currentAudioTrack,
      currentSubtitleTrack: currentSubtitleTrack ?? this.currentSubtitleTrack,
    );
  }

  @override
  List<Object?> get props => [
    status,
    errorMessage,
    videoTracks,
    audioTracks,
    subtitleTracks,
    currentVideoTrack,
    currentAudioTrack,
    currentSubtitleTrack,
  ];
}

class VideoPlayerCubit extends Cubit<VideoPlayerState> {
  late final Player player;

  // Subscriptions to sync Player state with Cubit state
  StreamSubscription? _tracksSubscription;
  StreamSubscription? _trackSubscription;
  StreamSubscription? _playingSubscription;

  VideoPlayerCubit() : super(const VideoPlayerState()) {
    // 1. Initialize Player
    player = Player(
      configuration: const PlayerConfiguration(
        // Enable hardware acceleration for performance
        vo: 'gpu',
      ),
    );

    _initListeners();
  }

  void _initListeners() {
    // Listen to available tracks (Video/Audio/Sub) updates
    _tracksSubscription = player.stream.tracks.listen((tracks) {
      emit(
        state.copyWith(
          videoTracks: tracks.video,
          audioTracks: tracks.audio,
          subtitleTracks: tracks.subtitle,
        ),
      );
    });

    // Listen to currently selected track changes
    _trackSubscription = player.stream.track.listen((track) {
      emit(
        state.copyWith(
          currentVideoTrack: track.video,
          currentAudioTrack: track.audio,
          currentSubtitleTrack: track.subtitle,
        ),
      );
    });

    // Listen to playing/buffering status
    _playingSubscription = player.stream.playing.listen((isPlaying) {
      emit(
        state.copyWith(
          status: isPlaying ? PlayerStatus.playing : PlayerStatus.paused,
        ),
      );
    });

    // Listen for errors
    player.stream.error.listen((event) {
      emit(state.copyWith(status: PlayerStatus.error, errorMessage: event));
    });
  }

  // =========================================================
  // PLAYBACK METHODS
  // =========================================================

  /// Optimizes the player for Low Latency Live Streaming
  Future<void> playLiveChannel(String url) async {
    emit(state.copyWith(status: PlayerStatus.loading));

    try {
      // Set properties directly on the MPV backend for Live
      // 'network-caching': 0 or very low to reduce latency
      final native = player.platform;
      if (native is NativePlayer) {
        await native.setProperty('network-caching', '0');
        await native.setProperty('cache', 'no');

        // 'demuxer-max-bytes': Limit buffer size to prevent lagging behind live edge
        await native.setProperty('demuxer-max-bytes', '500KiB');

        await native.open(Media(url));
      }
    } catch (e) {
      emit(
        state.copyWith(status: PlayerStatus.error, errorMessage: e.toString()),
      );
    }
  }

  /// Optimizes the player for High Buffer VOD (Smooth playback)
  Future<void> playVod(String url) async {
    emit(state.copyWith(status: PlayerStatus.loading));

    try {
      // Enable cache and give it a healthy buffer size (e.g., 100MB)
      // VideoCaching.precache(url);
      await player.open(Media(url));
    } catch (e) {
      emit(
        state.copyWith(status: PlayerStatus.error, errorMessage: e.toString()),
      );
    }
  }

  /// Plays a list of episodes (Playlist)
  Future<void> playEpisode(List<String> urls, {int initialIndex = 0}) async {
    emit(state.copyWith(status: PlayerStatus.loading));

    try {
      // Use VOD settings for episodes
      final native = player.platform;
      if (native is NativePlayer) {
        await native.setProperty('cache', 'yes');
        await native.setProperty('demuxer-max-bytes', '50MiB');

        final playlist = Playlist(
          urls.map((url) => Media(url)).toList(),
          index: initialIndex,
        );

        await native.open(playlist);
      }
    } catch (e) {
      emit(
        state.copyWith(status: PlayerStatus.error, errorMessage: e.toString()),
      );
    }
  }

  // =========================================================
  // TRACK MANAGEMENT (Qualities, Audio, Subs)
  // =========================================================

  Future<void> setVideoQuality(VideoTrack track) async {
    await player.setVideoTrack(track);
    // State is updated automatically via the listener
  }

  Future<void> setAudioTrack(AudioTrack track) async {
    await player.setAudioTrack(track);
  }

  Future<void> setSubtitleTrack(SubtitleTrack track) async {
    await player.setSubtitleTrack(track);
  }

  void togglePlayPause() {
    player.playOrPause();
  }

  @override
  Future<void> close() {
    _tracksSubscription?.cancel();
    _trackSubscription?.cancel();
    _playingSubscription?.cancel();
    player.dispose();
    return super.close();
  }
}
