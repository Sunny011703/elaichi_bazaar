import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:inox_project/presentation/widgets/ShimmerWidget.dart';

class CustomImage extends StatelessWidget {
  final String image;
  final double? height;
  final double? width;
  final bool isNetwork;
  final BoxFit? fit;

  const CustomImage({
    super.key,
    required this.image,
    this.height,
    this.width,
    this.isNetwork = false,
    this.fit,
  });

  @override
  Widget build(BuildContext context) {
    if (isNetwork) {
      return CachedNetworkImage(
        imageUrl: image,
        height: height,
        width: width,
        fit: fit ?? BoxFit.cover,
        placeholder: (context, url) => ShimmerWidget(
          height: height ?? 100.h,
          width: width ?? double.infinity,
        ),
        errorWidget: (context, url, error) =>
        const Icon(Icons.category),
      );
    } else {
      return Image.asset(
        image,
        height: height,
        width: width,
        fit: fit ?? BoxFit.cover,
      );
    }
  }
}