import 'package:flutter/material.dart';

import '../../../core/constants/gradients.dart';
import 'party_blobs.dart';

/// Full-bleed violet screen take-over with the mockup's light-violet bean
/// field — used by the countdown moment.
class VioletBackdrop extends StatelessWidget {
  const VioletBackdrop({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: AppGradients.violetDeep),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: PartyBlobs(blobs: PartyBlobs.violetField()),
          ),
          child,
        ],
      ),
    );
  }
}
