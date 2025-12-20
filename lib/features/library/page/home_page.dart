import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iptv_client/core/widget/erro_text.dart';
import 'package:iptv_client/core/widget/go_to_ext.dart';
import 'package:iptv_client/core/widget/loader.dart';
import 'package:iptv_client/features/auth/cubit/auth_cubit.dart';
import 'package:iptv_client/features/library/cubit/egp_cubit.dart';
import 'package:iptv_client/features/setting/page/setting_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppBar(
          title: Text('Nour Tv'),
          centerTitle: true,
          scrolledUnderElevation: 0,
          backgroundColor: Colors.transparent,
          actions: [
            IconButton(
              onPressed: () {
                context.goTo(
                  BlocProvider.value(
                    value: context.read<AuthCubit>(),
                    child: SettingPage(),
                  ),
                );
              },
              icon: Icon(FluentIcons.settings_48_filled),
            ),
            const SizedBox(width: 15),
          ],
        ),
        Expanded(
          child: BlocBuilder<EGPCubit, EGPState>(
            builder: (context, state) {
              if (state is EGPLoading) {
                return Loader();
              }

              if (state is EGPError) {
                return ErrorText(message: state.message, onRetery: () {});
              }

              if (state is EGPLoaded) {
                if (state.egp.programmes.isEmpty) {
                  return Center(child: Text('There is no program'));
                }

                return ListView.builder(
                  itemCount: state.egp.programmes.length,
                  itemBuilder: (context, index) {
                    final program = state.egp.programmes[index];

                    return ListTile(
                      title: Text(
                        program.titles.map((e) => e.value).join(', '),
                      ),
                      subtitle: Text(
                        program.subtitles
                            .map((e) => e.language ?? '')
                            .join(','),
                      ),
                    );
                  },
                );
              }
              return SizedBox();
            },
          ),
        ),
      ],
    );
  }
}
