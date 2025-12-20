import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iptv_client/features/library/utils/error_formatter.dart';

import 'package:iptv_client/repository/xtream_code_repository.dart';
import 'package:muxa_xtream/muxa_xtream.dart';

abstract class CategoryState {}

final class CategoryInitial extends CategoryState {}

final class CategoryLoading extends CategoryState {}

final class CategoryLoaded extends CategoryState {
  final List<XtCategory> categories;

  CategoryLoaded(this.categories);
}

final class CategoryError extends CategoryState {
  final String message;

  CategoryError({required this.message});
}

class CategoryCubit extends Cubit<CategoryState> {
  final XtreamCodeRepository repository;
  final String type;

  CategoryCubit({required this.repository, required this.type})
    : super(CategoryInitial());

  void getCategories() {
    emit(CategoryLoading());
    repository
        .getCategories(type)
        .then((categories) => emit(CategoryLoaded(categories)))
        .catchError((err) {
          String message = formatError(err);
          emit(CategoryError(message: message));
        });
  }
}
