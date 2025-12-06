import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iptv_client/core/app/service_locator.dart';
import 'package:iptv_client/core/widget/go_to_ext.dart';
import 'package:iptv_client/core/widget/loader.dart';
import 'package:iptv_client/features/auth/cubit/auth_cubit.dart';
import 'package:iptv_client/features/auth/page/login_page.dart';
import 'package:iptv_client/features/skeleton/cubit/skeleton_cubit.dart';
import 'package:iptv_client/features/skeleton/page/skeleton_page.dart';

class NourTvApp extends StatelessWidget {
  const NourTvApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(serviceLocator())..checkAuthState(),
      child: MaterialApp(
        builder: DevicePreview.appBuilder,
        locale: DevicePreview.locale(context),
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
          textTheme: GoogleFonts.changaOneTextTheme(),
        ),
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          body: BlocListener<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state is AuthAuthenticated) {
                context.goReplacement(
                  BlocProvider(
                    create: (contetx) => SkeletonCubit(),
                    child: SkeletonPage(),
                  ),
                );
              }

              if (state is AuthUnAuthenticated) {
                context.goReplacement(LoginPage());
              }
            },
            child: Loader(),
          ),
        ),
      ),
    );
  }
}
