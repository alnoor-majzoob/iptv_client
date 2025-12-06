import 'package:flutter_bloc/flutter_bloc.dart';

class SkeletonCubit extends Cubit<int> {
  SkeletonCubit() : super(0);

  void selectPage(int index) {
    emit(index);
  }
}
