import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iptv_client/features/library/utils/error_formatter.dart';

import 'package:iptv_client/repository/xtream_code_repository.dart';

abstract class CategoryItemsState {}

final class CategoryItemsInitial extends CategoryItemsState {}

final class CategoryItemsLoading extends CategoryItemsState {}

final class CategoryItemsLoaded extends CategoryItemsState {
  final List items;

  CategoryItemsLoaded(this.items);
}

final class CategoryItemsError extends CategoryItemsState {
  final String message;

  CategoryItemsError({required this.message});
}

class CategoryItemsCubit extends Cubit<CategoryItemsState> {
  final XtreamCodeRepository repository;
  final String type;

  CategoryItemsCubit({required this.repository, required this.type})
    : super(CategoryItemsInitial());

  void loadItems(String categoryId) {
    emit(CategoryItemsLoading());
    repository
        .getCategoryItems(type: type, categoryId: categoryId)
        .then((items) => emit(CategoryItemsLoaded(items.cast())))
        .catchError((err) {
          String message = formatError(err);
          emit(CategoryItemsError(message: message));
        });
  }
}
