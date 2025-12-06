import 'dart:convert';

import 'package:hive/hive.dart';

class HiveCache {
  final Box<String> cacheBox;

  HiveCache._(this.cacheBox);

  static Future<HiveCache> init(String boxName) async {
    final box = await Hive.openBox<String>(boxName);

    return HiveCache._(box);
  }

  Future<void> put(String key, String data, {Duration? ttl}) async {
    final timestamp = DateTime.now();
    final entery = _CacheEntery(timestamp: timestamp, data: data, ttl: ttl);

    await cacheBox.put(key, entery.toJson());
  }

  Future<String?> get(String key) async {
    final source = cacheBox.get(key);

    if (source == null) {
      return null;
    }

    final entery = _CacheEntery.fromJson(source);
    if (entery.ttl != null) {
      final diff = DateTime.now().difference(entery.timestamp);
      final comp = entery.ttl!.compareTo(diff);

      if (comp <= 0) {
        await cacheBox.delete(key);
        return null;
      }
    }

    return entery.data;
  }

  Future<void> invalidate(String key) async {
    await cacheBox.delete(key);
  }

  Future<void> clear() async {
    await cacheBox.clear();
  }
}

class _CacheEntery {
  final DateTime timestamp;
  final Duration? ttl;
  final String data;

  _CacheEntery({required this.timestamp, this.ttl, required this.data});

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    result.addAll({'timestamp': timestamp.millisecondsSinceEpoch});
    result.addAll({'ttl': ttl?.inMilliseconds});
    result.addAll({'data': data});

    return result;
  }

  factory _CacheEntery.fromMap(Map<String, dynamic> map) {
    return _CacheEntery(
      timestamp: DateTime.fromMillisecondsSinceEpoch(map['timestamp']),
      ttl: map['ttl'] == null ? null : Duration(milliseconds: map['ttl']),
      data: map['data'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory _CacheEntery.fromJson(String source) =>
      _CacheEntery.fromMap(json.decode(source));
}
