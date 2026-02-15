import 'package:cine_reel/utilities/color_res.dart';
import 'package:flutter/cupertino.dart';

class MyLoader extends StatelessWidget {
  const MyLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: CupertinoActivityIndicator(radius: 15, color: cWhite(context)));
  }
}
