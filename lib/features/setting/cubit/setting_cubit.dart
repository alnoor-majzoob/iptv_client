import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

class SettingState extends Equatable {
  final String liveExt;
  final int themeColor;
  const SettingState({this.liveExt = 'ts', required this.themeColor});

  @override
  List<Object?> get props => [liveExt, themeColor];

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    result.addAll({'liveExt': liveExt});
    result.addAll({'themeColor': themeColor});

    return result;
  }

  factory SettingState.fromMap(Map<String, dynamic> map) {
    return SettingState(
      liveExt: map['liveExt'] ?? '',
      themeColor: map['themeColor']?.toInt() ?? 0,
    );
  }

  String toJson() => json.encode(toMap());

  factory SettingState.fromJson(String source) =>
      SettingState.fromMap(json.decode(source));

  SettingState copyWith({String? liveExt, int? themeColor}) {
    return SettingState(
      liveExt: liveExt ?? this.liveExt,
      themeColor: themeColor ?? this.themeColor,
    );
  }
}

class SettingCubit extends HydratedCubit<SettingState> {
  SettingCubit()
    : super(SettingState(themeColor: Colors.indigoAccent.toARGB32()));

  void setColor(Color color) =>
      emit(state.copyWith(themeColor: color.toARGB32()));
  void setLiveExt(String liveExt) => emit(state.copyWith(liveExt: liveExt));

  @override
  fromJson(Map<String, dynamic> json) => SettingState.fromMap(json);

  @override
  Map<String, dynamic>? toJson(SettingState state) => state.toMap();
}
