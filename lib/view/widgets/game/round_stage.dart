import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/animation.dart';
import '../../../models/word_card.dart';
import '../../../viewmodels/game_view_model.dart';
import 'word_card_display.dart';

class RoundStage extends StatelessWidget {
  const RoundStage({super.key});

  @override
  Widget build(BuildContext context) {
    // Countdown is a full violet take-over screen (CountdownScreen), so the
    // stage only ever shows the live card.
    return Selector<GameViewModel, WordCard?>(
      selector: (context, gameViewModel) => gameViewModel.currentCard,
      builder: (context, currentCard, child) {
        return AnimatedSwitcher(
          duration: AppDurations.medium,
          switchInCurve: AppCurves.easeOut,
          transitionBuilder: (child, animation) {
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.08),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            );
          },
          child: currentCard != null
              ? WordCardDisplay(
                  key: ValueKey<String>(currentCard.text),
                  wordCard: currentCard,
                )
              : const SizedBox.shrink(key: ValueKey<String>('empty')),
        );
      },
    );
  }
}
