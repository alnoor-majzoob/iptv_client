import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchState extends Equatable {
  final List orignal;
  final List filtered;
  const SearchState({required this.orignal, required this.filtered});

  SearchState copyWith({List? orignal, List? filtered}) {
    return SearchState(
      orignal: orignal ?? this.orignal,
      filtered: filtered ?? this.filtered,
    );
  }

  @override
  List<Object?> get props => [orignal, filtered];
}

class SearchCubit extends Cubit<SearchState> {
  SearchCubit(List items) : super(SearchState(orignal: items, filtered: items));

  void search(String key) {
    print('Search key: $key');
    if (key.isEmpty) {
      emit(state.copyWith(filtered: state.orignal));
      return;
    }

    final filtered = state.orignal
        .where((e) => e.name.toLowerCase().contains(key.toLowerCase()))
        .toList();
    emit(state.copyWith(filtered: filtered));
  }
}
