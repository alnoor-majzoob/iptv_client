import 'package:muxa_xtream/muxa_xtream.dart';

extension UserInfoExt on XtUserInfo {
  bool isExpired() {
    final now = DateTime.now();
    if (expiresAt != null && now.isAfter(expiresAt!)) {
      return true;
    }

    return false;
  }

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    result.addAll({'username': username});
    result.addAll({'active': active});
    if (expiresAt != null) {
      result.addAll({'expires_at': expiresAt!.millisecondsSinceEpoch});
    }
    if (maxConnections != null) {
      result.addAll({'max_connections': maxConnections});
    }
    if (trial != null) {
      result.addAll({'trial': trial});
    }

    return result;
  }
}
