import 'package:flutter/painting.dart';
import 'package:rick_morty/core/theme/palete.dart';

class AppTextStyle {
  static TextStyle titleH4 = TextStyle(
    fontSize: 16,
    color: AppColors.textPrimary,
    fontWeight: FontWeight.bold,
  );
  static TextStyle labelS = TextStyle(
    fontSize: 12,
    color: AppColors.accentError,
    fontWeight: FontWeight.w400,
    height: 1.4,
  );
  static TextStyle labelXs = TextStyle(
    fontSize: 10,
    color: AppColors.textPrimary,
    fontWeight: FontWeight.w400,
    overflow: TextOverflow.ellipsis,
    height: 1.2,
  );
}