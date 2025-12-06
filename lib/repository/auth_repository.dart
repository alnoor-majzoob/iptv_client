import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:iptv_client/core/app/service_locator.dart';
import 'package:iptv_client/core/util/user_info_ext.dart';
import 'package:iptv_client/core/util/xtream_helper.dart';
import 'package:iptv_client/data/hive_cache.dart';
import 'package:muxa_xtream/muxa_xtream.dart';

class AuthRepository {
  final HiveCache authCache;
  final FlutterSecureStorage storage;

  AuthRepository({required this.authCache, required this.storage});

  Future<bool> isAuthenticated() async {
    final source = await authCache.get(_userInfoKey);

    if (source == null) {
      return false;
    }

    final json = jsonDecode(source);
    final user = XtUserInfo.fromJson(json);

    if (user.isExpired()) {
      await authCache.invalidate(_userInfoKey);
      return false;
    }

    return true;
  }

  Future<XtreamClient?> getClientInfo() async {
    final userSource = await authCache.get(_userInfoKey);

    if (userSource == null) {
      return null;
    }

    final userJson = jsonDecode(userSource);
    final user = XtUserInfo.fromJson(userJson);
    final server = (await storage.read(key: _serverInfoKey));
    final password = (await storage.read(key: _passInfoKey));
    final portal = XtreamPortal.parse(server!);
    final credit = XtreamCredentials(
      username: user.username,
      password: password!,
    );

    return XtreamClient(
      portal,
      credit,
      logger: XtreamLogger((level, message) {
        print(message);
      }),
    );
  }

  Future<bool> login({
    required String url,
    required String username,
    required String password,
  }) async {
    final portal = XtreamPortal.parse(url);
    final credentials = XtreamCredentials(
      username: username,
      password: password,
    );

    final client = XtreamClient(portal, credentials);

    final info = await client.getUserAndServerInfo();

    if (info.user.isExpired() || !info.user.active) {
      return false;
    }

    final userSource = jsonEncode(info.user.toMap());
    await authCache.put(_userInfoKey, userSource);

    await storage.write(key: _serverInfoKey, value: url);
    await storage.write(key: _passInfoKey, value: password);

    serviceLocator.registerSingleton(client);
    serviceLocator.registerSingleton(
      createClient(
        client.portal.baseUri.toString(),
        client.credentials.username,
        client.credentials.password,
      ),
    );

    return true;
  }

  Future<void> logout() async {
    await authCache.invalidate(_userInfoKey);
    await authCache.invalidate(_serverInfoKey);
  }

  static const String _userInfoKey = 'user_info_key';
  static const String _serverInfoKey = 'server_info_key';
  static const String _passInfoKey = 'pass_key';
}
