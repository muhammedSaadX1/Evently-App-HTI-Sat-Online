import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/resources/colors_manager.dart';

class DropDownMenuItem extends StatelessWidget {
  const DropDownMenuItem({super.key, required this.label, required this.menuItems, required this.selectedItem, required this.onChange});
  final String label;
  final List<String>menuItems;
  final String selectedItem;
  final void Function(String?) onChange;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.labelMedium),

          SizedBox(height: 12.h,),
          Container(
            padding: EdgeInsetsGeometry.symmetric(vertical: 8, horizontal: 8),
            width: double.infinity,

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: ColorsManager.blue, width: 1),
            ),

            child: Row(
              children: [
                Text(selectedItem, style: Theme.of(context).textTheme.headlineMedium),
                Spacer(),
                DropdownButton<String>(
                  dropdownColor:Theme.of(context).dividerColor,
                  style: Theme.of(context).textTheme.titleMedium,
                  underline: Container(),
                  iconEnabledColor: Colors.blue,
                  items:
                  menuItems.map((String value) {
                    return DropdownMenuItem<String>(

                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: onChange,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
