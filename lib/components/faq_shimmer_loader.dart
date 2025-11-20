import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';

Widget faqShimmerLoader({int itemCount = 5}) {
  return ListView.separated(
    itemCount: itemCount, // Dynamically control the number of items
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    separatorBuilder: (context, index) => const SizedBox(height: 20),
    itemBuilder: (context, index) {
      return Column(
        children: [
          // Question shimmer
          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Row(
              children: [
                const Icon(Icons.circle, size: 12, color: Colors.white),
                const SizedBox(width: 8),
                Container(
                  height: 20,
                  width: 200,
                  color: Colors.white,
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              height: 14,
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 16),
              color: Colors.white,
            ),
          ),
          const Divider(),
        ],
      );
    },
  );
}
