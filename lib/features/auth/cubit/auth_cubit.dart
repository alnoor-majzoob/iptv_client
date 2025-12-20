import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iptv_client/repository/auth_repository.dart';
import 'package:muxa_xtream/muxa_xtream.dart';

abstract class AuthState {}

final class AuthInitial extends AuthState {}

final class AuthLoading extends AuthState {}

final class AuthAuthenticated extends AuthState {}

final class AuthUnAuthenticated extends AuthState {}

final class AuthError extends AuthState {
  final String message;

  AuthError({required this.message});
}

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository authRepository;

  AuthCubit(this.authRepository) : super(AuthInitial());

  void checkAuthState() {
    emit(AuthLoading());
    authRepository
        .isAuthenticated()
        .then(
          (isAuthenticated) => emit(
            isAuthenticated ? AuthAuthenticated() : AuthUnAuthenticated(),
          ),
        )
        .catchError((err) {
          emit(AuthError(message: err.toString()));
        });
  }

  void login({
    required String url,
    required String username,
    required String password,
  }) {
    emit(AuthLoading());
    authRepository
        .login(url: url, username: username, password: password)
        .then(
          (isAuthenticated) => emit(
            isAuthenticated ? AuthAuthenticated() : AuthUnAuthenticated(),
          ),
        )
        .catchError((err) {
          var message = _handlerLoginError(err);
          emit(AuthError(message: message));
        });
  }

  void logout() {
    emit(AuthLoading());
    authRepository.logout().then((_) => emit(AuthUnAuthenticated())).catchError(
      (err) {
        print(err.toString());
        emit(AuthError(message: err.toString()));
      },
    );
  }

  String _handlerLoginError(err) {
    var message = err.toString();
    print(message);
    if (err is FormatException || err is ArgumentError) {
      message = 'Invalid url';
    }

    if (err is XtNetworkError && err.message.contains('404')) {
      message = 'Invalid url';
    }

    if (err is SocketException ||
        (err is XtNetworkError && err.cause is SocketException)) {
      message = 'Connection error, please try again later';
    }

    return message;
  }
}
