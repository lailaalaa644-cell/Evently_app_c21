import 'package:evently/core/Widgets/app_button_widget.dart';
import 'package:evently/core/config/routing/app_routing_name.dart';
import 'package:evently/core/config/theme/app_colors.dart';
import 'package:evently/core/gen/assets.gen.dart';
import 'package:evently/core/utils/shared_pref_storge_utils.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/modules/on_boarding/Components/custom_Indicator.dart';
import 'package:evently/modules/on_boarding/Components/skip_back_bottom.dart';
import 'package:evently/modules/on_boarding/data/onBording_data.dart';
import 'package:material_ui/material_ui.dart';

class OnbordingV extends StatefulWidget {
  new({super.key});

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
    return Scaffold(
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
                        width: 35,
                        child: SkipBackBottom(
                          onTap: () {
                            _controller.animateToPage(
                              currentIndex - 1,
                              duration: Duration(milliseconds: 250),
                              curve: Curves.linear,
                            );
                          },
                          padding: 4,
                          icon: appLocalizations.localeName == "en"
                              ? Assets.icons.arrowLeft.svg()
                              : Assets.icons.arrowRight.svg(),
                        ),
                      )
                    : SizedBox(width: 35),
                Spacer(),
                Assets.images.eventlyLogo.image(width: 150,color: AppColors.getSkipColor(context)),
                Spacer(),
                currentIndex != 2
                    ? SizedBox(
                        width: 70,
                        child: SkipBackBottom(
                          onTap: () {
                            Navigator.of(context)
                                .pushNamed(AppRoutingNames.login);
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
                          Column(
                            spacing: 8,
                            children: [
                              Image.asset(
                                onboardingPages[index].image,
                                color: AppColors.getSkipColor(context),
                              ),
                            ],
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
                                  color: AppColors.getSecTextColor(context),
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
                      await SharedPrefStorgeUtils.setbool("isFirstTime", false);
                      Navigator.of(context).pushNamed(AppRoutingNames.login);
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
                  color: AppColors.inputColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
