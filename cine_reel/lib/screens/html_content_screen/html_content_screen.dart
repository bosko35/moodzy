import 'package:cine_reel/common/helpers/top_bar.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';

class HtmlContentScreen extends StatelessWidget {
  final String title;
  final String htmlContent;

  const HtmlContentScreen({required this.title, required this.htmlContent, super.key});

  @override
  Widget build(BuildContext context) {
    final textColor = cLightText(context);

    return Scaffold(
      body: Column(
        children: [
          TopBar(title: title),
          Expanded(
            child: SingleChildScrollView(
              child: SafeArea(
                top: false,
                child: Html(
                  data: htmlContent,
                  style: {'*': Style(color: textColor)},
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
