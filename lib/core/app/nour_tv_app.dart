import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iptv_client/core/app/service_locator.dart';
import 'package:iptv_client/core/widget/go_to_ext.dart';
import 'package:iptv_client/core/widget/loader.dart';
import 'package:iptv_client/features/auth/cubit/auth_cubit.dart';
import 'package:iptv_client/features/auth/page/login_page.dart';
import 'package:iptv_client/features/setting/cubit/setting_cubit.dart';
import 'package:iptv_client/features/skeleton/cubit/skeleton_cubit.dart';
import 'package:iptv_client/features/skeleton/page/skeleton_page.dart';

class NourTvApp extends StatelessWidget {
  const NourTvApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => AuthCubit(serviceLocator())..checkAuthState(),
        ),
        BlocProvider(create: (_) => SettingCubit()),
      ],
      child: BlocBuilder<SettingCubit, SettingState>(
        builder: (context, settingState) {
          return MaterialApp(
            builder: DevicePreview.appBuilder,
            locale: DevicePreview.locale(context),
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: Color(settingState.themeColor),
              ),
              textTheme: GoogleFonts.changaOneTextTheme(),
            ),
            home: Scaffold(
              body: BlocListener<AuthCubit, AuthState>(
                listener: (context, authState) {
                  if (authState is AuthAuthenticated) {
                    context.goReplacement(
                      MultiBlocProvider(
                        providers: [
                          BlocProvider(create: (_) => SkeletonCubit()),
                          BlocProvider.value(value: context.read<AuthCubit>()),
                        ],
                        child: const SkeletonPage(),
                      ),
                    );
                  }

                  if (authState is AuthUnAuthenticated) {
                    context.goReplacement(
                      BlocProvider.value(
                        value: context.read<AuthCubit>(),
                        child: const LoginPage(),
                      ),
                    );
                  }
                },
                child: Loader(),
              ),
            ),
          );
        },
      ),
    );
  }
}
