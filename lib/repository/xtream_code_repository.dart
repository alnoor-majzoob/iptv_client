import 'dart:convert';

import 'package:iptv_client/core/util/category_ext.dart';
import 'package:iptv_client/core/util/category_item_ext.dart';
import 'package:iptv_client/core/util/xtream_helper.dart';
import 'package:iptv_client/data/hive_cache.dart';
import 'package:muxa_xtream/muxa_xtream.dart';
import 'package:xtream_code_client/xtream_code_client.dart';

class XtreamCodeRepository {
  final XtreamClient client;
  final XtreamCodeClient detailsClient;
  final HiveCache vodCache;
  final HiveCache seriesCache;
  final HiveCache liveCache;
  final HiveCache categoryCache;
  final HiveCache epgCache;

  XtreamCodeRepository({
    required this.client,
    required this.detailsClient,
    required this.vodCache,
    required this.seriesCache,
    required this.liveCache,
    required this.categoryCache,
    required this.epgCache,
  });

  Future<List<XtCategory>> getCategories(String type) async {
    final key = _getCategoryKey(type);
    final cache = await categoryCache.get(key);

    if (cache != null) {
      final data = (jsonDecode(cache) as List);

      final result = data
          .map((e) => XtCategory.fromJson(e, kind: type))
          .toList();
      return result;
    }

    final categories = await _getCategories(type);

    final source = jsonEncode(categories.map((e) => e.toMap()).toList());
    categoryCache.put(key, source);

    return categories;
  }

  Future<List<dynamic>> getCategoryItems({
    required String type,
    required String categoryId,
  }) async {
    final key = '${_getCategoryKey(type)} || category_id = $categoryId';
    final cache = _getItemsCache(type);
    final source = await cache.get(key);
    final fromJson = _getCategoryItemFromJsonFactory(type);

    if (source != null) {
      final data = (jsonDecode(source) as List);

      final result = data.map((e) => fromJson(e)).toList();
      return result;
    }

    final items = await _getCategoryItems(type, categoryId);

    final sourceStr = jsonEncode(items.map((e) => _itemToJson(e)).toList());
    cache.put(key, sourceStr);

    return items;
  }

  Future<XTremeCodeVodInfo> getVodDetails(int id) async {
    final key = 'vod_details = $id';
    final cache = await vodCache.get(key);

    if (cache != null) {
      final json = jsonDecode(cache);

      return XTremeCodeVodInfo.fromJson(json);
    }

    final details = await detailsClient.vodInfo(mockVod(id));

    final source = jsonEncode(details.toJson());
    await vodCache.put(key, source);

    return details;
  }

  Future<XTremeCodeSeriesInfo> getSeriesDetails(int id) async {
    final key = 'series_details = $id';
    final cache = await seriesCache.get(key);

    if (cache != null) {
      final json = jsonDecode(cache);

      return XTremeCodeSeriesInfo.fromJson(json);
    }

    final details = await detailsClient.seriesInfo(mockSeries(id));

    final source = jsonEncode(details.toJson());
    await seriesCache.put(key, source);

    return details;
  }

  Future<EPG> getEgp() async {
    return await detailsClient.epg();
  }

  static const _vodCategoriesCacheKey = 'vod_cat_cache';
  static const _seriesCategoriesCacheKey = 'series_cat_cache';
  static const _liveCategoriesCacheKey = 'live_cat_cache';

  Future<List<XtCategory>> _getCategories(String type) {
    if (type == 'vod') {
      return client.getVodCategories();
    } else if (type == 'series') {
      return client.getSeriesCategories();
    } else {
      return client.getLiveCategories();
    }
  }

  Future<List<dynamic>> _getCategoryItems(String type, String categoryId) {
    if (type == 'vod') {
      return client.getVodStreams(categoryId: categoryId);
    } else if (type == 'series') {
      return client.getSeries(categoryId: categoryId);
    } else {
      return client.getLiveStreams(categoryId: categoryId);
    }
  }

  HiveCache _getItemsCache(String type) {
    if (type == 'vod') {
      return vodCache;
    } else if (type == 'series') {
      return seriesCache;
    } else {
      return liveCache;
    }
  }

  String _getCategoryKey(String type) {
    if (type == 'vod') {
      return _vodCategoriesCacheKey;
    } else if (type == 'series') {
      return _seriesCategoriesCacheKey;
    } else {
      return _liveCategoriesCacheKey;
    }
  }

  dynamic _getCategoryItemFromJsonFactory(String type) {
    if (type == 'vod') {
      return XtVodItem.fromJson;
    } else if (type == 'series') {
      return XtSeriesItem.fromJson;
    } else {
      return XtLiveChannel.fromJson;
    }
  }

  Future<void> clearCache() async {
    await categoryCache.clear();
    await vodCache.clear();
    await seriesCache.clear();
    await liveCache.clear();
  }

  _itemToJson(e) {
    if (e is XtVodItem) {
      return e.toMap();
    } else if (e is XtSeriesItem) {
      return e.toMap();
    } else {
      e as XtLiveChannel;
      return e.toMap();
    }
  }
}
