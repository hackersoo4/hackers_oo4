import 'package:infodesk/core/theme/colors/static_colors.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerItem extends StatelessWidget {
  const ShimmerItem({super.key, this.heigthH = 20, this.radius, this.widthW = double.infinity, this.margin = EdgeInsets.zero});
  final double? widthW;
  final double? heigthH;
  final double? radius;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Padding(
        padding: margin ?? EdgeInsets.zero,
        child: SizedBox(
          height: heigthH,
          width: widthW,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: StaticColors.white,
              borderRadius: BorderRadius.circular(radius ?? 8), //
            ),
          ),
        ),
      ),
    );
  }
}
