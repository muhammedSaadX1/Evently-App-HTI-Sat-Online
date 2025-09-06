import 'package:evently_hti_sun/core/resources/colors_manager.dart';
import 'package:evently_hti_sun/models/event_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class EventItem extends StatelessWidget {
  const EventItem({super.key, required this.event});
  final EventModel event;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      margin: EdgeInsets.symmetric(horizontal: 16),
      width: double.infinity,
      height: 203.h,
      decoration: BoxDecoration(

        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: ColorsManager.blue, width: 1),
        image: DecorationImage(
            fit: BoxFit.fill,
            image: AssetImage(event.category.imagePath))
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Card(

            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Text("21", style: GoogleFonts.inter(fontSize: 20.sp, color: ColorsManager.blue, fontWeight: FontWeight.bold),),
                  Text("Nov", style: GoogleFonts.inter(fontSize: 14.sp, color: ColorsManager.blue, fontWeight: FontWeight.bold),)
                ],
              ),
            ),
          ),
          Spacer(),
          Card(child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(child: Text(event.title, style: Theme.of(context).textTheme.titleMedium)),
              Icon(Icons.favorite_border, color: ColorsManager.blue,)
              ],
            ),
          )),


        ],
      ),
    );
  }
}
