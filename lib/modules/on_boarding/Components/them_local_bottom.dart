
import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';

class ThemLocalBottom extends StatelessWidget {
  ThemLocalBottom({super.key, required this.color, this.text,this.icon, this.onTap});
  Color color;
  String? text;
  dynamic icon;
  Function()? onTap;
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Bounceable(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        height: 32,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8),
        ),
        child: text != null
            ? Text(
                text!,
                style: textTheme.bodyLarge!.copyWith(
                  color: color == AppColors.primary
                      ? AppColors.mainTextDark
                      : AppColors.primary,
                ),
              )
            : icon != null
                ? SizedBox(child:icon)

                : SizedBox(),
      ),
    );
  }
}
