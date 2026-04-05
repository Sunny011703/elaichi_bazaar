import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomText extends StatelessWidget {
  final String text;

  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final bool underline;
  final bool lineThrough;
  final Color? lineThroughColor;
  final double? lineThickness;  // ✅ Added: Line thickness
  final TextDecorationStyle? decorationStyle;  // ✅ Added: Line style
  final double? letterSpacing;
  final double? height;
  final String? fontFamily;

  const CustomText(
      this.text, {
        super.key,
        this.fontSize,
        this.color,
        this.fontWeight,
        this.textAlign,
        this.maxLines,
        this.overflow,
        this.underline = false,
        this.lineThrough = false,
        this.lineThroughColor,
        this.lineThickness,
        this.decorationStyle,
        this.letterSpacing,
        this.height,
        this.fontFamily,
      });

  @override
  Widget build(BuildContext context) {
    // Determine decoration
    TextDecoration decoration;
    if (underline) {
      decoration = TextDecoration.underline;
    } else if (lineThrough) {
      decoration = TextDecoration.lineThrough;
    } else {
      decoration = TextDecoration.none;
    }

    return Text(
      text,
      textAlign: textAlign ?? TextAlign.start,
      maxLines: maxLines,
      overflow: overflow,
      style: TextStyle(
        fontSize: fontSize?.sp ?? 14.sp,
        color: color ?? Colors.black,
        fontWeight: fontWeight ?? FontWeight.normal,
        letterSpacing: letterSpacing,
        height: height,
        fontFamily: fontFamily ?? 'Poppins',
        decoration: decoration,
        decorationColor: lineThroughColor,
        decorationThickness: lineThickness ?? 2,
        decorationStyle: decorationStyle ?? TextDecorationStyle.solid,
      ),
    );
  }
}