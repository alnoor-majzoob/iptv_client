import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iptv_client/core/app/service_locator.dart';
import 'package:iptv_client/core/util/custom_image_cache_manager.dart';
import 'package:iptv_client/core/util/theme_ext.dart';
import 'package:iptv_client/features/auth/cubit/auth_cubit.dart';
import 'package:iptv_client/features/auth/widget/auth_listener.dart';
import 'package:iptv_client/features/setting/cubit/setting_cubit.dart';
import 'package:iptv_client/features/setting/widget/live_ext_selector.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthListener(
      child: Scaffold(
        appBar: AppBar(title: Text('Settings'), centerTitle: true),
        body: Column(
          children: [
            ListTile(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 35,
                vertical: 15,
              ),
              title: Text(
                'Theme Color',
                style: context.textTheme.titleLarge?.copyWith(
                  color: context.scheme.primary.withAlpha(150),
                ),
              ),
              subtitle: SizedBox(
                height: MediaQuery.of(context).size.height * 0.25,
                child: Center(
                  child: GridView.builder(
                    shrinkWrap: true,
                    padding: EdgeInsets.only(top: 15),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 6,
                      mainAxisSpacing: 6,
                      crossAxisSpacing: 6,
                    ),
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: Colors.accents.length,
                    itemBuilder: (context, index) {
                      final color = Colors.accents[index];
                      final isSelected =
                          context.watch<SettingCubit>().state.themeColor ==
                          color.toARGB32();

                      return Material(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: isSelected
                              ? BorderSide(
                                  color: context.scheme.onSurface.withAlpha(
                                    100,
                                  ),
                                  width: 2.5,
                                )
                              : BorderSide.none,
                        ),
                        color: color,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(6),
                          onTap: () {
                            context.read<SettingCubit>().setColor(color);
                          },
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            ListTile(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 35,
                vertical: 7.5,
              ),
              title: Text(
                'Live Extention',
                style: context.textTheme.titleLarge?.copyWith(
                  color: context.scheme.primary.withAlpha(150),
                ),
              ),
              trailing: LiveExtSelector(
                initialValue: context.watch<SettingCubit>().state.liveExt,
                onSelectExt: (ext) =>
                    context.read<SettingCubit>().setLiveExt(ext),
                width: 150,
              ),
            ),
            ListTile(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 35,
                vertical: 15,
              ),
              title: Text(
                'Logout',
                style: context.textTheme.titleLarge?.copyWith(
                  color: context.scheme.error.withAlpha(150),
                ),
              ),
              trailing: Icon(
                FluentIcons.sign_out_24_filled,
                size: 35,
                color: context.scheme.error.withAlpha(150),
              ),
              onTap: () async {
                await getXtreamRepository().clearCache();
                await CustomImageCacheManager().store.emptyCache();
                Future.sync(() {
                  context.read<AuthCubit>().logout();
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
