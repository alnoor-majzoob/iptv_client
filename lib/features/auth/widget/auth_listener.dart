import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:iptv_client/core/widget/go_to_ext.dart';
import 'package:iptv_client/features/auth/cubit/auth_cubit.dart';
import 'package:iptv_client/features/auth/page/login_page.dart';

class AuthListener extends StatelessWidget {
  final Widget child;

  const AuthListener({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthUnAuthenticated) {
          context.goAndPop(LoginPage());
        }
      },
      child: child,
    );
  }
}
