import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/utils/size_config.dart';
import '../../../models/word_card.dart';
import '../../../viewmodels/game_view_model.dart';
import '../common/party_blobs.dart';

/// The mockup's game picker: a swipeable carousel of white mode cards with
/// chunky names, blob illustrations, a page pill, a caps meta line and a
/// two-line description — chevrons page through it.
class GameModeCarousel extends StatefulWidget {
  const GameModeCarousel({super.key});

  @override
  State<GameModeCarousel> createState() => _GameModeCarouselState();
}

class _GameModeCarouselState extends State<GameModeCarousel> {
  final PageController _controller = PageController(viewportFraction: 0.78);
  int _page = 0;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      final int page = _controller.page?.round() ?? 0;
      if (page != _page) {
        setState(() => _page = page);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _step(int delta, int pageCount) {
    if (!_controller.hasClients) return;
    _controller.animateToPage(
      (_page + delta).clamp(0, pageCount - 1),
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Selector<GameViewModel, bool>(
      selector: (context, gameViewModel) => gameViewModel.customWords.isNotEmpty,
      builder: (context, hasCustomWords, child) {
        final GameViewModel gameViewModel = context.read<GameViewModel>();
        final List<_GameMode> modes = _modes(gameViewModel, hasCustomWords);
        return Row(
          children: [
            _Chevron(
              icon: Icons.chevron_left_rounded,
              onTap: _page > 0 ? () => _step(-1, modes.length) : null,
            ),
            Expanded(
              child: SizedBox(
                height: getProportionateScreenHeight(400),
                child: PageView.builder(
                  controller: _controller,
                  itemCount: modes.length,
                  itemBuilder: (context, index) => _ModeCard(
                    mode: modes[index],
                    page: index,
                    currentPage: _page,
                    pageCount: modes.length,
                  ),
                ),
              ),
            ),
            _Chevron(
              icon: Icons.chevron_right_rounded,
              onTap: _page < modes.length - 1
                  ? () => _step(1, modes.length)
                  : null,
            ),
          ],
        );
      },
    );
  }

  List<_GameMode> _modes(GameViewModel gameViewModel, bool hasCustomWords) => [
        _GameMode(
          name: 'Classic',
          emoji: '🎭',
          accent: AppColors.violetSoft,
          meta: '60 SECONDS · ALL PACKS',
          description: 'Act it out with no talking — your team guesses the word.',
          onTap: () => gameViewModel
            ..setReverseGestures(false)
            ..selectRoundSeconds(60)
            ..startRoundWithCategory(WordCategory.all),
        ),
        _GameMode(
          name: 'Speed Round',
          emoji: '⚡',
          accent: AppColors.yellowSoft,
          meta: '30 SECONDS · BLITZ',
          description: 'The clock is mean. Race through as many words as you can.',
          onTap: () => gameViewModel
            ..setReverseGestures(false)
            ..selectRoundSeconds(30)
            ..startRoundWithCategory(WordCategory.all),
        ),
        _GameMode(
          name: 'Reverse',
          emoji: '🔁',
          accent: AppColors.pinkSoft,
          meta: '60 SECONDS · FLIPPED',
          description: 'Tilt controls are flipped — tip up for Got it, down for Pass.',
          onTap: () => gameViewModel
            ..setReverseGestures(true)
            ..selectRoundSeconds(60)
            ..startRoundWithCategory(WordCategory.all),
        ),
        if (hasCustomWords)
          _GameMode(
            name: 'My Words',
            emoji: '✍️',
            accent: AppColors.greenSoft,
            meta: '60 SECONDS · CUSTOM',
            description: 'Your own list, played exactly the way you wrote it.',
            onTap: () => gameViewModel
              ..setReverseGestures(false)
              ..selectRoundSeconds(60)
              ..startRoundWithCategory(WordCategory.custom),
          ),
      ];
}

class _GameMode {
  const _GameMode({
    required this.name,
    required this.emoji,
    required this.accent,
    required this.meta,
    required this.description,
    required this.onTap,
  });

  final String name;
  final String emoji;
  final Color accent;
  final String meta;
  final String description;
  final VoidCallback onTap;
}

class _ModeCard extends StatelessWidget {
  const _ModeCard({
    required this.mode,
    required this.page,
    required this.currentPage,
    required this.pageCount,
  });

  final _GameMode mode;
  final int page;
  final int currentPage;
  final int pageCount;

  @override
  Widget build(BuildContext context) {
    final BorderRadius borderRadius =
        BorderRadius.circular(getProportionateScreenWidth(32));
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: getProportionateScreenWidth(6),
        vertical: getProportionateScreenHeight(6),
      ),
      child: Semantics(
        button: true,
        label: mode.name,
        child: Material(
          type: MaterialType.transparency,
          child: Ink(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: borderRadius,
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadow,
                  offset: Offset(0, getProportionateScreenHeight(8)),
                  blurRadius: getProportionateScreenWidth(20),
                ),
              ],
            ),
            child: InkWell(
              borderRadius: borderRadius,
              onTap: mode.onTap,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: getProportionateScreenWidth(18),
                  vertical: getProportionateScreenHeight(20),
                ),
                child: Column(
                  children: [
                    Text(
                      'GAME',
                      style: AppTypography.body.copyWith(
                        color: AppColors.secondary,
                        fontSize: getProportionateScreenWidth(11),
                        letterSpacing: getProportionateScreenWidth(2),
                      ),
                    ),
                    SizedBox(height: getProportionateScreenHeight(2)),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        mode.name,
                        style: AppTypography.heading.copyWith(
                          color: AppColors.ink,
                          fontSize: getProportionateScreenWidth(26),
                        ),
                      ),
                    ),
                    SizedBox(height: getProportionateScreenHeight(8)),
                    Expanded(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: getProportionateScreenWidth(150),
                            height: getProportionateScreenWidth(120),
                            decoration: BoxDecoration(
                              color: mode.accent,
                              borderRadius: BorderRadius.circular(
                                  getProportionateScreenWidth(60)),
                            ),
                          ),
                          Positioned.fill(
                            child: PartyBlobs(
                              blobs: [
                                BlobSpec(
                                  dx: 0.12,
                                  dy: 0.1,
                                  size:
                                      getProportionateScreenWidth(46),
                                  angle: -24,
                                  color: AppColors.violet
                                      .withValues(alpha: 0.35),
                                ),
                                BlobSpec(
                                  dx: 0.88,
                                  dy: 0.78,
                                  size:
                                      getProportionateScreenWidth(40),
                                  angle: 30,
                                  color: AppColors.ink
                                      .withValues(alpha: 0.35),
                                  peanut: true,
                                ),
                              ],
                            ),
                          ),
                          Text(
                            mode.emoji,
                            style: TextStyle(
                              fontSize: getProportionateScreenWidth(56),
                              height: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: getProportionateScreenHeight(12)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        for (int dot = 0; dot < pageCount; dot++)
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            curve: Curves.easeOut,
                            margin: EdgeInsets.symmetric(
                              horizontal: getProportionateScreenWidth(3),
                            ),
                            width: dot == currentPage
                                ? getProportionateScreenWidth(26)
                                : getProportionateScreenWidth(8),
                            height: getProportionateScreenWidth(8),
                            decoration: BoxDecoration(
                              color: dot == currentPage
                                  ? AppColors.ink
                                  : AppColors.secondary
                                      .withValues(alpha: 0.35),
                              borderRadius: BorderRadius.circular(
                                  getProportionateScreenWidth(4)),
                            ),
                          ),
                      ],
                    ),
                    SizedBox(height: getProportionateScreenHeight(10)),
                    Text(
                      mode.meta,
                      textAlign: TextAlign.center,
                      style: AppTypography.body.copyWith(
                        color: AppColors.secondary,
                        fontSize: getProportionateScreenWidth(10),
                        letterSpacing: getProportionateScreenWidth(1.5),
                      ),
                    ),
                    SizedBox(height: getProportionateScreenHeight(6)),
                    Text(
                      mode.description,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.body.copyWith(
                        color: AppColors.ink,
                        fontSize: getProportionateScreenWidth(12),
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Chevron extends StatelessWidget {
  const _Chevron({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final bool isEnabled = onTap != null;
    return Semantics(
      button: true,
      enabled: isEnabled,
      child: IconButton(
        tooltip: onTap == null ? null : 'More game modes',
        icon: Icon(
          icon,
          size: getProportionateScreenWidth(28),
          color: isEnabled ? AppColors.ink : AppColors.secondary.withValues(alpha: 0.4),
        ),
        onPressed: onTap,
      ),
    );
  }
}
