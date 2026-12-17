import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../core/theme/tokens/primitives.dart';

class ShimmerLoading extends StatelessWidget {
  final double width;
  final double height;
  final BorderRadius? borderRadius;

  const ShimmerLoading({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor     : Primitives.shahidShimBase,
      highlightColor: Primitives.shahidShimHigh,
      child         : Container(
        width : width,
        height: height,
        decoration: BoxDecoration(
          color       : Colors.white,
          borderRadius: borderRadius ?? BorderRadius.circular(4),
        ),
      ),
    );
  }
}

class HomeShimmer extends StatelessWidget {
  const HomeShimmer({super.key});

  static const _cardW = 140.0;
  static const _cardH = 210.0;

  @override
  Widget build(BuildContext context) {
    final bannerH = MediaQuery.sizeOf(context).width >= 800 ? 540.0 : 360.0;

    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child  : Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hero shimmer
          ShimmerLoading(
            width       : double.infinity,
            height      : bannerH,
            borderRadius: BorderRadius.zero,
          ),
          const SizedBox(height: 28),

          // 3 section shimmers
          for (int s = 0; s < 3; s++) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 14),
              child  : Row(
                children: const [
                  ShimmerLoading(width: 3,   height: 18),
                  SizedBox(width: 10),
                  ShimmerLoading(width: 160, height: 18),
                ],
              ),
            ),
            SizedBox(
              height: _cardH + 36,
              child : ListView.separated(
                padding         : const EdgeInsets.symmetric(horizontal: 24),
                scrollDirection : Axis.horizontal,
                physics         : const NeverScrollableScrollPhysics(),
                itemCount       : 7,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder     : (_, __) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    ShimmerLoading(width: _cardW, height: _cardH),
                    SizedBox(height: 7),
                    ShimmerLoading(width: 110, height: 11),
                    SizedBox(height: 4),
                    ShimmerLoading(width: 60,  height: 10),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 28),
          ],
        ],
      ),
    );
  }
}
