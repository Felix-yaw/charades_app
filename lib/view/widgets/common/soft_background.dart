import 'package:flutter/material.dart';

import '../../../core/constants/gradients.dart';
import 'party_blobs.dart';

class SoftBackground extends StatelessWidget {
  const SoftBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: AppGradients.background),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // The cream canvas gets the mockup's bean/peanut scatter behind
          // the content; it is a single custom paint layer, zero layout cost.
          Positioned.fill(
            child: PartyBlobs(blobs: PartyBlobs.creamField()),
          ),
          child,
        ],
      ),
    );
  }
}
