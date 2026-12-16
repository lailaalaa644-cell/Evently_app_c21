import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app_c21/core/config/routing/app_routing_name.dart';
import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:evently_app_c21/core/firebase_utils/firestore_services.dart';
import 'package:evently_app_c21/core/gen/assets.gen.dart';
import 'package:evently_app_c21/data_source/category_data.dart';
import 'package:evently_app_c21/l10n/app_localizations.dart';
import 'package:evently_app_c21/models/event_data_model.dart';
import 'package:evently_app_c21/modules/on_boarding/Components/arrow_back.dart';
import 'package:evently_app_c21/modules/on_boarding/Components/skip_back_bottom.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

class EventDetails extends StatelessWidget {
  EventDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    final event = ModalRoute.of(context)?.settings.arguments as EventDataModel;
    final category = CategoryData.getCategoryByID(event.categoryID);
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: .start,
            spacing: 16,
            children: [
              Row(
                spacing: 8,
                children: [
                  ArrowBack(),
                  Spacer(),
                  Text(
                    appLocalizations.event_details,
                    style: textTheme.bodyMedium!.copyWith(
                      fontSize: 18,
                      color: AppColors.getMainTextColor(context),
                      fontWeight: .w500,
                    ),
                  ),
                  Spacer(),
                  SkipBackBottom(
                    padding: 4,
                    icon: Assets.icons.edit2.svg(),
                    onTap: () {
                      Navigator.of(
                        context,
                      ).pushNamed(AppRoutingNames.editEvent,arguments: event);
                    },
                  ),
                  SkipBackBottom(
                    padding: 4,
                    icon: Assets.icons.delete.svg(),
                    onTap: () async {
                      await FirestoreServices.deleteDataFromFirestore(event);
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
              Container(
                height: 195,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: AppColors.getBorderColor(context)),
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(image: AssetImage(category.image)),
                ),
              ),
              Text(
                textAlign: .start,
                event.title,
                style: textTheme.bodyMedium!.copyWith(
                  fontSize: 18,
                  color: AppColors.getMainTextColor(context),
                  fontWeight: .w500,
                ),
              ),
              Container(
                width: double.infinity,
                height: 85,
                decoration: BoxDecoration(
                  color: AppColors.getInputBackground(context),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.getBorderColor(context)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    spacing: 16,
                    children: [
                      Container(
                        padding: EdgeInsets.all(7),
                        decoration: BoxDecoration(
                          color: AppColors.getScaffoldBackground(context),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppColors.getBorderColor(context),
                          ),
                        ),
                        child: Assets.icons.calendarAdd.image(
                          color: AppColors.getPrimaryColor(context),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            DateFormat("d MMMM").format(event.selectedDate),
                            style: textTheme.bodyMedium!.copyWith(
                              fontSize: 18,
                              color: AppColors.getMainTextColor(context),
                              fontWeight: .w500,
                            ),
                          ),
                          Text(
                            DateFormat('hh:mm a').format(.now()),
                            style: textTheme.bodyMedium!.copyWith(
                              fontSize: 16,
                              color: AppColors.disabled,
                              fontWeight: .w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: .start,
                spacing: 8,
                children: [
                  Text(
                    textAlign: .start,
                    appLocalizations.description,
                    style: textTheme.bodyMedium!.copyWith(
                      fontSize: 18,
                      color: AppColors.getMainTextColor(context),
                      fontWeight: .w500,
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.getInputBackground(context),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: AppColors.getBorderColor(context),
                      ),
                    ),
                    child: Text(
                      event.description,
                      style: textTheme.bodyMedium!.copyWith(
                        fontSize: 14,
                        color: AppColors.getMainTextColor(context),
                        fontWeight: .w400,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
