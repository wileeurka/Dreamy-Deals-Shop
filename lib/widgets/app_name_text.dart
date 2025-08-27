import 'package:dreamy_deals/widgets/titile_text.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class AppNameTextWidget extends StatelessWidget {
  final double fontSize;

  const AppNameTextWidget({
    super.key,
    this.fontSize = 24,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      period: const Duration(seconds: 12),
      baseColor: const Color(0xFFAB4CFE),
      highlightColor: Colors.red,
      child: TitleTextWidget(
        label: "Dreamy Deals",
        fontSize: fontSize,
      ),
    );
  }
}
