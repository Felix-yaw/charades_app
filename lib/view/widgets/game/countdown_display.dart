import 'package:flutter/material.dart';

import '../../../core/constants/typography.dart';
import '../../../core/utils/size_config.dart';

/// Violet take-over count: white heading, hairline rule, tiny caps caption
/// and the big number — mirroring the party mockup's countdown frame.
class CountdownDisplay extends StatelessWidget {
  const CountdownDisplay({super.key, required this.countdownValue});

  final int countdownValue;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Get ready!',
          textAlign: TextAlign.center,
          style: AppTypography.display.copyWith(
            color: Colors.white,
            fontSize: getProportionateScreenWidth(40),
          ),
        ),
        SizedBox(height: getProportionateScreenHeight(22)),
        Container(
          width: getProportionateScreenWidth(200),
          height: getProportionateScreenHeight(3),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(getProportionateScreenWidth(2)),
          ),
        ),
        SizedBox(height: getProportionateScreenHeight(18)),
        Text(
          'STARTS IN',
          style: AppTypography.label.copyWith(
            color: Colors.white.withValues(alpha: 0.85),
            fontSize: getProportionateScreenWidth(13),
            letterSpacing: getProportionateScreenWidth(2),
          ),
        ),
        SizedBox(height: getProportionateScreenHeight(6)),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            '$countdownValue',
            style: AppTypography.display.copyWith(
              color: Colors.white,
              fontSize: getProportionateScreenWidth(96),
            ),
          ),
        ),
      ],
    );
  }
}
