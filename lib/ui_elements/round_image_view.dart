import 'package:flutter/material.dart';

import '';

class RoundImage extends StatelessWidget {
  final double? height, width;
  final BoxFit? fit;
  final String? imageUrl;
  final double? radius;

  RoundImage({this.height, this.width, this.fit, this.imageUrl, this.radius});

  @override
  Widget build(BuildContext context) {
    if (imageUrl == null) {
      return Container(
        height: height ?? 50.0,
        width: width ?? 50.0,
        decoration: BoxDecoration(
          color: Colors.grey,
          borderRadius: BorderRadius.circular(radius ?? 10.0),
        ),
      );
    } else if (imageUrl?.startsWith("http") ?? false) {
      return Container(
        height: height ?? 50.0,
        width: width ?? 50.0,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius ?? 10.0),
        ),
        child: Image.network(
          imageUrl ?? '',
          height: height ?? 50.0,
          width: width ?? 50.0,
          fit: fit ?? BoxFit.cover,
        ),
      );
    } else {
      return Container(
        height: height ?? 50.0,
        width: width ?? 50.0,
        decoration: BoxDecoration(
          color: Colors.grey,
          borderRadius: BorderRadius.circular(radius ?? 10.0),
        ),
      );
    }
  }
}
