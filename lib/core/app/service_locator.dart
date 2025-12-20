import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:iptv_client/core/util/xtream_helper.dart';
import 'package:iptv_client/data/hive_cache.dart';
import 'package:iptv_client/repository/auth_repository.dart';
import 'package:iptv_client/repository/recent_repository.dart';
import 'package:iptv_client/repository/xtream_code_repository.dart';
import 'package:media_kit/media_kit.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

final serviceLocator = GetIt.instance;

class ServiceLocatorInstances {
  ServiceLocatorInstances._();

  static const authCache = 'auth_cache';
  static const categoryCache = 'category_cache';
  static const vodCache = 'vod_cache';
  static const seriesCache = 'series_cache';
  static const liveCache = 'live_cache';
  static const egpCache = 'egp_cache';
  static const recentCache = 'recent_cache';
}

Future<void> initDeps() async {
  serviceLocator.allowReassignment = true;
  MediaKit.ensureInitialized();
  await _initHiveCaches();
  await _initRepos();
}

Future<void> _initHiveCaches() async {
  final docDir = await getApplicationDocumentsDirectory();
  final cachePath = p.join(docDir.path, 'cache');
  final hydratedBlocPath = p.join(docDir.path, 'state');

  Hive.init(cachePath);
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: Directory(hydratedBlocPath),
  );

  final authCache = await HiveCache.init(ServiceLocatorInstances.authCache);
  final vodCache = await HiveCache.init(ServiceLocatorInstances.seriesCache);
  final seriesCache = await HiveCache.init(ServiceLocatorInstances.seriesCache);
  final liveCache = await HiveCache.init(ServiceLocatorInstances.liveCache);
  final categoryCache = await HiveCache.init(
    ServiceLocatorInstances.categoryCache,
  );
  final egpCache = await HiveCache.init(ServiceLocatorInstances.egpCache);
  final recentCache = await HiveCache.init(ServiceLocatorInstances.recentCache);

  serviceLocator.registerLazySingleton(
    () => authCache,
    instanceName: ServiceLocatorInstances.authCache,
  );
  serviceLocator.registerLazySingleton(
    () => vodCache,
    instanceName: ServiceLocatorInstances.vodCache,
  );
  serviceLocator.registerLazySingleton(
    () => seriesCache,
    instanceName: ServiceLocatorInstances.seriesCache,
  );
  serviceLocator.registerLazySingleton(
    () => liveCache,
    instanceName: ServiceLocatorInstances.liveCache,
  );
  serviceLocator.registerLazySingleton(
    () => categoryCache,
    instanceName: ServiceLocatorInstances.categoryCache,
  );
  serviceLocator.registerLazySingleton(
    () => egpCache,
    instanceName: ServiceLocatorInstances.egpCache,
  );
  serviceLocator.registerLazySingleton(
    () => recentCache,
    instanceName: ServiceLocatorInstances.recentCache,
  );
}

Future<void> _initRepos() async {
  final authRepository = AuthRepository(
    authCache: serviceLocator(instanceName: ServiceLocatorInstances.authCache),
    storage: FlutterSecureStorage(),
  );

  final client = await authRepository.getClientInfo();

  if (client != null) {
    serviceLocator.registerLazySingleton(() => client);
    serviceLocator.registerSingleton(
      createClient(
        client.portal.baseUri.toString(),
        client.credentials.username,
        client.credentials.password,
      ),
    );
  }

  serviceLocator.registerLazySingleton(
    () => RecentRepository(
      recentCache: serviceLocator(
        instanceName: ServiceLocatorInstances.recentCache,
      ),
    ),
  );

  serviceLocator.registerLazySingleton(() => authRepository);
}

XtreamCodeRepository getXtreamRepository() {
  return XtreamCodeRepository(
    client: serviceLocator(),
    detailsClient: serviceLocator(),
    vodCache: serviceLocator(instanceName: ServiceLocatorInstances.vodCache),
    seriesCache: serviceLocator(
      instanceName: ServiceLocatorInstances.seriesCache,
    ),
    liveCache: serviceLocator(instanceName: ServiceLocatorInstances.liveCache),
    categoryCache: serviceLocator(
      instanceName: ServiceLocatorInstances.categoryCache,
    ),
    epgCache: serviceLocator(instanceName: ServiceLocatorInstances.egpCache),
  );
}
