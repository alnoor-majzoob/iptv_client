import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iptv_client/core/util/theme_ext.dart';
import 'package:iptv_client/core/widget/go_to_ext.dart';
import 'package:iptv_client/core/widget/info_dialog.dart';
import 'package:iptv_client/features/auth/cubit/auth_cubit.dart';
import 'package:iptv_client/features/auth/widget/auth_button.dart';
import 'package:iptv_client/features/auth/widget/auth_field.dart';
import 'package:iptv_client/features/skeleton/cubit/skeleton_cubit.dart';
import 'package:iptv_client/features/skeleton/page/skeleton_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();
  final urlController = TextEditingController();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                FluentIcons.tv_24_filled,
                size: 105,
                color: context.scheme.primary,
              ),

              const SizedBox(height: 35),
              AuthField(
                controller: urlController,
                hint: 'Url',
                icon: FluentIcons.link_48_filled,
                validator: (v) {
                  if (v == null) {
                    return 'This field is required';
                  }

                  if (v.isEmpty) {
                    return 'This fild is empty';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 15),
              AuthField(
                controller: usernameController,
                hint: 'Username',
                icon: FluentIcons.person_48_filled,
                validator: (v) {
                  if (v == null) {
                    return 'This field is required';
                  }

                  if (v.isEmpty) {
                    return 'This fild is empty';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 15),
              AuthField(
                controller: passwordController,
                hint: 'Password',
                icon: FluentIcons.password_48_filled,
                validator: (v) {
                  if (v == null) {
                    return 'This field is required';
                  }

                  if (v.isEmpty) {
                    return 'This fild is empty';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 35),
              BlocBuilder<AuthCubit, AuthState>(
                builder: (context, state) {
                  return AuthButton(
                    text: 'Login',
                    isLoading: state is AuthLoading,
                    onClick: _onLogin,
                  );
                },
              ),
              BlocListener<AuthCubit, AuthState>(
                listenWhen: (context, state) =>
                    state is AuthError || state is AuthAuthenticated,
                listener: (context, state) {
                  if (state is AuthError) {
                    InfoDialog.show(
                      context: context,
                      title: 'Login Error',
                      body: state.message,
                    );
                  }

                  if (state is AuthAuthenticated) {
                    context.goReplacement(
                      BlocProvider(
                        create: (context) => SkeletonCubit(),
                        child: SkeletonPage(),
                      ),
                    );
                  }
                },
                child: SizedBox(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onLogin() {
    final isValidLoginData = formKey.currentState?.validate() == true;

    if (isValidLoginData) {
      final url = urlController.text;
      final username = usernameController.text;
      final password = passwordController.text;

      context.read<AuthCubit>().login(
        url: url,
        username: username,
        password: password,
      );
    }
  }
}
