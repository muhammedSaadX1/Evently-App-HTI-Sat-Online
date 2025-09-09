import 'package:evently_hti_sun/core/resources/colors_manager.dart';
import 'package:evently_hti_sun/core/widgets/event_item.dart';
import 'package:evently_hti_sun/l10n/app_localizations.dart';
import 'package:evently_hti_sun/models/category_model.dart';
import 'package:evently_hti_sun/models/event_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class FavouriteTab extends StatelessWidget {
  const FavouriteTab({super.key});

  @override
  Widget build(BuildContext context) {
    var appLocalizations = AppLocalizations.of(context);
    return Container(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(14.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    prefixIconColor: ColorsManager.blue,
                    hintText: appLocalizations!.search_for_event,
                    hintStyle: GoogleFonts.inter(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: ColorsManager.blue,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 16),
              Expanded(
                child: ListView.separated(
                  separatorBuilder: (context, index)=> SizedBox(height: 16.h,) ,
                  itemBuilder:
                      (context, index) => EventItem(
                        event: EventModel(
                          category: CategoryModel.getCategoriesWithAll(context)[3],
                          title: "Meeting for Updating The Development Method ",
                          description:
                              "Meeting for Updating The Development Method ",
                          dateTime: DateTime.now(),
                          timeOfDay: TimeOfDay.now(),
                        ),

                      ),
                  itemCount: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
