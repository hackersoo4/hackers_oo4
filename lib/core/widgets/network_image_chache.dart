import 'package:infodesk/core/theme/colors/static_colors.dart';
import 'package:infodesk/core/widgets/shimmer_item.dart';
import 'package:infodesk/gen/assets.gen.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class NetworkImageCache extends StatelessWidget {
  const NetworkImageCache({
    super.key,
    required this.imgUrl,
    this.heightH, // null = parent balandligini oladi
    this.widthW, // null = parent kengligini oladi
    this.radius = 12,
    this.fit,
  });

  final String? imgUrl;
  final double? widthW;
  final double? heightH;
  final double radius;
  final BoxFit? fit;

  bool get _isEmpty => imgUrl == null || imgUrl!.trim().isEmpty;

  @override
  Widget build(BuildContext context) {
    if (_isEmpty) return _defaultImage(widthW, heightH);

    return LayoutBuilder(
      builder: (context, constraints) {
        // Parent o'lchamini oladi, agar berilmagan bo'lsa
        final double resolvedW = widthW ?? (constraints.maxWidth.isFinite ? constraints.maxWidth : 0);
        final double resolvedH = heightH ?? (constraints.maxHeight.isFinite ? constraints.maxHeight : 0);

        final double dpr = MediaQuery.of(context).devicePixelRatio;
        final int? cacheW = resolvedW > 0 ? (resolvedW * dpr).round() : null;
        final int? cacheH = resolvedH > 0 ? (resolvedH * dpr).round() : null;

        return CachedNetworkImage(
          imageUrl: imgUrl!,
          memCacheWidth: cacheW,
          memCacheHeight: cacheH,
          maxWidthDiskCache: cacheW,
          maxHeightDiskCache: cacheH,
          filterQuality: FilterQuality.low,
          placeholder: (_, _) => ShimmerItem(widthW: resolvedW > 0 ? resolvedW : double.infinity, heigthH: resolvedH > 0 ? resolvedH : double.infinity, radius: radius),
          errorWidget: (_, _, _) => _defaultImage(resolvedW > 0 ? resolvedW : null, resolvedH > 0 ? resolvedH : null),
          imageBuilder: (_, imageProvider) => Container(
            height: heightH,
            width: widthW,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(radius),
              image: DecorationImage(image: imageProvider, fit: fit ?? BoxFit.cover),
            ),
          ),
        );
      },
    );
  }

  Widget _defaultImage(double? w, double? h) {
    final double paddingVal = (h != null && h.isFinite && h > 0) ? h / 4 : 20;
    return Container(
      alignment: Alignment.center,
      height: h,
      width: w,
      decoration: BoxDecoration(color: StaticColors.white, borderRadius: BorderRadius.circular(radius)),
      child: Padding(
        padding: EdgeInsets.all(paddingVal),
        child: Assets.images.defaultImage.image(fit: BoxFit.contain),
      ),
    );
  }
}
