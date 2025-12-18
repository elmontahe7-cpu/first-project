import 'package:flutter/material.dart';
import 'package:projects/core/colors/app_colors.dart';

abstract class AppStyles {
  static  TextStyle fount14BoldWhite = TextStyle(
    color: AppColors.white,
    fontSize: 14,
    fontWeight: FontWeight.bold
  );
  static  TextStyle fount16MidWhite = TextStyle(
      color: AppColors.white,
      fontSize: 16,
      fontWeight: FontWeight.w500
  );
}