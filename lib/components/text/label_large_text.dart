import "package:auto_size_text/auto_size_text.dart";
import "package:cancionero/shared/fonts/fonts_app.dart";
import "package:flutter/material.dart";

class LabelLargeNormalText extends StatelessWidget {
  final String text;
  final Color color;
  final TextAlign align;
  final int maxLines;
  final TextOverflow overflow;

  const LabelLargeNormalText({
    super.key,
    required this.text,
    this.color = Colors.black,
    this.align = TextAlign.left,
    this.maxLines = 1,
    this.overflow = TextOverflow.ellipsis,
  });

  @override
  Widget build(BuildContext context) {
    return AutoSizeText(
      text,
      style: FontsApp.labelLargeNormal(color),
      maxFontSize: FontsApp.labelLargeNormal(color).fontSize!,
      minFontSize: 10,
      textAlign: align,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

class LabelLargeW600Text extends StatelessWidget {
  final String text;
  final Color color;
  final TextAlign align;
  final int maxLines;
  final TextOverflow overflow;

  const LabelLargeW600Text({
    super.key,
    required this.text,
    this.color = Colors.black,
    this.align = TextAlign.left,
    this.maxLines = 1,
    this.overflow = TextOverflow.ellipsis,
  });

  @override
  Widget build(BuildContext context) {
    return AutoSizeText(
      text,
      style: FontsApp.labelLargeW600(color),
      maxFontSize: FontsApp.labelLargeW600(color).fontSize!,
      minFontSize: 10,
      textAlign: align,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

class LabelLargeW400Text extends StatelessWidget {
  final String text;
  final Color color;
  final TextAlign align;
  final int maxLines;
  final TextOverflow overflow;

  const LabelLargeW400Text({
    super.key,
    required this.text,
    this.color = Colors.black,
    this.align = TextAlign.left,
    this.maxLines = 1,
    this.overflow = TextOverflow.ellipsis,
  });

  @override
  Widget build(BuildContext context) {
    return AutoSizeText(
      text,
      style: FontsApp.labelLargeW400(color),
      maxFontSize: FontsApp.labelLargeW400(color).fontSize!,
      minFontSize: 10,
      textAlign: align,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

class LabelLargeBoldText extends StatelessWidget {
  final String text;
  final Color color;
  final TextAlign align;
  final int maxLines;
  final TextOverflow overflow;

  const LabelLargeBoldText({
    super.key,
    required this.text,
    this.color = Colors.black,
    this.align = TextAlign.left,
    this.maxLines = 1,
    this.overflow = TextOverflow.ellipsis,
  });

  @override
  Widget build(BuildContext context) {
    return AutoSizeText(
      text,
      style: FontsApp.labelLargeBold(color),
      maxFontSize: FontsApp.labelLargeBold(color).fontSize!,
      minFontSize: 10,
      textAlign: align,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

class LabelLargeCustomText extends StatelessWidget {
  final String text;
  final Color color;
  final FontWeight fontWeight;
  final TextAlign align;
  final int maxLines;
  final TextOverflow overflow;

  const LabelLargeCustomText({
    super.key,
    required this.text,
    required this.fontWeight,
    this.color = Colors.black,
    this.align = TextAlign.left,
    this.maxLines = 1,
    this.overflow = TextOverflow.ellipsis,
  });

  @override
  Widget build(BuildContext context) {
    return AutoSizeText(
      text,
      style: FontsApp.labelLargeCustom(color, fontWeight),
      maxFontSize: FontsApp.labelLargeCustom(color, fontWeight).fontSize!,
      minFontSize: 10,
      textAlign: align,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
