
import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';


class CustomIndicator extends StatelessWidget {
  final bool active;
  const CustomIndicator({super.key, required this.active});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 1),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 250),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: active ? AppColors.getPrimaryColor(context) : AppColors.getIconColor(context),
        ),
        width: active ? 20 : 6,
        height: 6,
      ),
    );
  }
}
