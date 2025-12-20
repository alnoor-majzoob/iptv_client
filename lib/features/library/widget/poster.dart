import 'package:cached_network_image/cached_network_image.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:iptv_client/core/util/custom_image_cache_manager.dart';

import 'package:iptv_client/core/util/theme_ext.dart';
import 'package:iptv_client/core/widget/loader.dart';

class Poster extends StatelessWidget {
  final String url;
  final String title;
  final VoidCallback? onTap;

  const Poster({super.key, required this.url, required this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Container(
          decoration: BoxDecoration(
            color: context.scheme.surfaceContainerHighest,
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: CachedNetworkImage(
                  cacheManager: CustomImageCacheManager(),
                  imageUrl: url,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Loader(useBackground: true),
                  errorWidget: (context, url, error) => Icon(
                    FluentIcons.image_48_filled,
                    size: 75,
                    color: context.scheme.onSurface.withAlpha(150),
                  ),
                ),
              ),
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: AlignmentGeometry.topCenter,
                      end: AlignmentGeometry.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.transparent,
                        Colors.transparent,
                        Colors.black54,
                        Colors.black87,
                        Colors.black,
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 17.5,
                left: 17.5,
                right: 17.5,
                child: Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.titleMedium?.copyWith(
                    color: context.scheme.surface.withAlpha(150),
                    letterSpacing: 0.75,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
