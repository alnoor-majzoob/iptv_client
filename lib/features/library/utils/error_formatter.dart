import 'dart:io';

import 'package:muxa_xtream/muxa_xtream.dart';

String formatError(dynamic err) {
  String message = err.toString();

  if (err.runtimeType.toString() == '_ClientSocketException' ||
      message.toLowerCase().contains('client') ||
      message.toLowerCase().contains('socket')) {
    message = 'Connection error, please check your internet connection.';
  }

  print(err.runtimeType);

  if (err is XtNetworkError) {
    if (err.cause is SocketException) {
      message = 'Connection error, please check your internet connection.';
    }
  }

  return message;
}
