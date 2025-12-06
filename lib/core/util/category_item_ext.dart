import 'package:muxa_xtream/muxa_xtream.dart';

extension VodItemExt on XtVodItem {
  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    result.addAll({'stream_id': streamId});
    result.addAll({'name': name});
    result.addAll({'category_id': categoryId});
    if (posterUrl != null) {
      result.addAll({'poster': posterUrl});
    }

    return result;
  }
}

extension SeriesItemExt on XtSeriesItem {
  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    result.addAll({'series_id': seriesId});
    result.addAll({'name': name});
    result.addAll({'category_id': categoryId});
    if (posterUrl != null) {
      result.addAll({'poster': posterUrl});
    }

    return result;
  }
}

extension LiveChannelItemExt on XtLiveChannel {
  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    result.addAll({'stream_id': streamId});
    result.addAll({'name': name});
    if (logoUrl != null) {
      result.addAll({'logo': logoUrl});
    }
    result.addAll({'category_id': categoryId});
    if (epgChannelId != null) {
      result.addAll({'epg_channel_id': epgChannelId});
    }

    return result;
  }
}

extension VodDetailsExt on XtVodDetails {
  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    result.addAll({'stream_id': streamId});
    result.addAll({'name': name});
    if (plot != null) {
      result.addAll({'plot': plot});
    }
    if (rating != null) {
      result.addAll({'rating': rating});
    }
    if (year != null) {
      result.addAll({'year': year});
    }
    if (duration != null) {
      result.addAll({'duration': duration!.inSeconds});
    }
    if (posterUrl != null) {
      result.addAll({'poster': posterUrl});
    }

    return result;
  }
}
