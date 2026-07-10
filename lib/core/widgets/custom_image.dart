import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:legalfiling/core/utils/app_assets.dart';
import 'package:shimmer/shimmer.dart';

class CustomImage extends StatelessWidget {
  final String imagePath;
  final bool isNetwork;
  final double? width;
  final double? height;
  final double borderRadius;
  final BoxFit fit;
  final bool useShimmer;

  const CustomImage({
    super.key,
    required this.imagePath,
    this.isNetwork = false,
    this.width,
    this.height,
    this.borderRadius = 8,
    this.fit = BoxFit.cover,
    this.useShimmer = true,
  });

  @override
  Widget build(BuildContext context) {
    const defaultImage = AppAssets.placeholder;

    final isEmpty = imagePath.isEmpty;

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: isNetwork && !isEmpty
          ? CachedNetworkImage(
        imageUrl: imagePath,
        width: width,
        height: height,
        fit: fit,
        fadeInDuration: const Duration(milliseconds: 300),
        memCacheWidth: 800,
        memCacheHeight: 800,
        placeholder: (context, url) => SizedBox(
          width: width ?? double.infinity,
          height: height ?? 150,
          child: Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: Container(
              color: Colors.white,
            ),
          ),
        ),
        errorWidget: (context, url, error) => Image.asset(
          defaultImage,
          width: width,
          height: height,
          fit: fit,
        ),
      )
          : Image.asset(
        isEmpty ? defaultImage : imagePath,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) {
          return Image.asset(
            defaultImage,
            width: width,
            height: height,
            fit: fit,
          );
        },
      ),
    );
  }
}