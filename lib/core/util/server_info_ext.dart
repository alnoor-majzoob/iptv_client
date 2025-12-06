import 'package:muxa_xtream/muxa_xtream.dart';

extension ServerInfoExt on XtServerInfo {
  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    result.addAll({'base_url': baseUrl.toString()});
    if (serverName != null) {
      result.addAll({'server_name': serverName});
    }
    if (timezone != null) {
      result.addAll({'timezone': timezone});
    }
    if (https != null) {
      result.addAll({'https': https});
    }

    return result;
  }
}
