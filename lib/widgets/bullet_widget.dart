import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

/// Widget que representa una bala
class BulletWidget extends StatelessWidget {
  final double x;
  final double y;
  final double width;
  final double height;

  const BulletWidget({
    super.key,
    required this.x,
    required this.y,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: x,
      top: y,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: AppConstants.bulletColor,
          borderRadius: BorderRadius.circular(width / 2),
          boxShadow: [
            BoxShadow(
              color: AppConstants.bulletColor.withOpacity(0.6),
              blurRadius: 8,
              spreadRadius: 2,
            ),
          ],
        ),
      ),
    );
  }
}
