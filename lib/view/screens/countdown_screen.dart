import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/utils/size_config.dart';
import '../../viewmodels/game_view_model.dart';
import '../widgets/common/violet_backdrop.dart';
import '../widgets/game/countdown_display.dart';

/// The mockup's violet take-over moment: no chrome, just the count.
class CountdownScreen extends StatelessWidget {
  const CountdownScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenSize().init(context);
    return Scaffold(
      body: Selector<GameViewModel, int>(
        selector: (context, gameViewModel) => gameViewModel.countdownValue,
        builder: (context, countdownValue, child) {
          return VioletBackdrop(
            child: SafeArea(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: getProportionateScreenWidth(32),
                  ),
                  child: CountdownDisplay(countdownValue: countdownValue),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
