
import 'package:evently_app_c21/core/gen/assets.gen.dart';
import 'package:evently_app_c21/l10n/app_localizations.dart';
import 'package:evently_app_c21/modules/on_boarding/model/onBording_model.dart';

List<OnboardingModel> getOnboardingPages(
  AppLocalizations appLocalizations,
) {
  return [
    OnboardingModel(
      image: Assets.images.onBording.events.path,
      title: appLocalizations.on_boarding_title2,
      description: appLocalizations.on_boarding_desc2,
    ),
    OnboardingModel(
      image: Assets.images.onBording.planning.path,
      title: appLocalizations.on_boarding_title3,
      description: appLocalizations.on_boarding_desc3,
    ),
    OnboardingModel(
      image: Assets.images.onBording.friends.path,
      title: appLocalizations.on_boarding_title4,
      description: appLocalizations.on_boarding_desc4,
    ),
  ];
}