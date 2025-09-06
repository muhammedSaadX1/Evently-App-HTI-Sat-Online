import 'package:evently_hti_sun/models/category_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTabItem extends StatelessWidget {
  const CustomTabItem({super.key, required this.category,
  required this.selectedBgColor, required this.selectedFgColor,
    required this.unSelectedBgColor,
    required this.unSelectedFgColor,
    required this.isSelected
  });
final CategoryModel category;
final Color selectedBgColor;
final Color unSelectedBgColor;
final Color selectedFgColor;
final Color unSelectedFgColor;
final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: REdgeInsets.symmetric(vertical: 10, horizontal: 18),
      decoration: BoxDecoration(
        color: isSelected? selectedBgColor : unSelectedBgColor,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: selectedBgColor, width: 1.w)
      ),
      child: Row(
        children: [
          Icon(category.icon, color: isSelected ? selectedFgColor : unSelectedFgColor,),
          SizedBox(width: 8.w,),
          Text(category.name, style: TextStyle(color: isSelected? selectedFgColor : unSelectedFgColor, fontSize: 16.sp,fontWeight: FontWeight.w500),)
        ],
      ),
    );
  }
}
