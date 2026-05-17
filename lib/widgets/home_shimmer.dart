import 'package:flutter/material.dart';
import 'shimmer_box.dart';

class HomeShimmer extends StatelessWidget {
  const HomeShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ShimmerBox(width: 200, height: 28, borderRadius: 8),
          const SizedBox(height: 12),
          const ShimmerBox(
            width: double.infinity,
            height: 48,
            borderRadius: 16,
          ),
          const SizedBox(height: 20),
          Row(
            children: List.generate(
              4,
              (_) => const Padding(
                padding: EdgeInsets.only(right: 10),
                child: ShimmerBox(width: 72, height: 40, borderRadius: 14),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const ShimmerBox(width: 160, height: 22, borderRadius: 8),
          const SizedBox(height: 12),
          const ShimmerBox(
            width: double.infinity,
            height: 100,
            borderRadius: 20,
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: ShimmerBox(
                  width: double.infinity,
                  height: 90,
                  borderRadius: 16,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ShimmerBox(
                  width: double.infinity,
                  height: 90,
                  borderRadius: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Expanded(
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.72,
              ),
              itemCount: 4,
              itemBuilder: (_, _) => const ShimmerBox(
                width: double.infinity,
                height: double.infinity,
                borderRadius: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
