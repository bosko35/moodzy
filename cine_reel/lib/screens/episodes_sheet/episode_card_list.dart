import 'package:cine_reel/common/extensions/color_extension.dart';
import 'package:cine_reel/common/helpers/gradient_icon.dart';
import 'package:cine_reel/common/helpers/my_corner_radius.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/models/episode_model/episode_extension.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_images.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EpisodeCardList extends StatelessWidget {
  final List<Episode> episodes;
  final int? nowPlayingEpisodeId;
  final Function(int index) onTap;

  const EpisodeCardList({super.key, required this.episodes, required this.onTap, this.nowPlayingEpisodeId});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 5,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.35,
      ),
      padding: EdgeInsets.all(0),
      itemCount: episodes.length,
      primary: false,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return Obx(() {
          Episode episode = episodes[index];
          bool isPlaying = episode.id == nowPlayingEpisodeId;
          bool isLocked = !episode.isUnlocked.value;
          return InkWell(
            onTap: () {
              onTap(index);
            },
            child: MyCornerRadius(
              radius: 10,
              child: Container(
                decoration: BoxDecoration(
                  gradient: isPlaying ? cThemeGradient(context).withOpacity(0.2) : cSecondaryBG(context).toGradient(),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    if (isPlaying)
                      PlayingBars()
                    else
                      Text('${index + 1}', style: MyTextStyle.outfitRegular(color: cLightText(context), size: 17)),
                    if (isLocked)
                      Align(
                        alignment: AlignmentDirectional.topEnd,
                        child: Padding(
                          padding: EdgeInsets.all(5),
                          child: GradientIcon(
                            iconName: MyImages.icLock,
                            width: 17,
                            height: 17,
                            gradient: cSubscriptionGradient(context),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        });
      },
    );
  }
}

class PlayingBars extends StatefulWidget {
  final List<Color> gradientColors;
  final double width;
  final double height;
  final int count;

  const PlayingBars({
    super.key,
    this.gradientColors = const [Colors.blue, Colors.green],
    this.width = 3,
    this.height = 20,
    this.count = 6,
  });

  @override
  State<PlayingBars> createState() => _PlayingBarsState();
}

class _PlayingBarsState extends State<PlayingBars> with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();

    _controllers = List.generate(widget.count, (i) {
      return AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    });

    _animations = _controllers.map((c) {
      return Tween<double>(begin: 5, end: widget.height).animate(CurvedAnimation(parent: c, curve: Curves.easeInOut));
    }).toList();

    // stagger start like CSS delays
    final List<int> delays = [100, 400, 200, 300, 600, 800];

    for (int i = 0; i < _controllers.length; i++) {
      final delay = delays[i % delays.length]; // safe if count > delays
      Future.delayed(Duration(milliseconds: delay), () {
        if (mounted) {
          _controllers[i].repeat(reverse: true);
        }
      });
    }
  }

  @override
  void dispose() {
    for (var c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) =>
          cThemeGradient(context).createShader(bounds, textDirection: Directionality.of(context)),
      blendMode: BlendMode.srcIn,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(widget.count, (i) {
          return SizedBox(
            height: widget.height,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: AnimatedBuilder(
                animation: _animations[i],
                builder: (context, child) {
                  return Container(
                    width: widget.width,
                    height: _animations[i].value,
                    margin: const EdgeInsets.symmetric(horizontal: 1),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      // gradient: cThemeGradient(context),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  );
                },
              ),
            ),
          );
        }),
      ),
    );
  }
}
