import 'package:evently_hti_sun/core/extensions/date_time_ex.dart';
import 'package:evently_hti_sun/core/resources/assets_manager.dart';
import 'package:evently_hti_sun/core/resources/colors_manager.dart';
import 'package:evently_hti_sun/core/widgets/custom_elevated_button.dart';
import 'package:evently_hti_sun/core/widgets/custom_tab_bar.dart';
import 'package:evently_hti_sun/core/widgets/custom_text_button.dart';
import 'package:evently_hti_sun/core/widgets/custom_text_form_field.dart';
import 'package:evently_hti_sun/l10n/app_localizations.dart';
import 'package:evently_hti_sun/models/category_model.dart';
import 'package:evently_hti_sun/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class CreateEvent extends StatefulWidget {
  const CreateEvent({super.key});

  @override
  State<CreateEvent> createState() => _CreateEventState();
}

class _CreateEventState extends State<CreateEvent> {
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  DateTime selectedData = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _titleController = TextEditingController();
    _descriptionController = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var appLocalizations = AppLocalizations.of(context);
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text(appLocalizations!.create_event)),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(ImageAssets.meeting),
              ),
              SizedBox(height: 16.h),
              CustomTabBar(
                categories: CategoryModel.getCategories(context),
                selectedBgColor: ColorsManager.blue,
                selectedFgColor: ColorsManager.white,
                unSelectedBgColor: Colors.transparent,
                unSelectedFgColor: ColorsManager.blue,
              ),
              SizedBox(height: 16.h),
              Text(
                appLocalizations!.title,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              SizedBox(height: 8.h),
              CustomTextFormField(
                labelText: appLocalizations.event_title,
                prefixIcon: Icons.edit_note_rounded,
                validator: (input) {
                  if (input == null || input.trim().isEmpty) {
                    return "Title is required";
                  }
                  return null;
                },
                controller: _titleController,
              ),
              SizedBox(height: 16),
              Text(
                appLocalizations.description,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              SizedBox(height: 8.h),

              CustomTextFormField(
                lines: 4,
                labelText: appLocalizations.event_description,
                validator: (input) {
                  if (input == null || input.trim().isEmpty) {
                    return "Description is Required";
                  }
                  return null;

                  return null;
                },
                controller: _descriptionController,
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Icon(
                    Icons.date_range_outlined,
                    color:
                        themeProvider.isDarkEnabled
                            ? ColorsManager.ofWhite
                            : ColorsManager.black,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    selectedData.toFormattedDate,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  Spacer(),
                  CustomTextButton(
                    text: appLocalizations.choose_date,
                    onTap: _selectEventData,
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Icon(
                    Icons.access_time_outlined,
                    color:
                        themeProvider.isDarkEnabled
                            ? ColorsManager.ofWhite
                            : ColorsManager.black,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    selectedData.toFormattedTime,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  Spacer(),
                  CustomTextButton(
                    text: appLocalizations.choose_time,
                    onTap: _selectEventTime,
                  ),
                ],
              ),
              SizedBox(height: 24.h),

              CustomElevatedButton(
                text: appLocalizations.add_event,
                onPress: _addEvent,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _addEvent() {
    if (_formKey.currentState?.validate() == false) return;
  }

  void _selectEventData() async {
    selectedData =
        await showDatePicker(
          context: context,
          firstDate: DateTime.now(),
          lastDate: DateTime.now().add(Duration(days: 365)),
        ) ??
        selectedData;
    selectedData = selectedData.copyWith(
      hour: selectedTime.hour,
      minute: selectedTime.minute,
    );

    /// 10 / 9 / 2025- 7 : 5 : 4 :
    setState(() {});
  }

  void _selectEventTime() async {
    selectedTime =
        await (showTimePicker(
          context: context,
          initialTime: TimeOfDay.now(),
        )) ??
        selectedTime;
    selectedData = selectedData.copyWith(
      hour: selectedTime.hour,
      minute: selectedTime.minute,
    );
    setState(() {});
  }
}
