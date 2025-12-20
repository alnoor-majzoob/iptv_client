import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iptv_client/features/library/utils/error_formatter.dart';

import 'package:iptv_client/repository/xtream_code_repository.dart';
import 'package:xtream_code_client/xtream_code_client.dart';

abstract class SeriesDetailsState {}

final class SeriesDetailsInitial extends SeriesDetailsState {}

final class SeriesDetailsLoading extends SeriesDetailsState {}

final class SeriesDetailsLoaded extends SeriesDetailsState {
  final XTremeCodeSeriesInfo details;

  SeriesDetailsLoaded(this.details);
}

final class SeriesDetailsError extends SeriesDetailsState {
  final String message;

  SeriesDetailsError({required this.message});
}

class SeriesDetailsCubit extends Cubit<SeriesDetailsState> {
  final XtreamCodeRepository repository;

  SeriesDetailsCubit({required this.repository})
    : super(SeriesDetailsInitial());

  void getdetails(int id) {
    emit(SeriesDetailsLoading());
    repository
        .getSeriesDetails(id)
        .then((details) => emit(SeriesDetailsLoaded(details)))
        .catchError((err) {
          String message = formatError(err);
          emit(SeriesDetailsError(message: message));
        });
  }
}
