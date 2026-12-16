import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:evently_app_c21/core/gen/assets.gen.dart';
import 'package:evently_app_c21/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';

class ArrowBack extends StatelessWidget {
  ArrowBack({super.key, this.padding,this.ontap});
  int? padding;
  Function? ontap;
  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    return Padding(
      padding: padding == null ? EdgeInsets.all(0) : EdgeInsets.all(14),
      child: Bounceable(
        onTap: () {
          ontap?? Navigator.pop(context);
        },
        child: Container(
          padding: EdgeInsets.all(4.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: AppColors.getInputBackground(context),
            border: Border.all(color: AppColors.getBorderColor(context)),
          ),
          child: appLocalizations.localeName == "en"
              ? Assets.icons.arrowLeft.svg(
                  color: AppColors.getTitleTextColor(context),
                )
              : Assets.icons.arrowRight.svg(
                  color: AppColors.getTitleTextColor(context),
                ),
        ),
      ),
    );
  }
}
