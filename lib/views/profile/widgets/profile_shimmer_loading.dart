  import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

Widget buildShimmer() {
    return Center(
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Column(
          children: [
            const CircleAvatar(radius: 60, backgroundColor: Colors.white),
            const SizedBox(height: 20),
            Container(height: 20, width: 120, color: Colors.white),
            const SizedBox(height: 8),
            Container(height: 16, width: 180, color: Colors.white),
            const SizedBox(height: 8),
            Container(height: 30, width: 100, color: Colors.white),
            const SizedBox(height: 20),
            Container(height: 16, width: 140, color: Colors.white),
            const SizedBox(height: 30),
            Container(height: 45, width: 160, color: Colors.white),
          ],
        ),
      ),
    );
  }
   