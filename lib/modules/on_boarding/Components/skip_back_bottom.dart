
import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';

class SkipBackBottom extends StatelessWidget {
  SkipBackBottom({super.key, required this.padding, this.text,this.icon, this.onTap});
 double padding;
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
        padding: EdgeInsets.symmetric(horizontal: padding),
        height: 32,
        decoration: BoxDecoration(
          color: AppColors.getInputBackground(context),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.getBorderColor(context))
        ),
        child: text != null
            ? Text(
                text!,
                style: textTheme.bodyLarge!.copyWith(
                  color: AppColors.getSkipColor(context),
                ),
              )
            : icon != null
                ? SizedBox(child:icon)
                : SizedBox(),
      ),
    );
  }
}
