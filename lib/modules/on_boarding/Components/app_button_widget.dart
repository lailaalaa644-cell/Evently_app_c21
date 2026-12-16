
import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';

class AppButtonWidget extends StatelessWidget {
  final Widget child;
  final void Function()? onPressed;
  final Color? color;
  const AppButtonWidget({
    super.key,
    required this.child,
    required this.onPressed,
    this.color
  });

  @override
  Widget build(BuildContext context) {
    return Bounceable(
      onTap: onPressed,
      child: Container(
        height: 48,
        width: double.infinity,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color:color!=null?color!: AppColors.getPrimaryColor(context),
          borderRadius: BorderRadius.circular(16),
        ),
        child: child,
      ),
    );
  }
}
