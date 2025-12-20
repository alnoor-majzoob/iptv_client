import 'package:flutter_cache_manager/flutter_cache_manager.dart';

class CustomImageCacheManager extends CacheManager {
  static const key = 'customImageCache';

  static final CustomImageCacheManager _instance =
      CustomImageCacheManager._internal();

  factory CustomImageCacheManager() => _instance;

  CustomImageCacheManager._internal()
    : super(
        Config(
          key,
          stalePeriod: const Duration(days: 14),
          maxNrOfCacheObjects: 500,
          repo: JsonCacheInfoRepository(databaseName: key),
          fileService: HttpFileService(),
        ),
      );
}
