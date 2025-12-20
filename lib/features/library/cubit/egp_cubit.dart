import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iptv_client/features/library/utils/error_formatter.dart';

import 'package:iptv_client/repository/xtream_code_repository.dart';
import 'package:xtream_code_client/xtream_code_client.dart';

abstract class EGPState {}

final class EGPInitial extends EGPState {}

final class EGPLoading extends EGPState {}

final class EGPLoaded extends EGPState {
  final EPG egp;

  EGPLoaded(this.egp);
}

final class EGPError extends EGPState {
  final String message;

  EGPError({required this.message});
}

class EGPCubit extends Cubit<EGPState> {
  final XtreamCodeRepository repository;

  EGPCubit({required this.repository}) : super(EGPInitial());

  void getegp() {
    emit(EGPLoading());
    repository.getEgp().then((egp) => emit(EGPLoaded(egp))).catchError((err) {
      String message = formatError(err);
      emit(EGPError(message: message));
    });
  }
}
