import 'package:evently_app_c21/core/config/routing/app_router.dart';
import 'package:evently_app_c21/core/config/routing/app_routing_name.dart';
import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:evently_app_c21/core/extension/padding_ext.dart';
import 'package:evently_app_c21/core/firebase_utils/firestore_services.dart';
import 'package:evently_app_c21/core/services/snackbar_service.dart';
import 'package:evently_app_c21/core/widgets/app_arrow_back_widget.dart';
import 'package:evently_app_c21/core/widgets/app_button_widget.dart';
import 'package:evently_app_c21/core/widgets/app_text_form_field.dart';
import 'package:evently_app_c21/data_source/category_data.dart';
import 'package:evently_app_c21/l10n/app_localizations.dart';
import 'package:evently_app_c21/main.dart';
import 'package:evently_app_c21/models/category_model.dart';
import 'package:evently_app_c21/models/event_data_model.dart';
import 'package:evently_app_c21/modules/add_event/widgets/tab_item.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:intl/intl.dart';

class EditEvent extends StatefulWidget {
  EditEvent({super.key});

  @override
  State<EditEvent> createState() => _AddEventViewState();
}

class _AddEventViewState extends State<EditEvent> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  late EventDataModel event;
  late CategoryModel category;
  late int selectedIndex;
  DateTime? selectedDateTime;
  TimeOfDay? selectedTime;
  bool isSelect = false;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!isSelect) {
      event = ModalRoute.of(context)?.settings.arguments as EventDataModel;
      category = CategoryData.getCategoryByID(event.categoryID);
      selectedIndex = CategoryData.categories.indexOf(category);
      _titleController.text = event.title;
      _descriptionController.text = event.description;
      selectedDateTime = event.selectedDate;
    }
    isSelect = true;
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final selectedCategory = CategoryData.categories[selectedIndex];
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: AppArrowBackWidget(),
        title: Text(appLocalizations.edit_event),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              spacing: 16,
              children: [
                /// Category Card
                Container(
                  height: 195,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: AppColors.stroke),
                    borderRadius: BorderRadius.circular(16),
                    image: DecorationImage(
                      image: AssetImage(selectedCategory.image),
                    ),
                  ),
                ).setHorizontalPadding(context, 20, enableMediaQuery: false),

                /// Tab Bar
                DefaultTabController(
                  length: CategoryData.categories.length,
                  child: TabBar(
                    onTap: (index) {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    overlayColor: WidgetStateProperty.all(Colors.transparent),
                    isScrollable: true,
                    tabAlignment: .start,
                    padding: .symmetric(horizontal: 16),
                    labelPadding: .symmetric(horizontal: 4),
                    dividerHeight: 0,
                    indicator: BoxDecoration(),
                    tabs: CategoryData.categories.map((category) {
                      return TabItem(
                        categoryModel: category,
                        isSelected:
                            selectedIndex ==
                            CategoryData.categories.indexOf(category),
                      );
                    }).toList(),
                  ),
                ),

                /// Event Form
                Column(
                  spacing: 8,
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      appLocalizations.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: AppColors.mainText,
                      ),
                    ),
                    AppTextFormField(
                      controller: _titleController,
                      hintText: "Event Title",
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Title is required";
                        }
                        return null;
                      },
                    ),
                  ],
                ).setHorizontalPadding(context, 20, enableMediaQuery: false),
                Column(
                  spacing: 8,
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      appLocalizations.description,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: AppColors.mainText,
                      ),
                    ),
                    AppTextFormField(
                      controller: _descriptionController,
                      maxLines: 5,
                      hintText: "Event Description....",
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Description is required";
                        }
                        return null;
                      },
                    ),
                  ],
                ).setHorizontalPadding(context, 20, enableMediaQuery: false),

                /// Event Date
                Row(
                  spacing: 8,
                  children: [
                    Icon(
                      Icons.edit_calendar_outlined,
                      size: 24,
                      color: theme.primaryColor,
                    ),
                    Text(
                      appLocalizations.event_date,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: AppColors.mainText,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Spacer(),
                    Bounceable(
                      onTap: () async {
                        final value = await showDatePicker(
                          context: context,
                          initialDate: selectedDateTime ?? DateTime.now(),
                          firstDate: DateTime.now(),
                          lastDate: DateTime.now().add(Duration(days: 765)),
                        );
                        if (value != null) {
                          setState(() => selectedDateTime = value);
                        }
                      },
                      child: Text(
                        selectedDateTime == null
                            ? "${event.selectedDate}"
                            : DateFormat(
                                "dd MMM yyyy",
                              ).format(selectedDateTime!),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.primaryColor,
                          decoration: .underline,
                          decorationColor: theme.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ).setHorizontalPadding(context, 20, enableMediaQuery: false),
                Row(
                  spacing: 8,
                  children: [
                    Icon(
                      Icons.watch_later_outlined,
                      size: 24,
                      color: theme.primaryColor,
                    ),
                    Text(
                      appLocalizations.event_time,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: AppColors.mainText,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Spacer(),
                    Bounceable(
                      onTap: () async {
                        final value = await showTimePicker(
                          context: context,
                          initialTime: selectedTime ?? TimeOfDay.now(),
                        );
                        if (value != null) {
                          setState(() => selectedTime = value);
                        }
                      },
                      child: Text(
                        selectedTime == null
                            ? appLocalizations.choose_time
                            : DateFormat("hh:mm a").format(
                                DateTime(
                                  2000,
                                  1,
                                  1,
                                  selectedTime!.hour,
                                  selectedTime!.minute,
                                ),
                              ),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.primaryColor,
                          decoration: .underline,
                          decorationColor: theme.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ).setHorizontalPadding(context, 20, enableMediaQuery: false),

                /// Button
                AppButtonWidget(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      if (selectedDateTime == null) return;

                      final updatedEvent = EventDataModel(
                        eventID: event.eventID,
                        categoryID: CategoryData.categories[selectedIndex].id,
                        title: _titleController.text,
                        description: _descriptionController.text,
                        selectedDate: selectedDateTime!,
                      );

                      EasyLoading.show();
                      FirestoreServices.updateDataFromFirestore(
                        updatedEvent,
                      ).then((value) {
                        EasyLoading.dismiss();
                        if (value) {
                          SnackBarService.showSuccessMessage(
                            "Event updated successfully",
                          );
                          navigatorKey.currentState!.pushNamedAndRemoveUntil(
                            AppRoutingNames.layout,
                            (route) => false,
                          );
                        } else {
                          SnackBarService.showErrorMessage(
                            "Failed to update event",
                          );
                        }
                      });
                    }
                  },
                  child: Text(
                    appLocalizations.update_event,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                ).setHorizontalPadding(context, 20, enableMediaQuery: false),

                SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void getDate() async {
    DateTime? currentDate = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 765)),
    );
  }
}
