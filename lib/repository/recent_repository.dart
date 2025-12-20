import 'dart:convert';

import 'package:iptv_client/core/util/category_item_ext.dart';
import 'package:iptv_client/data/hive_cache.dart';
import 'package:muxa_xtream/muxa_xtream.dart';

class RecentRepository {
  final HiveCache recentCache;

  RecentRepository({required this.recentCache});

  Future<void> putVod(XtVodItem vod) async {
    final data = await recentCache.get(_vodCache) ?? '[]';
    final list = jsonDecode(data) as List;
    list.insert(0, vod.toMap());

    await recentCache.put(_vodCache, jsonEncode(list));
  }

  Future<List<XtVodItem>> getVods() async {
    final data = await recentCache.get(_vodCache) ?? '[]';
    final list = jsonDecode(data) as List;

    return list.map((e) => XtVodItem.fromJson(e)).toList();
  }

  final _vodCache = 'vod_recent_cache';
}
