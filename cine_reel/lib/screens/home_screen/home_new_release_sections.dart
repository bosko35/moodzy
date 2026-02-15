import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/screens/drama_screen/widget/drama_card.dart';
import 'package:cine_reel/screens/home_screen/home_heading.dart';
import 'package:flutter/material.dart';

class HomeNewReleaseSections extends StatelessWidget {
  const HomeNewReleaseSections({super.key, required this.dramas});

  final List<Drama> dramas;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeHeading(heading: LKeys.newRelease),
        SizedBox(
          height: 250,
          child: ListView.builder(
            itemCount: dramas.length,
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 10),
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(right: 10),
                child: DramaCard(drama: dramas[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}
