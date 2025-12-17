import 'package:flutter/material.dart';
import 'package:islami_app_c17_sun_4pm/core/gen/assets.gen.dart';

/// Git & Github
/// un-versioned files
/// versioned files

class QuranView extends StatelessWidget {
  const QuranView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black,
        image: DecorationImage(
          image: Assets.images.quranBackgroundImg.provider(),
          fit: BoxFit.cover,
        ),
      ),
      child: Column(children: [Assets.images.headerLogoImg.image()]),
    );
  }
}
