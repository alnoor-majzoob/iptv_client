import 'package:muxa_xtream/muxa_xtream.dart';

extension CategoryExt on XtCategory {
  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    result.addAll({'category_id': id});
    result.addAll({'category_name': name});

    return result;
  }
}
