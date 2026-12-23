import 'package:flutter/material.dart';

class ShowcaseFrame extends StatelessWidget {
  const ShowcaseFrame({super.key, required this.height, required this.child});

  final double height;
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      RepaintBoundary(child: SizedBox(height: height, child: child));
}
