import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:iptv_client/core/app/nour_tv_app.dart';
import 'package:iptv_client/core/app/service_locator.dart';

void main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDeps();

  runApp(
    DevicePreview(
      enabled: kDebugMode,
      builder: (context) {
        return NourTvApp();
      },
    ),
  );
}
