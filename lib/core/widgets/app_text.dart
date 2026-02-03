import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AppText extends StatelessWidget {
  final String text;
  final double size;
  final FontWeight weight;
  final Color color;
  final TextAlign align;
  final int? maxLines;
  final TextOverflow? overflow;
  final bool lineThrough;
  
  const AppText({
    super.key,
    required this.text,
    this.size = 14,
    this.weight = FontWeight.normal,
    this.color = AppColors.textPrimary,
    this.align = TextAlign.left,
    this.maxLines,
    this.overflow,
    this.lineThrough = false,
  });
  
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      maxLines: maxLines,
      overflow: overflow,
      style: TextStyle(
        fontSize: size,
        fontWeight: weight,
        color: color,
        decoration: lineThrough ? TextDecoration.lineThrough : TextDecoration.none,
      ),
    );
  }
}