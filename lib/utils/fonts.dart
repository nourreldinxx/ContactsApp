import 'package:flutter/material.dart';
import 'package:flutter_contacts/utils/appColors.dart';

abstract class Fonts {
 static TextStyle largeTitle = TextStyle(color: AppColors.latte,fontWeight: FontWeight.bold,fontSize: 20);
  static TextStyle mediumTitle = TextStyle(color: AppColors.latte,fontWeight: FontWeight.bold,fontSize: 16);
  static TextStyle onTextField = TextStyle(color: AppColors.white,fontSize: 16);
  static TextStyle onDeleteButton = TextStyle(color: AppColors.white,fontSize: 14);
  static TextStyle onButton = TextStyle(color: AppColors.navy,fontSize: 20);
  static TextStyle smallBody = TextStyle(color: AppColors.latte,fontSize: 10);
}