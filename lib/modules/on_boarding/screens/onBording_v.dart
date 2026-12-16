import 'package:evently_app_c21/core/config/routing/app_routing_name.dart';
import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:evently_app_c21/core/gen/assets.gen.dart';
import 'package:evently_app_c21/core/utils/shared_pref_storge_utils.dart';
import 'package:evently_app_c21/core/widgets/app_button_widget.dart';
import 'package:evently_app_c21/l10n/app_localizations.dart';
import 'package:evently_app_c21/modules/on_boarding/Components/arrow_back.dart';
import 'package:evently_app_c21/modules/on_boarding/Components/custom_Indicator.dart';
import 'package:evently_app_c21/modules/on_boarding/Components/skip_back_bottom.dart'
    show SkipBackBottom;
import 'package:evently_app_c21/modules/on_boarding/data/onBording_data.dart';
import 'package:material_ui/material_ui.dart';

class OnbordingV extends StatefulWidget {
  OnbordingV({super.key});

  @override
  State<OnbordingV> createState() => _OnbordingVState();
}

class _OnbordingVState extends State<OnbordingV> {
  int currentIndex = 0;
  final PageController _controller = PageController();
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final appLocalizations = AppLocalizations.of(context)!;
    final onboardingPages = getOnboardingPages(appLocalizations);
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 24,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  currentIndex != 0
                      ? SizedBox(
                          child: ArrowBack(
                            ontap: () {
                              _controller.animateToPage(
                                currentIndex - 1,
                                duration: Duration(milliseconds: 250),
                                curve: Curves.linear,
                              );
                            },
                          ),
                        )
                      : SizedBox(width: 35),
                  Spacer(),
                  Assets.images.eventlyLogo.image(
                    width: 150,
                    color: AppColors.getSkipColor(context),
                  ),
                  Spacer(),
                  currentIndex != 2
                      ? SizedBox(
                          width: 70,
                          child: SkipBackBottom(
                            onTap: () async {
                              await SharedPrefStorgeUtils.setbool(
                                "isFirstTime",
                                false,
                              );
                              Navigator.of(context).pushNamedAndRemoveUntil(
                                AppRoutingNames.login,
                                (route) => false,
                              );
                            },
                            padding: 16,
                            text: appLocalizations.skip,
                          ),
                        )
                      : SizedBox(width: 70),
                ],
              ),
              Expanded(
                child: Stack(
                  children: [
                    PageView.builder(
                      controller: _controller,
                      onPageChanged: (value) {
                        currentIndex = value;
                        setState(() {});
                      },
                      itemCount: onboardingPages.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return Column(
                          spacing: 16,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(
                              onboardingPages[index].image,
                              color: AppColors.getSkipColor(context),
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 8,
                              children: [
                                Text(
                                  onboardingPages[index].title,
                                  style: textTheme.titleLarge!.copyWith(
                                    color: AppColors.getMainTextColor(context),
                                  ),
                                ),
                                Text(
                                  onboardingPages[index].description,
                                  style: textTheme.bodyLarge!.copyWith(
                                    color: AppColors.getSecondaryTextColor(
                                      context,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                    ),
                    Positioned(
                      top: 340,
                      left: 150,
                      child: Row(
                        mainAxisAlignment: .center,
                        children: [
                          CustomIndicator(active: currentIndex == 0),
                          CustomIndicator(active: currentIndex == 1),
                          CustomIndicator(active: currentIndex == 2),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              AppButtonWidget(
                onPressed: currentIndex == 2
                    ? () async {
                        await SharedPrefStorgeUtils.setbool(
                          "isFirstTime",
                          false,
                        );
                        Navigator.of(context).pushNamedAndRemoveUntil(
                          AppRoutingNames.login,
                          (route) => false,
                        );
                      }
                    : () {
                        _controller.animateToPage(
                          currentIndex + 1,
                          duration: Duration(milliseconds: 250),
                          curve: Curves.linear,
                        );
                      },
                child: Text(
                  currentIndex == 2
                      ? appLocalizations.lets_start
                      : appLocalizations.next,
                  style: textTheme.titleLarge!.copyWith(
                    color: AppColors.inputBackground,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
