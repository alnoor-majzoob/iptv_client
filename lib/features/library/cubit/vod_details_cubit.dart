import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iptv_client/features/library/utils/error_formatter.dart';

import 'package:iptv_client/repository/xtream_code_repository.dart';
import 'package:xtream_code_client/xtream_code_client.dart';

abstract class VodDetailsState {}

final class VodDetailsInitial extends VodDetailsState {}

final class VodDetailsLoading extends VodDetailsState {}

final class VodDetailsLoaded extends VodDetailsState {
  final XTremeCodeVodInfo details;

  VodDetailsLoaded(this.details);
}

final class VodDetailsError extends VodDetailsState {
  final String message;

  VodDetailsError({required this.message});
}

class VodDetailsCubit extends Cubit<VodDetailsState> {
  final XtreamCodeRepository repository;

  VodDetailsCubit({required this.repository}) : super(VodDetailsInitial());

  void getdetails(int id) {
    emit(VodDetailsLoading());
    repository
        .getVodDetails(id)
        .then((details) => emit(VodDetailsLoaded(details)))
        .catchError((err) {
          String message = formatError(err);
          emit(VodDetailsError(message: message));
        });
  }
}
