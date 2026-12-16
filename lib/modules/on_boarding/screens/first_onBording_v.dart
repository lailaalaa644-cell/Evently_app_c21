
import 'package:evently_app_c21/core/config/routing/app_routing_name.dart';
import 'package:evently_app_c21/core/config/theme/app_colors.dart';

import 'package:evently_app_c21/core/gen/assets.gen.dart';
import 'package:evently_app_c21/core/utils/shared_pref_storge_utils.dart';
import 'package:evently_app_c21/core/widgets/app_button_widget.dart';
import 'package:evently_app_c21/l10n/app_localizations.dart';
import 'package:evently_app_c21/modules/on_boarding/Components/them_local_bottom.dart';
import 'package:evently_app_c21/provider/settings_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class FirstOnbordingV extends StatelessWidget {
 const FirstOnbordingV({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SettingsProvider>(context);
    final textTheme = Theme.of(context).textTheme;
    final appLocalizations = AppLocalizations.of(context)!;
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              spacing: 24,
              children: [
                Assets.images.eventlyLogo.image(width: 150 ,),
                Assets.images.onBording.onBording.image(color: AppColors.getSkipColor(context)),
                Column(
                  spacing: 16,
                  children: [
                    SizedBox(
                      height: 140,
                      child: Column(
                        spacing: 8,
      
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            appLocalizations.on_boarding_title1,
                            style: textTheme.titleLarge!.copyWith(
                              color: AppColors.getMainTextColor(context),
                            ),
                          ),
                          Text(
                            appLocalizations.on_boarding_desc1,
                            style: textTheme.bodyLarge!.copyWith(
                              color: AppColors.getSecondaryTextColor(context),
                              wordSpacing: 4,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      spacing: 8,
                      children: [
                        Text(
                          appLocalizations.language,
                          style: textTheme.titleMedium!.copyWith(
                            color: AppColors.getPrimaryColor(context),
                          ),
                        ),
                        Spacer(),
                        ThemLocalBottom(
                          onTap: () {
                            provider.setCurrentLanguage("en");
                          },
                          color: AppColors.getPrimaryColor(context),
                          text: appLocalizations.english,
                        ),
                        ThemLocalBottom(
                          onTap: () {
                            provider.setCurrentLanguage("ar");
                          },
                          color: AppColors.getInputBackground(context),
                          text: appLocalizations.arabic,
                        ),
                      ],
                    ),
                    Row(
                      spacing: 8,
                      children: [
                        Text(
                          appLocalizations.them,
                          style: textTheme.titleMedium!.copyWith(
                            color: AppColors.getPrimaryColor(context),
                          ),
                        ),
                        Spacer(),
                        ThemLocalBottom(
                          onTap: () async {
                            await SharedPrefStorgeUtils.setbool("isDark", false);
                            provider.setCurrentTheme(ThemeMode.light);
                          },
                          color: AppColors.getPrimaryColor(context),
                          icon: Assets.icons.sunIcn.svg(),
                        ),
                        ThemLocalBottom(
                          onTap: () async {
                            await SharedPrefStorgeUtils.setbool("isDark", true);
                            provider.setCurrentTheme(ThemeMode.dark);
                          },
                          color: AppColors.getInputBackground(context),
                          icon: Assets.icons.moonIcn.svg(),
                        ),
                      ],
                    ),
                  ],
                ),
                AppButtonWidget(
                  child: Text(
                    appLocalizations.lets_start,
                    style: textTheme.titleLarge!.copyWith(
                      color: AppColors.borderColor,
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).pushNamedAndRemoveUntil(
                      AppRoutingNames.onBoarding,
                      (route) => false,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
